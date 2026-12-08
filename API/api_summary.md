# REST API Summary

## What is a REST API?

A REST (Representational State Transfer) API is a standardized interface that lets applications communicate over HTTP using URLs to represent resources and standard methods like `GET`, `POST`, `PUT`, and `DELETE` to read or modify data. When a client sends a request to an API endpoint, the server returns a structured response—commonly in JSON format—along with an HTTP status code indicating whether the request succeeded. This allows scripts, terminals, and web apps to fetch real-time data from external services without needing direct database access.

---

## HTTP Status Codes Observed

- **`200 OK`**: The request succeeded and the server returned the requested JSON resource in the response body (observed when querying `https://api.github.com/users/iamrgv57-max` and `https://jsonplaceholder.typicode.com/posts`, which returned `100` posts).
- **`404 Not Found`**: The server could not find the requested endpoint or resource (for example, requesting a nonexistent GitHub username or mistyped URL path).

---

## `jq` Filter Breakdown

Command executed:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

How each part of the filter works:

- `{ ... }`: Constructs a new JSON object containing only the selected fields instead of printing the entire API payload.
- `name:.name`: Reads the `.name` key from the input JSON and outputs it under the key `name`.
- `repos:.public_repos`: Extracts the `.public_repos` count and renames it to `repos` in the output.
- `followers:.followers`: Extracts the `.followers` count under the key `followers`.
- `joined:.created_at`: Extracts the `.created_at` account creation timestamp and maps it to a cleaner key named `joined`.

### Sample Output Recorded

```json
{
  "name": "Raghav kumar ",
  "repos": 6,
  "followers": 1,
  "joined": "2026-10-20T17:57:19Z"
}
```
