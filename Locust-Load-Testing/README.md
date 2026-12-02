# Locust Load Testing

## Aim
Perform a headless load test against the JSONPlaceholder API using Locust.

## 1. Install Locust
Make sure Python and pip are installed, then run this command in the terminal:

```powershell
python -m pip install locust
```

Verify the installation:

```powershell
locust --version
```

## 2. Create the Locust test file
The file `locustfile.py` in this folder defines a simulated user:

- `HttpUser`: represents a user making HTTP requests.
- `wait_time = between(1, 3)`: waits a random 1 to 3 seconds between tasks.
- `@task`: marks a method as a task Locust can execute.
- `view_posts()`: sends a GET request to `/posts`.
- `view_users()`: sends a GET request to `/users`.

## 3. Run the load test

Open PowerShell in this folder (the folder containing `locustfile.py`) and run:

```powershell
locust -f locustfile.py --host https://jsonplaceholder.typicode.com --headless -u 50 -r 5 -t 1m --csv locust_50
```

## 4. Command explanation

| Option | Meaning |
|---|---|
| `locust` | Starts the Locust load-testing tool. |
| `-f locustfile.py` | Selects the Python Locust test file. |
| `--host https://jsonplaceholder.typicode.com` | Sets the base URL for requests. |
| `--headless` | Runs without opening the web UI. |
| `-u 50` | Runs with 50 simulated users. |
| `-r 5` | Spawns 5 users per second. |
| `-t 1m` | Runs the test for 1 minute. |
| `--csv locust_50` | Saves CSV report files using `locust_50` as the filename prefix. |

## 5. Output files

Locust writes CSV reports in the current directory. The files use the prefix `locust_50`, for example:

- `locust_50_stats.csv`
- `locust_50_stats_history.csv`
- `locust_50_failures.csv`

The exact report files depend on the Locust version and test output.

## Notes
- Run the command from this folder, or provide the correct path to `locustfile.py`.
- The test sends requests to the public JSONPlaceholder demo API. Do not use high load against services unless you have permission.
- The handwritten command uses 50 users, a spawn rate of 5 users per second, and a duration of 1 minute.
