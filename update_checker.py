import requests
from version import APP_VERSION

VERSION_URL = "https://example.com/version.txt"
UPDATE_URL = "https://example.com/download"


def check_for_updates():
    try:
        response = requests.get(VERSION_URL, timeout=5)
        response.raise_for_status()

        latest_version = response.text.strip()

        current = tuple(map(int, APP_VERSION.split(".")))
        latest = tuple(map(int, latest_version.split(".")))

        if latest > current:
            return True, latest_version

        return False, APP_VERSION

    except Exception as e:
        print(f"Ошибка проверки обновлений: {e}")
        return False, APP_VERSION