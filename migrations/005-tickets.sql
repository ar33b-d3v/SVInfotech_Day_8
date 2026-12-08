CREATE TABLE tickets (

    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    ticket_number VARCHAR(30) NOT NULL UNIQUE,

    asset_id INT UNSIGNED NOT NULL,

    reported_by INT UNSIGNED NOT NULL,

    assigned_to INT UNSIGNED NULL,

    title VARCHAR(150) NOT NULL,

    description TEXT NOT NULL,

    priority ENUM(
        'Low',
        'Medium',
        'High',
        'Critical'
    ) DEFAULT 'Medium',

    status ENUM(
        'Open',
        'In Progress',
        'Resolved',
        'Closed'
    ) DEFAULT 'Open',

    resolution_notes TEXT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    resolved_at DATETIME NULL,

    FOREIGN KEY (asset_id)
        REFERENCES assets(id),

    FOREIGN KEY (reported_by)
        REFERENCES users(id),

    FOREIGN KEY (assigned_to)
        REFERENCES users(id),

    INDEX idx_ticket_status (status),

    INDEX idx_ticket_priority (priority)

) ENGINE=InnoDB;