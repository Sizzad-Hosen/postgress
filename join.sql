 
 SELECT * from post
 JOIN "users" on post.user_id= "users".id;

SELECT *
FROM users u
LEFT JOIN post p
ON u.id = p.user_id;


SELECT *
FROM users u
RIGHT JOIN post p
ON u.id = p.user_id;
SELECT u.username, p.title
FROM users u
FULL JOIN post p
ON u.id = p.user_id;

-- cross join

SELECT u.username, p.title
FROM users u
CROSS JOIN post p;


-- naturqal join
CREATE TABLE users2 (
    id SERIAL PRIMARY KEY,
    username TEXT
);

CREATE TABLE post2 (
    id SERIAL PRIMARY KEY,
    title TEXT,
    id_user INTEGER
);
SELECT *
FROM users
NATURAL JOIN post;
