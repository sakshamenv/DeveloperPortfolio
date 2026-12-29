"""Summarise both saved REST responses without another network request."""
import json
from collections import Counter
from pathlib import Path

folder = Path(__file__).resolve().parent
profile = json.loads((folder / "github_profile.json").read_text())
posts = json.loads((folder / "sample_posts.json").read_text())
counts = Counter(post["userId"] for post in posts)

print(f"@{profile['login']} has {profile['public_repos']} public repositories.")
print(f"{len(posts)} posts by {len(counts)} authors")
for author, count in sorted(counts.items()):
    print(f"User {author:2}: {count} posts")
