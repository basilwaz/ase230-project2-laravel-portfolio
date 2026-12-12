---
marp: true
size: 4:3
style: |
  section { font-size: 26px; }
  table { font-size: 20px; }
  th, td { padding: 5px 9px; }
---

# Project 2 Plan

Basil Wazwaz | ASE 230

## Movie Collection API

The Project 1 API used PHP and MySQL. Project 2 keeps the same movies and genres, moves the routes into Laravel and replaces the fixed token with Sanctum.

[Code](https://github.com/basilwaz/ase230-project2-laravel-portfolio) · [Live portfolio](https://basilwaz.github.io/)

---

## Course Deadlines (from Canvas)

| Item | Due date |
|---|---|
| HW4 | October 16, 11:59 p.m. |
| HW5 | November 27, 11:59 p.m. |
| Midterm 2 | December 2, 7:30 p.m. |
| Project 2 | December 11, 11:59 p.m. |

---

## Project 2 Submission Date

- **Planned submission** — December 8 by 11:59 p.m.
- **Project completed** — December 11, 2026
- **Actual Canvas submission** — Unconfirmed

The original goal was to finish three days early. The final site update and ZIP checks were completed on December 11. The dates below use Eastern time, matching the Git history.

---

## API Endpoints

The asterisk marks a required Bearer token. The number 1 is an example ID.

| # | Project 1 | Laravel | Token | Implemented |
|---|---|---|:---:|---|
| 1 | GET /movies | GET /api/movies | No | Dec 11 |
| 2 | GET /movies/1 | GET /api/movies/1 | No | Dec 11 |
| 3 | POST /movies | POST /api/movies | No | Dec 11 |
| 4 | PUT /movies/1 | PUT /api/movies/1 | No | Dec 11 |
| 5 | DELETE /movies/1 | DELETE /api/movies/1 | \* | Dec 11 |
| 6 | GET /genres | GET /api/genres | No | Dec 11 |
| 7 | GET /genres/1 | GET /api/genres/1 | No | Dec 11 |
| 8 | POST /genres | POST /api/genres | No | Dec 11 |
| 9 | PUT /genres/1 | PUT /api/genres/1 | No | Dec 11 |
| 10 | DELETE /genres/1 | DELETE /api/genres/1 | \* | Dec 11 |

---

## Login and Logout

These two routes are separate from the ten resource endpoints.

- `POST /api/login` checks the demo email and password and returns a token that lasts one hour.
- `POST /api/logout` revokes the token sent with the request.

Both DELETE routes and logout return 401 for a missing or invalid token.

---

## Planned Work

| # | Work | Module | Planned | Actual |
|---|---|---|---|---|
| 1 | Rebuild the 10 endpoints in Laravel with Eloquent | 2 | November 6 | Dec 11 |
| 2 | Sanctum login, logout, and 2 protected endpoints | 2 | November 10 | Dec 11 |
| 3 | cURL tests and HTML test client | 2 | November 13 | Dec 11 |
| 4 | Docker Compose with nginx, php, mysql | 3 | November 20 | Dec 11 |
| 5 | `setup.sh` tested in a fresh copy | 3 | November 24 | Dec 11 |
| 6 | Hugo pages converted from Project 1 | 3 | December 3 | Dec 11 |
| 7 | GitHub Actions publication and a second update | 3 | December 6 | Dec 11 |

---

## Milestone 1 — Laravel API and Tests

**Module 2** · Planned November 13 · Completed December 11

The API uses Eloquent models for movies and genres. Each movie belongs to one genre. Trying to delete a genre that still has movies returns 409.

All 35 cURL checks and 29 browser checks passed. Both suites created temporary records, updated them and deleted the movie before its genre. They also checked that a token stopped working after logout.

---

## Milestone 2 — Docker Setup

**Module 3** · Planned November 24 · Completed December 11

Running `bash setup.sh` starts MySQL, PHP and nginx. PHP waits for MySQL to pass its health check.

The first version ran out of disk space during a second setup. Reusing the running PHP service fixed that problem. A clean install and a second run both passed. Interstellar and Spirited Away each appeared once.

[View the Docker and API checks](https://github.com/basilwaz/ase230-project2-laravel-portfolio/actions/runs/48929430122)

---

## Milestone 3 — Hugo and GitHub Actions

**Module 3** · Planned December 6 · Completed December 11

The Project 1 slides became the API tutorial and Docker guide. All five pages built with `hugo --minify`.

The first deployment briefly returned a 404. Switching the Pages source to GitHub Actions and rerunning Hugo fixed it. The second update explained when a genre can be deleted. The new sentence appeared on the homepage, and all five pages returned HTTP 200.

[View the second deployment](https://github.com/basilwaz/basilwaz.github.io/actions/runs/48929324890)
