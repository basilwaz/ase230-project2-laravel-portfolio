---
title: Running the API with Docker
linkTitle: Deployment
description: Start Laravel, nginx and MySQL with one script and check the sample movies.
weight: 1
---

Install Docker Desktop and start it. On Windows, use WSL2. Open Bash in the [project folder](https://github.com/basilwaz/ase230-project2-laravel-portfolio).

```bash
cd code
bash setup.sh
```

## Where a request goes

1. **nginx** listens on port 8000. It serves the test page directly and forwards API requests to Laravel's `public/index.php`.
2. **php** runs PHP 8.4 FPM on port 9000. Laravel matches the URL, checks a token when needed and calls the controller.
3. **mysql** stores movies, genres, users and tokens. PHP connects to the service name `mysql` on port 3306. The data stays in a Docker volume when the containers stop.

## What setup does

The script checks Docker, copies `env.example` to `.env` and builds the images. Compose waits for MySQL to pass its health check before starting PHP.

PHP runs Composer to create Laravel 13 in `laravel/`. The script writes a second environment file using the MySQL demo settings, installs dependencies, generates the application key and installs Sanctum. It copies `api-src/` into Laravel and makes the cache and storage folders writable.

Finally, setup starts nginx, runs migrations and seeds the demo account and movie collection. Running the script again keeps the application key and reuses existing sample records. Edit `api-src/`, then rerun setup to copy your changes.

## Check the result

```bash
docker compose ps
curl http://localhost:8000/api/movies
bash test_curl.sh
```

The cloud test machine reserves host port 8000, so the screenshot uses host port 18000 and checks port 8000 directly inside nginx. A normal local setup uses 8000 for both.

![Docker Compose services and movie requests through nginx](/images/deployment.png)

Open the [test client](http://localhost:8000/test_client.html) through nginx and click **Run all tests**. GitHub Pages serves this guide. Docker handles the requests on your machine.

## Stop or reset

Run `docker compose down` to stop the containers and keep the data. Use `docker compose down -v` only if you want to erase the database. Run `bash setup.sh` to start again.

The [GitHub Actions check](https://github.com/basilwaz/ase230-project2-laravel-portfolio/actions/runs/48928446870) also ran setup twice on a new Ubuntu runner. It used the default host port 8000. Both movies appeared once after the second run.

![Successful API and Hugo build check with the port 8000 response](/images/actions-check.png)
