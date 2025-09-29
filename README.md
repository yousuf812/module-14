# Task Manager Database

##  Database Name:
`task_manager`

##  Tables Created:

### users
- id (Primary Key)
- name
- email (Unique)
- created_at (Timestamp)

### tasks
- id (Primary Key)
- user_id (Foreign Key to users.id)
- title
- description
- status
- created_at (Timestamp)

##  Relationships:
- One-to-Many between `users` and `tasks`.

##  Data Inserted:
- 3 users
- Multiple tasks for each user

##  SQL Queries Performed:

- Select all tasks
- Update a task’s status
- Delete a task
- Sort tasks with LIMIT/Pagination
- Aggregator queries: COUNT, MAX
- Joins: INNER, LEFT, RIGHT

##  Export:
- The database is exported as `task_manager.sql`
