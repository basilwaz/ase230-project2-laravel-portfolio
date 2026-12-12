---
title: Movie API tutorial
linkTitle: API tutorial
description: Add a genre and a movie, edit them, then use a Sanctum token to remove both records.
weight: 2
---

[Start Docker](../docker-deployment/) first. Use the same Bash terminal for each command. The examples assume a new database. If you've run tests, use the IDs from your POST responses in place of 3. The two tables count IDs separately.

```bash
api=http://localhost:8000/api
```

## 1. Make a genre

Genres have a unique name up to 80 characters long. Check the list before creating one.

### GET /api/genres

```bash
curl "$api/genres"
```

```text
200 OK
[{"id":1,"name":"Science Fiction"},{"id":2,"name":"Animation"}]
```

### POST /api/genres

```bash
curl -H 'Content-Type: application/json' -d '{"name":"Mystery"}' "$api/genres"
```

```text
201 Created
{"name":"Mystery","id":3}
```

### GET /api/genres/3

```bash
curl "$api/genres/3"
```

```text
200 OK
{"id":3,"name":"Mystery"}
```

### PUT /api/genres/3

```bash
curl -X PUT -H 'Content-Type: application/json' -d '{"name":"Crime"}' "$api/genres/3"
```

```text
200 OK
{"id":3,"name":"Crime"}
```

## 2. Add a movie to that genre

A title can have up to 150 characters. Use a whole number from 1888 through 2100 for the year. The genre must already exist.

### GET /api/movies

```bash
curl "$api/movies"
```

```text
200 OK
[{"id":1,"title":"Interstellar","release_year":2014,"genre_id":1},
 {"id":2,"title":"Spirited Away","release_year":2001,"genre_id":2}]
```

### POST /api/movies

```bash
curl -H 'Content-Type: application/json' "$api/movies" \
  -d '{"title":"Knives Out","release_year":2018,"genre_id":3}'
```

```text
201 Created
{"title":"Knives Out","release_year":2018,"genre_id":3,"id":3}
```

### GET /api/movies/3

```bash
curl "$api/movies/3"
```

```text
200 OK
{"id":3,"title":"Knives Out","release_year":2018,"genre_id":3}
```

### PUT /api/movies/3

Knives Out came out in 2019. To fix the year, send all three fields again.

```bash
curl -X PUT -H 'Content-Type: application/json' "$api/movies/3" \
  -d '{"title":"Knives Out","release_year":2019,"genre_id":3}'
```

```text
200 OK
{"id":3,"title":"Knives Out","release_year":2019,"genre_id":3}
```

## 3. Log in and clean up

### POST /api/login

```bash
curl -H 'Content-Type: application/json' "$api/login" \
  -d '{"email":"demo@example.com","password":"movies123"}'
```

```text
200 OK
{"token":"1|example-only"}
```

Copy your full token, including the number and vertical bar. It expires in one hour. Run this command, paste the token and press Enter.

```bash
read -rs token
```

### DELETE /api/movies/3

Delete the movie first. If you try the genre first you'll get a 409 because the movie still uses it.

```bash
curl -X DELETE -H "Authorization: Bearer $token" "$api/movies/3"
```

```text
200 OK
{"message":"Record deleted."}
```

### DELETE /api/genres/3

```bash
curl -X DELETE -H "Authorization: Bearer $token" "$api/genres/3"
```

```text
200 OK
{"message":"Record deleted."}
```

### POST /api/logout

```bash
curl -X POST -H "Authorization: Bearer $token" "$api/logout"
```

```text
200 OK
{"message":"Logged out"}
```

Try logout again with the same token. You should get `401 Unauthorized`. Missing or incorrect tokens give the same result.

## Other errors to try

- Send a broken JSON object to POST and expect 400. A form instead of JSON returns 415.
- Request the deleted movie and expect 404.
- Send a year of 1800 or a genre ID that doesn't exist and expect 422. Laravel includes the field name under `errors`.

The [browser client](http://localhost:8000/test_client.html) runs these routes against your local database. Its tests create their own records.

![Browser test results including login, CRUD, invalid tokens and logout](/images/browser-tests.png)
