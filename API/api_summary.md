# REST API Interaction Summary

## 1. What is a REST API?

A REST (Representational State Transfer) API is a standardized interface that lets client applications communicate with a server over HTTP using predictable URLs and methods such as `GET`, `POST`, `PUT`, and `DELETE`. Instead of returning a visual webpage meant for humans, the server responds with structured data—most commonly JSON—so scripts and applications can parse and reuse it directly. Because each request carries everything the server needs to process it (statelessness), REST APIs are simple to test from the terminal using tools like `curl`.

---

## 2. HTTP Status Codes Observed

| Status Code | Meaning | Observation in Terminal |
| :---: | :--- | :--- |
| **`200 OK`** | The request succeeded and the server returned the requested resource in the response body. | Returned by `GET https://api.github.com/users/surfingtheinanimatesenses` (`API/github_profile.json`) and `GET https://jsonplaceholder.typicode.com/posts` (`API/sample_posts.json`, 100 posts). |
| **`404 Not Found`** | The server could not find any resource matching the requested URL or endpoint. | Observed when requesting a non-existent GitHub user endpoint (`https://api.github.com/users/this-user-definitely-does-not-exist-99999`), indicating the path or resource does not exist. |

---

## 3. `jq` Filter Breakdown

Command executed on the saved GitHub API response:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

How each part of the `jq` filter works:

- **`{ ... }`** — Constructs a new JSON object containing only the specific fields we want instead of printing the entire API payload.
- **`name:.name`** — Creates an output key `"name"` and populates it with the `.name` field (`"Archit Shukla"`) from the input JSON.
- **`repos:.public_repos`** — Renames the upstream `.public_repos` field to a shorter `"repos"` key showing the count of public repositories.
- **`followers:.followers`** — Extracts the `.followers` integer count under the `"followers"` key.
- **`joined:.created_at`** — Renames `.created_at` to `"joined"` to display the ISO-8601 account creation timestamp cleanly.

### Sample Extracted Output

```json
{
  "name": "Archit Shukla",
  "repos": 9,
  "followers": 9,
  "joined": "2026-07-26T16:24:14Z"
}
```
