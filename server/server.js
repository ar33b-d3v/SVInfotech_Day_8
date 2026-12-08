const express = require("express");
const cors = require("cors");
require("dotenv").config();

const pool = require("./db.js");

const app = express();


app.use(cors());

app.use(express.json());

app.use(express.urlencoded({
    extended: true
}));


app.use(express.static("public"));


app.get("/api/health", async (req, res) => {

    try {

        await pool.query("SELECT 1");

        res.status(200).json({

            status: "OK",

            message: "API and MySQL are running successfully",

            database: "Connected",

            timestamp: new Date().toISOString()

        });

    } catch (error) {

        res.status(503).json({

            status: "ERROR",

            message: "Database connection failed",

            database: "Disconnected"

        });

    }

});


const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {

    console.log(`Server running on port ${PORT}`);

});