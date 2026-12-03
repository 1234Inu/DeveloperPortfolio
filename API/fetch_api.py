#!/usr/bin/env python3
"""
Author: Inesh Tandon (Roll No: 2601660052)
Course: CSE103 — Beginner Developer Ecosystem Capstone (Q3)
Description: Fetches GitHub profile and JSONPlaceholder posts via REST APIs
             and saves formatted JSON responses into the API/ directory.
"""

import json
from pathlib import Path
import urllib.error
import urllib.request

API_DIR = Path(__file__).resolve().parent
GITHUB_URL = "https://api.github.com/users/1234Inu"
POSTS_URL = "https://jsonplaceholder.typicode.com/posts"


def fetch_json(url: str):
    req = urllib.request.Request(
        url,
        headers={"User-Agent": "DeveloperPortfolio-CSE103/1.0"},
    )
    with urllib.request.urlopen(req, timeout=15) as resp:
        status = resp.status
        data = json.loads(resp.read().decode("utf-8"))
    return status, data


def main() -> None:
    try:
        gh_status, gh_data = fetch_json(GITHUB_URL)
        gh_out = API_DIR / "github_profile.json"
        gh_out.write_text(json.dumps(gh_data, indent=2), encoding="utf-8")
        print(f"[HTTP {gh_status}] Saved GitHub profile -> {gh_out.name}")
        print(
            json.dumps(
                {
                    "name": gh_data.get("name"),
                    "repos": gh_data.get("public_repos"),
                    "followers": gh_data.get("followers"),
                    "joined": gh_data.get("created_at"),
                },
                indent=2,
            )
        )

        posts_status, posts_data = fetch_json(POSTS_URL)
        posts_out = API_DIR / "sample_posts.json"
        posts_out.write_text(json.dumps(posts_data, indent=2), encoding="utf-8")
        print(f"[HTTP {posts_status}] Saved {len(posts_data)} posts -> {posts_out.name}")
    except urllib.error.HTTPError as err:
        print(f"HTTP Error {err.code}: {err.reason}")
    except urllib.error.URLError as err:
        print(f"Network Error: {err.reason}")


if __name__ == "__main__":
    main()
