
import os
import subprocess
import tempfile
from datetime import datetime

import dbconnect


MYSQLDUMP_PATH = (
    "/Applications/MAMP/Library/bin/mysql80/bin/mysqldump"
)


def create_backup(destination_folder):
    config = dbconnect.get_db_config()

    if not os.path.isfile(MYSQLDUMP_PATH):
        return False, "Не найден mysqldump. Проверьте путь."

    os.makedirs(destination_folder, exist_ok=True)

    timestamp = datetime.now().strftime(
        "%Y-%m-%d_%H-%M-%S"
    )

    database = config["database"]

    filename = f"backup_{database}_{timestamp}.sql"

    backup_path = os.path.join(
        destination_folder,
        filename
    )

    # Временный файл с настройками подключения.
    # Пароль не передаётся непосредственно в аргументах команды.
    temp_config_path = None

    try:
        password = str(config["password"])

        escaped_password = (
            password
            .replace("\\", "\\\\")
            .replace('"', '\\"')
        )

        config_content = (
            "[client]\n"
            f"host={config['host']}\n"
            f"port={config['port']}\n"
            f"user={config['user']}\n"
            f'password="{escaped_password}"\n'
            "default-character-set=utf8mb4\n"
        )

        fd, temp_config_path = tempfile.mkstemp(
            suffix=".cnf"
        )

        os.fchmod(fd, 0o600)

        with os.fdopen(fd, "w", encoding="utf-8") as file:
            file.write(config_content)

        command = [
            MYSQLDUMP_PATH,
            f"--defaults-extra-file={temp_config_path}",
            "--single-transaction",
            "--routines",
            "--triggers",
            "--events",
            "--default-character-set=utf8mb4",
            database
        ]

        with open(backup_path, "wb") as backup_file:
            result = subprocess.run(
                command,
                stdout=backup_file,
                stderr=subprocess.PIPE,
                timeout=300
            )

        if result.returncode != 0:
            error = result.stderr.decode(
                "utf-8",
                errors="replace"
            )

            if os.path.exists(backup_path):
                os.remove(backup_path)

            return False, error

        if (
            not os.path.exists(backup_path)
            or os.path.getsize(backup_path) == 0
        ):
            return False, "Создан пустой файл резервной копии."

        return True, backup_path

    except subprocess.TimeoutExpired:
        if os.path.exists(backup_path):
            os.remove(backup_path)

        return False, "Время создания резервной копии истекло."

    except Exception as e:
        if os.path.exists(backup_path):
            os.remove(backup_path)

        return False, str(e)

    finally:
        if temp_config_path and os.path.exists(temp_config_path):
            os.remove(temp_config_path)
