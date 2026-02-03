DROP DATABASE IF EXISTS 'comic_db';
CREATE DATABASE 'comic_db';
USE 'comic_db';
-- user, publisher, character, comic, writer, artist

CREATE TABLE `user` (
    user_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    username VARCHAR(60) NOT NULL UNIQUE,
    followers INT UNSIGNED DEFAULT 0,
    following INT UNSIGNED DEFAULT 0,
    member_since DATETIME DEFAULT CURRENT_TIMESTAMP,
    address VARCHAR(100),
    city VARCHAR(60),
    state CHAR(2),
    zip VARCHAR(10),
    avi TEXT,
    is_active BOOLEAN DEFAULT true,
    CONSTRAINT pk_user PRIMARY KEY (user_id)
);

CREATE TABLE publisher(
    publisher_id UNSIGNED AUTO_INCREMENT NOT NULL,
    name VARCHAR(60) NOT NULL UNIQUE,
    CONSTRAINT pk_publisher PRIMARY KEY (publisher_id)
);

CREATE TABLE comic(
    comic_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    title VARCHAR(60) NOT NULL UNIQUE,
    publisher_id INT UNSIGNED AUTO_INCREMENT NOT NULL
    CONSTRAINT pk_publisher PRIMARY KEY (publisher)
    CONSTRAINT fk_pub_com FOREIGN KEY (publisher) REFERENCES publisher (publisher_id)
)

CREATE TABLE teams(
    team_name INT UNSIGNED AUTO_INCREMENT NOT NULL,
    publisher_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    CONSTRAINT pk_publisher PRIMARY KEY (publisher),
    CONSTRAINT fk_tea_pub FOREIGN KEY (publisher) REFERENCES publisher (publisher_id)
)
