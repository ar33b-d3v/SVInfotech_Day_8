require("dotenv").config();

const fs = require("fs");
const path = require("path");

const pool = require("../server/db.js");

async function runMigrations() {

    let connection;

    try {

        connection = await pool.getConnection();

        await connection.query(`
            CREATE TABLE IF NOT EXISTS migrations (
                id INT AUTO_INCREMENT PRIMARY KEY,
                filename VARCHAR(255) NOT NULL UNIQUE,
                executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        `);

        const migrationFolder = path.join(
            __dirname,
            "../migrations"
        );

        const files = fs.readdirSync(migrationFolder)
            .filter(file => file.endsWith(".sql"))
            .sort();

        for (const file of files) {

            const [existing] = await connection.execute(
                "SELECT id FROM migrations WHERE filename = ?",
                [file]
            );

            if (existing.length > 0) {

                console.log("Already applied:", file);
                continue;

            }

            const sql = fs.readFileSync(
                path.join(migrationFolder, file),
                "utf8"
            );

            console.log("Running:", file);

            await connection.query(sql);

            await connection.execute(
                "INSERT INTO migrations (filename) VALUES (?)",
                [file]
            );

            console.log("Completed:", file);

        }

        console.log("All migrations completed!");

    } catch (error) {

        console.error("Migration error:", error.message);

        process.exitCode = 1;

    } finally {

        if (connection) connection.release();

        await pool.end();

    }

}

runMigrations();