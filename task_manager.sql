-- table

CREATE DATABASE task_manager;

-- user table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- task table
CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 1:N Relationship

FOREIGN KEY (user_id) REFERENCES users(id)

-- Insert Data
INSERT INTO users (name, email) VALUES 
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Brown', 'charlie@example.com');

-- Insert Multiple Tasks per User
INSERT INTO tasks (user_id, title, description, status) VALUES
(1, 'Finish report', 'Complete the sales report by Friday', 'in progress'),
(1, 'Email client', 'Send updated proposal to client', 'pending'),
(2, 'Team meeting', 'Discuss project progress with team', 'completed'),
(2, 'Review PR', 'Code review for recent pull requests', 'in progress'),
(3, 'Update resume', 'Add latest experience', 'pending'),
(3, 'Job application', 'Apply for backend developer role', 'pending'),
(3, 'Database backup', 'Backup task_manager database', 'completed');



-- Select all tasks

SELECT * FROM tasks;

-- Update a task’s status

UPDATE tasks SET status = 'completed' WHERE id = 2;

-- Delete a task

DELETE FROM tasks WHERE id = 5;


-- Show tasks with Sorting and Limit (Pagination)

SELECT * FROM tasks ORDER BY created_at DESC LIMIT 3 OFFSET 3;

-- Aggregator Functions Count of tasks per user
SELECT users.name, COUNT(tasks.id) AS total_tasks
FROM users
LEFT JOIN tasks ON users.id = tasks.user_id
GROUP BY users.id;

-- Max task ID per user

SELECT user_id, MAX(id) AS max_task_id
FROM tasks
GROUP BY user_id;

-- INNER JOIN

SELECT users.name, tasks.title
FROM users
INNER JOIN tasks ON users.id = tasks.user_id;

-- LEFT JOIN

SELECT users.name, tasks.title
FROM users
LEFT JOIN tasks ON users.id = tasks.user_id;

-- RIGHT JOIN

SELECT users.name, tasks.title
FROM users
RIGHT JOIN tasks ON users.id = tasks.user_id;





