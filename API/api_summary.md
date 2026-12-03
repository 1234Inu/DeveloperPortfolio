# REST API Interaction Summary

**Student:** Inesh Tandon | **Roll No:** `2601660052`

## What is a REST API?

A REST (Representational State Transfer) API is a standardized way for client applications—such as browsers, Python scripts, or CLI tools like `curl`—to communicate with a remote web server over HTTP. Clients send requests (like `GET`, `POST`, `PUT`, or `DELETE`) to specific resource URLs (endpoints), and the server responds with structured data, typically formatted as JSON, along with an HTTP status code.

---

## HTTP Status Codes Observed

| Status Code | Meaning | Observation in Lab & Capstone |
| :---: | :--- | :--- |
| **200 OK** | The request succeeded and the server returned the requested resource in the response body. | Observed when fetching `https://api.github.com/users/1234Inu` and `https://jsonplaceholder.typicode.com/posts`. |
| **404 Not Found** | The server could not find the requested resource at the specified URL or ID. | Observed when testing a non-existent post endpoint (`https://jsonplaceholder.typicode.com/posts/9999`) or misspelled route. |

---

## `jq` Filter Breakdown

Command executed:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- **`{ ... }`**: Constructs a new, clean JSON object containing only the selected key-value pairs instead of printing the entire API payload.
- **`name:.name`**: Creates the output key `"name"` and populates it with the `.name` field from the GitHub API response.
- **`repos:.public_repos`**: Renames the API's `.public_repos` count to a shorter `"repos"` key.
- **`followers:.followers`**: Extracts the user's current follower count from `.followers`.
- **`joined:.created_at`**: Renames the account creation timestamp `.created_at` to `"joined"`.
