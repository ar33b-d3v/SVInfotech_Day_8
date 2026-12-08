CREATE TABLE allocations (

    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    asset_id INT UNSIGNED NOT NULL,

    user_id INT UNSIGNED NOT NULL,

    allocated_by INT UNSIGNED NOT NULL,

    allocated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    returned_at DATETIME NULL,

    status ENUM(
        'Active',
        'Returned'
    ) DEFAULT 'Active',

    FOREIGN KEY (asset_id)
        REFERENCES assets(id),

    FOREIGN KEY (user_id)
        REFERENCES users(id),

    FOREIGN KEY (allocated_by)
        REFERENCES users(id),

    INDEX idx_allocation_user (user_id),

    INDEX idx_allocation_asset (asset_id)

) ENGINE=InnoDB;