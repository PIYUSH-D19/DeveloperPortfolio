import json
import urllib.request

API_URL = "https://api.github.com/users/PIYUSH-D19"
OUTPUT_FILE = "API/response.json"


def main() -> None:
    request = urllib.request.Request(
        API_URL,
        headers={"User-Agent": "DeveloperPortfolio-Capstone"},
    )
    with urllib.request.urlopen(request, timeout=15) as response:
        data = json.loads(response.read().decode("utf-8"))

    with open(OUTPUT_FILE, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)

    print("Saved response to:", OUTPUT_FILE)
    print("Username:", data.get("login"))
    print("Public Repositories:", data.get("public_repos"))
    print("Profile URL:", data.get("html_url"))


if __name__ == "__main__":
    main()
