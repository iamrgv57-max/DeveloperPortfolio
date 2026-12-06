#!/usr/bin/env python3
"""Fetch GitHub user profile summary and JSONPlaceholder post count."""

import json
import urllib.error
import urllib.request

GITHUB_URL = "https://api.github.com/users/iamrgv57-max"
POSTS_URL = "https://jsonplaceholder.typicode.com/posts"


def fetch_json(url: str):
    req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-Student"})
    with urllib.request.urlopen(req, timeout=10) as resp:
        return resp.status, json.loads(resp.read().decode("utf-8"))


def main() -> None:
    try:
        status, profile = fetch_json(GITHUB_URL)
        summary = {
            "name": profile.get("name"),
            "repos": profile.get("public_repos"),
            "followers": profile.get("followers"),
            "joined": profile.get("created_at"),
        }
        print(f"GitHub API Status: {status}")
        print(json.dumps(summary, indent=2))

        posts_status, posts = fetch_json(POSTS_URL)
        print(f"JSONPlaceholder Status: {posts_status} | Total posts: {len(posts)}")
    except urllib.error.HTTPError as err:
        print(f"HTTP Error: {err.code} - {err.reason}")


if __name__ == "__main__":
    main()
