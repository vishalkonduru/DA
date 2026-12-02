# Labsheet 6: Containerization of MySQL Database Using Docker

## Aim
To download the MySQL Docker image, create and run a MySQL container, create a database and table, insert records, and execute SQL queries inside the container.

## Requirements
- Docker Desktop installed and running.
- PowerShell or Command Prompt.

## 1. Download the MySQL 8.4 image

```powershell
docker pull mysql:8.4
```

## 2. Verify the downloaded image

```powershell
docker images
```

## 3. Create and run the MySQL container

**PowerShell command (copy-paste):**

```powershell
docker run -d --name mysql-container -e MYSQL_ROOT_PASSWORD=root123 -e MYSQL_DATABASE=college mysql:8.4
```

This creates a container named `mysql-container`, sets the root password to `root123`, and creates the initial database `college`.

| Option | Meaning |
|---|---|
| `-d` | Runs the container in the background. |
| `--name mysql-container` | Assigns the container name. |
| `-e MYSQL_ROOT_PASSWORD=root123` | Sets the MySQL root password. |
| `-e MYSQL_DATABASE=college` | Creates the initial database. |
| `mysql:8.4` | Uses the MySQL 8.4 image. |

> The password is the one specified in this lab sheet. Do not use this simple password for a real or production database.

## 4. Verify the running container

```powershell
docker ps
```

Check that `mysql-container` appears and its status is running.

## 5. Check the MySQL container logs

```powershell
docker logs mysql-container
```

Wait until the MySQL server reports that it is ready for connections.

## 6. Connect to the MySQL database

```powershell
docker exec -it mysql-container mysql -u root -p
```

When prompted, enter:

```text
root123
```

You are now inside the MySQL command-line client. Run the following SQL commands there, not in PowerShell.

## 7. Display available databases

```sql
SHOW DATABASES;
```

## 8. Select the college database

```sql
USE college;
```

## 9. Create the students table

```sql
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    marks INT
);
```

## 10. Display the tables

```sql
SHOW TABLES;
```

## 11. Display the table structure

```sql
DESC students;
```

## 12. Insert four student records

```sql
INSERT INTO students VALUES
(1, 'Bhanu', 'CSE', 95),
(2, 'Rahul', 'CSE', 85),
(3, 'Priya', 'ECE', 90),
(4, 'Anil', 'MECH', 75);
```

## 13. Retrieve the student records

```sql
SELECT * FROM students;
```

### Expected records

| id | name | department | marks |
|---:|---|---|---:|
| 1 | Bhanu | CSE | 95 |
| 2 | Rahul | CSE | 85 |
| 3 | Priya | ECE | 90 |
| 4 | Anil | MECH | 75 |

## 14. Exit the MySQL command-line client

Run this inside MySQL:

```sql
EXIT;
```

This returns you to PowerShell.

## 15. Verify all Docker containers

```powershell
docker ps -a
```

This displays running and stopped containers.

## 16. Stop the MySQL container

```powershell
docker stop mysql-container
```

## Complete command sequence

Run these Docker commands one at a time in PowerShell. Connect to MySQL at step 6, then execute the SQL commands in steps 7–14 inside the MySQL prompt.

```powershell
docker pull mysql:8.4
docker images
docker run -d --name mysql-container -e MYSQL_ROOT_PASSWORD=root123 -e MYSQL_DATABASE=college mysql:8.4
docker ps
docker logs mysql-container
docker exec -it mysql-container mysql -u root -p
```

After completing the SQL commands and exiting MySQL:

```powershell
docker ps -a
docker stop mysql-container
```

## Result
The MySQL 8.4 Docker image is downloaded and a MySQL container is created and executed. A database named `college` and a table named `students` are created. Four student records are inserted and retrieved successfully using SQL commands.

## Important notes
- Docker commands are executed in PowerShell/terminal.
- SQL commands are executed after connecting to the MySQL client.
- If the container already exists, Docker may report a name conflict. Check it with `docker ps -a`. If you need to start the existing stopped container, use `docker start mysql-container` instead of creating it again.
