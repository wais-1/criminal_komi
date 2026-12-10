
import json
import os

CONFIG_DIR = os.path.join(
    os.path.expanduser("~"),
    ".criminal11"
)

CONFIG_FILE = os.path.join(CONFIG_DIR, "db_config.json")


def load_db_config():
    if not os.path.exists(CONFIG_FILE):
        raise FileNotFoundError(
            "Настройки базы данных не найдены. "
            "Сначала необходимо выполнить установку базы."
        )

    with open(CONFIG_FILE, "r", encoding="utf-8") as file:
        return json.load(file)


def save_db_config(config):
    os.makedirs(CONFIG_DIR, exist_ok=True)

    with open(CONFIG_FILE, "w", encoding="utf-8") as file:
        json.dump(config, file, ensure_ascii=False, indent=4)

    try:
        os.chmod(CONFIG_FILE, 0o600)
    except OSError:
        pass