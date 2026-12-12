# Movie Collection API

Basil Wazwaz | ASE 230 | Project 2

The collection starts with Interstellar and Spirited Away. Like [Project 1](https://github.com/basilwaz/h), a movie belongs to one genre. Try deleting Animation while Spirited Away is still in it. The API returns 409 so the movie never loses its genre.

## Start

Use Docker Desktop with Linux containers, Bash and curl. On Windows, use WSL2. Start Docker first and leave port 8000 free. The first run downloads images and Composer packages. PHP, Composer and MySQL run inside Docker.

```bash
cd code
bash setup.sh
curl http://localhost:8000/api/movies
```

The server is at [http://localhost:8000](http://localhost:8000). Start with [movies](http://localhost:8000/api/movies) or [genres](http://localhost:8000/api/genres). Edit `code/api-src/` and rerun setup to copy your changes. The generated `code/laravel/` folder isn't part of the submission.

## Demo login

Email **demo@example.com** and password **movies123** are for local tests only. The demo database settings are in `code/env.example`.

```bash
curl -H 'Content-Type: application/json' http://localhost:8000/api/login \
  -d '{"email":"demo@example.com","password":"movies123"}'
```

Use the returned token as `Authorization: Bearer YOUR_TOKEN`. It lasts one hour. POST to `/api/logout` with the same header to revoke that token.

## Tests

From `code/` run `bash test_curl.sh`. Then open [the HTML client](http://localhost:8000/test_client.html) through nginx and click **Run all tests**. It logs in separately from the manual form. Both suites create and remove temporary records. They check both deletes and logout with missing, incorrect and valid tokens. They also try the same token again after logout.

- [Docker and API screenshot](presentation/static/images/deployment.png)
- [Browser test results](presentation/static/images/browser-tests.png)
- [GitHub Actions check](https://github.com/basilwaz/ase230-project2-laravel-portfolio/actions/runs/48928446870) and [port 8000 output](presentation/static/images/actions-check.png)

Tested with Docker Engine 29.9.2, Compose 2.40.3, PHP 8.4.28 FPM, MySQL 8.0.46, Laravel 13.46.0, Sanctum 4.5.0 and Hugo 0.167.0. The cloud workspace used a local certificate mount, flattened image layers for disk space and `API_PORT=18000` because port 8000 was reserved. The Ubuntu Actions runner used the normal images and default port, ran setup twice, passed all 35 curl checks and built Hugo. Chromium passed 29 browser checks in the cloud workspace.

## Stop and reset

From `code/` run `docker compose down` to keep your movies. Run `docker compose down -v` to delete the database, including tokens. Start again with `bash setup.sh`. To regenerate Laravel too, move `laravel/` out of `code/` while the containers are stopped. Setup restores missing demo rows and keeps the application key on a normal rerun.

## Changes from Project 1

- GET and POST `/api/movies` or `/api/genres`. GET, PUT and DELETE `/api/movies/{id}` or `/api/genres/{id}`. The prefix is new. PUT still requires all fields.
- Sanctum replaces the fixed token. Both DELETE routes require login. Login and logout are extra routes.
- Laravel uses `message` and validation `errors`. Duplicate genre names return 422 instead of 409. Deleting a genre in use still returns 409. Length limits count characters. POST returns a JSON record and 201 without the old Location header.
- [API tutorial](presentation/content/projects/api-tutorial.md) and [Docker guide](presentation/content/projects/docker-deployment.md)

## Portfolio

- [Code repository](https://github.com/basilwaz/ase230-project2-laravel-portfolio)
- [Hugo source ready to publish](https://github.com/basilwaz/ase230-project2-laravel-portfolio/tree/hugo-source)
- [Target Hugo repository](https://github.com/basilwaz/basilwaz.github.io) and [target site](https://basilwaz.github.io/) are pending publication.

From the project root run `cd presentation` and `hugo --minify`. Use `hugo server` to preview. In the submission the workflow folder and gitignore have no leading dots. The `hugo-source` branch has both renamed and all the Hugo files at the root.

## Sources and Adaptations

Paths below are relative to the linked course folders.

- [Module 2, Bearer Token APIs](https://github.com/nkuase/ase230/tree/main/module2/code/1_Laravel/5.%20Bearer%20Token%20APIs). `run1-5.sh` supplied the installation order. In `student-api1-5/`, `routes/api.php` and `app/Http/Controllers/Api/StudentController.php` guided the two resource controllers and route groups. `app/Http/Controllers/Api/AuthController.php` supplied the password check and token creation and revocation. This login returns only a token. `app/Models/User.php` supplies HasApiTokens and password hashing. `app/Models/Student.php` guided the fillable fields in Movie and Genre.
- In the same example, `database/migrations/2024_01_01_000000_create_students_table.php` guided the migration with two related tables. `database/seeders/StudentSeeder.php` and `database/seeders/UserSeeder.php` guided the combined demo seeder.
- [Module 3, Containerizing Laravel](https://github.com/nkuase/ase230/tree/main/module3/code/1_Docker/4.%20Containerizing%20Laravel%20with%20Docker). `run1-5-docker.sh` became `setup.sh` with a generated environment file, a source directory copy and one migration command. `docker-compose.yml` uses the movie volume and a MySQL health check. `docker/php/Dockerfile` installs PDO MySQL and Composer. `docker/mysql/Dockerfile` uses stock MySQL 8.0. `docker/nginx/Dockerfile` and `docker/nginx/nginx.conf` serve the test page and forward Laravel requests to PHP.
- [Module 3, my-portfolio](https://github.com/nkuase/ase230/tree/main/module3/code/2_Hugo/my-portfolio). `hugo.toml`, `layouts/_default/baseof.html`, `list.html` and `single.html` guided the navigation, portfolio list and article layouts. `content/_index.md`, `about.md` and `projects/_index.md` guided the page structure. The text and styling use the movie project.
- [Module 3, Hugo Deployment](https://github.com/nkuase/ase230/tree/main/module3/code/3_Github_io/3_Github_io_Hugo_Deployment). `gitignore` excludes generated files. `workflows/hugo.yml` builds with Hugo 0.167.0 and deploys on main. The code repository has a separate check for the API and Hugo.
- [Project 1](https://github.com/basilwaz/h). `code/schema.sql`, `index.php` and `auth.php` defined the data, status codes and token rules. `test_curl.sh` and `test_client.html` were updated for Laravel and Sanctum. `presentation/api_tutorial.md` and `nginx_deployment.md` became the Hugo guides. The Project 2 overview, rubric and example plan guided the folder layout and checklist.
- Laravel's generated `bootstrap/app.php` was adjusted to register the API routes, JSON middleware and JSON error handling. [Laravel documentation](https://laravel.com/docs/13.x) covers routing, validation and Eloquent.
- OpenAI Codex helped write and adapt the Laravel code, setup scripts, tests, Hugo pages, plan and documentation. It ran checks, debugged Docker setup and prepared the verification evidence. The personal self-assessment and submission decision belong to the student.

### Finish publication from a local clone

The optional `publish.sh` helper is in the code repository. It needs Git, curl and GitHub CLI authenticated as basilwaz with repository and workflow access. Run `gh auth setup-git` and `bash publish.sh` from the repository root. This creates the public site repository if missing, pushes the prepared branch to main, enables Pages through Actions, checks the live pages and pushes a second sentence. It stops if the target repository already contains work. The helper was syntax checked only because this cloud connection cannot create repositories or change Pages settings.

Save the Pages run and site screenshots in `presentation/static/images/`, sync the updated homepage, and update the links, plan and rubric before making the final ZIP. Run `bash package.sh` in the code repository to rebuild and check `project2.zip` after changes. The helper requires zip and unzip.
