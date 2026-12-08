CREATE TABLE assets (

    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    asset_tag VARCHAR(50) NOT NULL UNIQUE,

    asset_name VARCHAR(150) NOT NULL,

    category VARCHAR(100) NOT NULL,

    serial_number VARCHAR(100) UNIQUE,

    status ENUM(
        'Available',
        'Assigned',
        'Maintenance',
        'Retired'
    ) DEFAULT 'Available',

    location VARCHAR(150),

    purchase_date DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP

) ENGINE=InnoDB;