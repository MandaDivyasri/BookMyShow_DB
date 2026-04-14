DROP TABLE IF EXISTS Show_Timing;
DROP TABLE IF EXISTS Show;
DROP TABLE IF EXISTS Screen;
DROP TABLE IF EXISTS Movie;
DROP TABLE IF EXISTS Theatre;

CREATE TABLE Theatre (
    theatre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Screen (
    screen_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_id INT,
    screen_name VARCHAR(50),
    FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)
);

CREATE TABLE Movie (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    language VARCHAR(50),
    duration INT
);

CREATE TABLE Show (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    screen_id INT,
    show_date DATE,
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);

CREATE TABLE Show_Timing (
    timing_id INT PRIMARY KEY AUTO_INCREMENT,
    show_id INT,
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (show_id) REFERENCES Show(show_id)
);