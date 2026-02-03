DROP DATABASE IF EXISTS comic_db;
CREATE DATABASE comic_db;
USE comic_db;

CREATE TABLE users (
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
    isActive BOOLEAN DEFAULT true,
    CONSTRAINT pk_user PRIMARY KEY (user_id)
);

CREATE TABLE publisher(
    publisher_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    name VARCHAR(60) NOT NULL UNIQUE,
    CONSTRAINT pk_publisher PRIMARY KEY (publisher_id)
);

CREATE TABLE creator (
    creator_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    first_name VARCHAR(40),
    last_name VARCHAR(40),
    CONSTRAINT pk_creator PRIMARY KEY (creator_id)
);

CREATE TABLE characters (
    character_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    first_name VARCHAR(40),
    last_name VARCHAR(40),
    alias VARCHAR(40),
    first_app YEAR,
    publisher_id INT UNSIGNED,
    creator_id INT UNSIGNED NOT NULL,
    CONSTRAINT pk_character PRIMARY KEY (character_id),
    CONSTRAINT fk_pub_char FOREIGN KEY (publisher_id) REFERENCES publisher (publisher_id),
    CONSTRAINT fk_cre_char FOREIGN KEY (creator_id) REFERENCES creator (creator_id)
);
CREATE TABLE writers (
    writer_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    first_name VARCHAR(40),
    last_name VARCHAR(40),
    CONSTRAINT pk_writer PRIMARY KEY (writer_id)
);

CREATE TABLE artists (
    artist_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    first_name VARCHAR(40),
    last_name VARCHAR(40),
    CONSTRAINT pk_artist PRIMARY KEY (artist_id)
);

CREATE TABLE comics (
    comic_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    title VARCHAR(60) NOT NULL UNIQUE,
    publisher_id INT UNSIGNED NOT NULL,
    CONSTRAINT pk_comic PRIMARY KEY (comic_id),
    CONSTRAINT fk_pub_com FOREIGN KEY (publisher_id) REFERENCES publisher (publisher_id)
);

CREATE TABLE teams(
    team_id INT UNSIGNED AUTO_INCREMENT NOT NULL,
    team_name VARCHAR(60) NOT NULL,
    publisher_id INT UNSIGNED NOT NULL,
    CONSTRAINT pk_teams PRIMARY KEY (team_id),
    CONSTRAINT uq_team_name UNIQUE (team_name),
    CONSTRAINT fk_team_pub FOREIGN KEY (publisher_id) REFERENCES publisher (publisher_id)
);