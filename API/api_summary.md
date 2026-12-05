# API Interaction Summary

## What is a REST API?
A REST API is an architectural interface that lets client applications communicate with servers over standard HTTP methods (such as `GET` and `POST`) using structured data formats like JSON. It keeps requests stateless, making it straightforward for scripts and web apps to retrieve or update resources over the web.

## HTTP Status Codes: 200 vs 404
- **200 OK:** The request succeeded and the server returned the requested data.
- **404 Not Found:** The requested endpoint or resource could not be found on the server.

## `jq` Filter Explanation
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'` builds a new JSON object containing only four selected fields (`name`, `repos`, `followers`, `joined`) extracted from the GitHub profile JSON response. `jq length` counts and prints the total number of items in the `sample_posts.json` array.
