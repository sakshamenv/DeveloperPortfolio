# Reading two REST responses

A REST API lets a program work with resources identified by URLs. In this lab I sent HTTP GET requests to read a single GitHub user and a collection of posts. Both services returned JSON, so I could check the results without opening a browser.

## HTTP responses

- **200 OK** — The server handled the GET request successfully. The profile returned one object, while the posts endpoint returned a list.
- **404 Not Found** — The server could not find the requested resource. I requested `/posts/999999` to see how a missing post differs from a successful request.

## Selecting profile fields

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/analyse.py
```

The braces build a new object. Each key on the left names an output field. The dot on the right starts at the input object and selects a property.

| Output | Input | Meaning |
| --- | --- | --- |
| name | .name | Display name, which can be null |
| repos | .public_repos | Number of public repositories at capture time |
| followers | .followers | Accounts following the user |
| joined | .created_at | Account creation time in UTC |

The posts array contains 100 items. The Python script groups them by `userId` and counts 10 posts for each of 10 authors. A profile field can change over time, so the script reads the same saved JSON as jq.
