create table users(
    id int unsigned auto_increment primary key,
    full_name varchar(100) not null,
    email varchar(150) not null,
    password_hash varchar(255) not null,
    role enum(
        'admin',
        'employee',
        'technician'
    ) not null default 'employee',

    created_at timestamp default current_timestamp,

    updated_at timestamp default current_timestamp on update current_timestamp

) engine = InnoDB;