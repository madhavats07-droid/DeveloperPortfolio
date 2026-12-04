# API Interaction Summary

**Author:** Madhav Vats  
**Roll Number:** 2601420045

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different applications to communicate with each other over the internet using HTTP requests. It helps applications exchange data in formats such as JSON.

## 2. HTTP Status Codes

- **200 OK:** Indicates that the request was successful and the server returned the requested data.
- **404 Not Found:** Indicates that the requested resource or URL could not be found on the server.

## 3. jq Filter Used

Command:
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `jq` processes and extracts information from JSON data.
- `.name` extracts the GitHub profile name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.

Another command used:
```bash
cat API/sample_posts.json | jq length
```

This counts the total number of elements in the JSON array. The result was **100 posts**.

---

**Project:** Developer Portfolio  
**Author:** Madhav Vats  
**Roll Number:** 2601420045