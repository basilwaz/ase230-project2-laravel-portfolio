# Project 2 plan

Basil Wazwaz | ASE 230

The starting point is the Project 1 movie collection. Keep the ten endpoints and the rule that a genre cannot be removed while a movie uses it. Move login and logout into Sanctum.

## Work and results

| Step | Planned work | Result |
|---|---|---|
| 1 | Move movies and genres to Laravel | Two models, two related tables and ten routes under /api |
| 2 | Protect deletes | One-hour tokens, logout and 401 checks for both resources |
| 3 | Update the Project 1 tests | 35 curl checks and 29 browser checks passed |
| 4 | Put nginx, PHP and MySQL in Compose | MySQL health check gates PHP startup |
| 5 | Test a clean install and rerun | Both passed on December 12, 2026. Two seed movies remained after the second run. |
| 6 | Turn the Marp guides into Hugo pages | All five pages built and passed mobile and desktop layout checks |
| 7 | Publish the site and make a second change | Published on December 12, 2026. All five URLs passed before and after the update. |

## Milestones

1. **API** — Verify a full edit by reading the movie back. Delete the movie before its genre and check both IDs return 404.
2. **Deployment** — Keep source files in api-src. The first setup version created a temporary PHP container for each run. Using the running PHP service reduced disk use and passed a second setup.
3. **Portfolio** — After the first deployment, the default branch build replaced the site with a 404. Switching the Pages source to GitHub Actions and rerunning Hugo fixed it. Commit [d222878](https://github.com/basilwaz/basilwaz.github.io/commit/d222878) then replaced a general sentence with the rule for deleting a genre. The updated sentence appeared on the live homepage.
4. **Canvas** — Confirm the course deadline, review the self-assessment and check the final ZIP for hidden files before uploading.

No original HW4 schedule was supplied. This update records the work in order. The Canvas submission date is still open.
