CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id int NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id int NOT NULL REFERENCES posts(post_id),
    user_id int NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id int NOT NULL REFERENCES posts(post_id),
    user_id int NOT NULL REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO users (username, email, full_name) VALUES
('amina', 'amina@example.com', 'Amina Otieno'),
('brian', 'brian@example.com', 'Brian Kamau'),
('james', 'james@example.com', 'James kipchumba'),
('diana', 'diana@example.com', 'Diana Wanjiku');

INSERT INTO posts (user_id, content) VALUES
(1, 'Hello, this is my first post.'),
(1, 'Enjoying the code!'),
(2, 'Learning PostgreSQL today.'),
(3, 'Beautiful weather .'),
(4, 'What is an imagination');

INSERT INTO comments (post_id, user_id, comment_text) VALUES
(1, 2, 'Welcome to the platform!'),
(1, 3, 'Nice first post.'),
(2, 4, 'Have a great weekend!'),
(3, 1, 'Good luck with PostgreSQL.'),
(4, 2, 'It really is a lovely day.');

INSERT INTO likes (post_id, user_id) VALUES
(1, 2), (1, 3), (1, 4),
(2, 1), (2, 3),
(3, 1), (3, 4),
(4, 1), (4, 2),
(5, 3);


SELECT * FROM users;


SELECT * FROM posts;


SELECT * FROM comments;


SELECT * FROM posts
WHERE user_id = 1;

SELECT * FROM users
WHERE username LIKE 'a%';


SELECT * FROM posts
WHERE created_at > TIMESTAMP '2025-01-01 00:00:00';

SELECT * FROM posts
ORDER BY created_at DESC;


SELECT COUNT(*) AS total_users FROM users;
SELECT COUNT(*) AS total_posts FROM posts;
SELECT COUNT(*) AS total_comments FROM comments;



SELECT posts.post_id, posts.content, users.username
FROM posts
JOIN users ON posts.user_id = users.user_id;


SELECT comments.comment_id, comments.comment_text, users.username
FROM comments
JOIN users ON comments.user_id = users.user_id;

SELECT comments.comment_text, posts.content AS post_content
FROM comments
JOIN posts ON comments.post_id = posts.post_id;

SELECT posts.post_id, posts.content, comments.comment_text
FROM posts
LEFT JOIN comments ON posts.post_id = comments.post_id;


SELECT posts.post_id, posts.content, COUNT(likes.like_id) AS like_count
FROM posts
LEFT JOIN likes ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content;


SELECT users.username, posts.content
FROM users
JOIN posts ON users.user_id = posts.user_id;

UPDATE users
SET full_name = 'Amina W. Otieno'
WHERE user_id = 1;

UPDATE posts
SET content = 'Updated: this is my first post.'
WHERE post_id = 1;

DELETE FROM comments
WHERE comment_id = 5;


ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture VARCHAR(255);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);

CREATE INDEX idx_posts_user_id ON posts(user_id);


SELECT users.username, COUNT(posts.post_id) AS post_count
FROM users
LEFT JOIN posts ON users.user_id = posts.user_id
GROUP BY users.user_id, users.username;

SELECT posts.content, users.username, COUNT(likes.like_id) AS like_count
FROM posts
JOIN users ON posts.user_id = users.user_id
LEFT JOIN likes ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content, users.username
ORDER BY like_count DESC
LIMIT 5;


SELECT users.username
FROM users
LEFT JOIN posts ON users.user_id = posts.user_id
WHERE posts.post_id IS NULL;

SELECT users.username, posts.content, comments.comment_text
FROM posts
JOIN users ON posts.user_id = users.user_id
JOIN comments ON posts.post_id = comments.post_id;

UPDATE users
SET full_name = 'Amina W. Otieno'
WHERE user_id = 1;

UPDATE posts
SET content = 'Updated: this is my first post.'
WHERE post_id = 1;

DELETE FROM comments
WHERE comment_id = 5;
