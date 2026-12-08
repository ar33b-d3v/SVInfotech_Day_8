CREATE TABLE maintenance (

    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    asset_id INT UNSIGNED NOT NULL,

    scheduled_by INT UNSIGNED NOT NULL,

    assigned_to INT UNSIGNED NULL,

    maintenance_type ENUM(
        'Preventive',
        'Corrective',
        'Inspection',
        'Emergency'
    ) NOT NULL,

    scheduled_date DATE NOT NULL,

    description TEXT NOT NULL,

    status ENUM(
        'Scheduled',
        'In Progress',
        'Completed',
        'Cancelled'
    ) DEFAULT 'Scheduled',

    completion_date DATETIME NULL,

    completion_notes TEXT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (asset_id)
        REFERENCES assets(id),

    FOREIGN KEY (scheduled_by)
        REFERENCES users(id),

    FOREIGN KEY (assigned_to)
        REFERENCES users(id),

    INDEX idx_maintenance_date (scheduled_date),

    INDEX idx_maintenance_status (status)

) ENGINE=InnoDB;