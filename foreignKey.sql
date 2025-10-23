-- 1️⃣ Create users first
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL
);

-- 2️⃣ Then create post referencing users
CREATE TABLE post (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE
);
INSERT INTO users(username) VALUES ('alice'), ('bob');
INSERT INTO post(title, user_id) VALUES ('Post A', 1), ('Post B', 2);

DELETE FROM users WHERE id = 1;

SELECT * FROM post;
