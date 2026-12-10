
import argparse
import getpass
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

import pymysql


# Пути проекта
INSTALLER_DIR = Path(__file__).resolve().parent
PROJECT_DIR = INSTALLER_DIR.parent
SQL_FILE = INSTALLER_DIR / "database" / "criminal_komi.sql"

# Настройки базы
DEFAULT_DATABASE = "criminal_komi"
DEFAULT_APP_USER = "criminal11_app"


def find_mysql_executable():
    """Ищет клиент MySQL в системе."""

    # Сначала проверяем PATH
    executable = shutil.which("mysql")
    if executable:
        return executable

    executable = shutil.which("mysql.exe")
    if executable:
        return executable

    # Возможные пути macOS и MAMP
    candidates = [
        "/Applications/MAMP/Library/bin/mysql80/bin/mysql",
        "/usr/local/mysql/bin/mysql",
        "/opt/homebrew/bin/mysql",
        "/usr/local/bin/mysql",

        # Возможные пути Windows
        r"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe",
        r"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe",
    ]

    for path in candidates:
        if Path(path).is_file():
            return path

    return None


def create_database(admin_connection, database, replace=False):
    """Создаёт базу данных."""

    with admin_connection.cursor() as cursor:
        cursor.execute(
            "SELECT SCHEMA_NAME FROM INFORMATION_SCHEMA.SCHEMATA "
            "WHERE SCHEMA_NAME = %s",
            (database,)
        )
        exists = cursor.fetchone() is not None

        if exists and replace:
            print("Удаляем существующую базу...")
            cursor.execute(f"DROP DATABASE `{database}`")
            exists = False

        elif exists:
            cursor.execute(
                "SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES "
                "WHERE TABLE_SCHEMA = %s",
                (database,)
            )
            table_count = cursor.fetchone()[0]

            if table_count > 0:
                raise RuntimeError(
                    f"База {database} уже существует и содержит таблицы. "
                    "Для её замены используйте параметр --replace."
                )

        cursor.execute(
            f"""
            CREATE DATABASE IF NOT EXISTS `{database}`
            CHARACTER SET utf8mb4
            COLLATE utf8mb4_0900_ai_ci
            """
        )

    print(f"База данных {database} создана.")


def import_database(mysql_executable, database, host, port,
                    admin_user, admin_password):
    """Импортирует SQL-файл через клиент MySQL."""

    if not SQL_FILE.is_file():
        raise FileNotFoundError(
            f"SQL-файл не найден: {SQL_FILE}"
        )

    command = [
        mysql_executable,
        "--protocol=TCP",
        f"--host={host}",
        f"--port={port}",
        f"--user={admin_user}",
        "--default-character-set=utf8mb4",
        database
    ]

    environment = os.environ.copy()
    environment["MYSQL_PWD"] = admin_password

    print("Начинаем импорт SQL-файла...")

    with open(SQL_FILE, "rb") as sql_file:
        result = subprocess.run(
            command,
            stdin=sql_file,
            env=environment,
            capture_output=True
        )

    if result.returncode != 0:
        error = result.stderr.decode("utf-8", errors="replace")
        raise RuntimeError(
            "Ошибка импорта SQL-файла:\n" + error
        )

    print("Импорт SQL-файла успешно завершён.")


def create_app_user(admin_connection, database,
                    app_user, app_password):
    """Создаёт отдельного пользователя приложения."""

    if not re.fullmatch(r"[a-zA-Z0-9_]+", app_user):
        raise ValueError("Недопустимое имя пользователя MySQL.")

    with admin_connection.cursor() as cursor:
        cursor.execute(
            f"CREATE USER IF NOT EXISTS '{app_user}'@'localhost' "
            "IDENTIFIED BY %s",
            (app_password,)
        )

        cursor.execute(
            f"ALTER USER '{app_user}'@'localhost' "
            "IDENTIFIED BY %s",
            (app_password,)
        )

        cursor.execute(
            f"GRANT ALL PRIVILEGES ON `{database}`.* "
            f"TO '{app_user}'@'localhost'"
        )

    print(f"Пользователь {app_user} создан.")


def save_application_config(host, port, app_user,
                            app_password, database):
    """Сохраняет настройки для dbconnect.py."""

    sys.path.insert(0, str(PROJECT_DIR))

    from db_config import save_db_config

    config = {
        "host": host,
        "port": int(port),
        "user": app_user,
        "password": app_password,
        "database": database
    }

    save_db_config(config)

    print("Настройки подключения сохранены.")


def main():
    parser = argparse.ArgumentParser(
        description="Установка базы данных Criminal11"
    )

    parser.add_argument(
        "--host",
        default="localhost"
    )

    parser.add_argument(
        "--port",
        type=int,
        default=3306
    )

    parser.add_argument(
        "--database",
        default=DEFAULT_DATABASE
    )

    parser.add_argument(
        "--app-user",
        default=DEFAULT_APP_USER
    )

    parser.add_argument(
        "--replace",
        action="store_true",
        help="Удалить существующую базу перед импортом"
    )

    parser.add_argument(
        "--skip-config",
        action="store_true",
        help="Не изменять настройки подключения приложения"
    )

    args = parser.parse_args()

    if not re.fullmatch(r"[a-zA-Z0-9_]+", args.database):
        raise ValueError("Недопустимое имя базы данных.")

    mysql_executable = find_mysql_executable()

    if not mysql_executable:
        raise FileNotFoundError(
            "Не найден клиент MySQL. Установите MySQL Server 8 "
            "и убедитесь, что клиент mysql доступен."
        )

    print("Установка базы данных Criminal11")
    print("--------------------------------")

    admin_user = input("Администратор MySQL [root]: ").strip() or "root"
    admin_password = getpass.getpass("Пароль администратора MySQL: ")

    app_password = getpass.getpass(
        "Придумайте пароль пользователя приложения: "
    )

    app_password_repeat = getpass.getpass(
        "Повторите пароль: "
    )

    if not app_password:
        raise ValueError("Пароль приложения не может быть пустым.")

    if app_password != app_password_repeat:
        raise ValueError("Пароли не совпадают.")

    connection = None

    try:
        connection = pymysql.connect(
            host=args.host,
            port=args.port,
            user=admin_user,
            password=admin_password,
            charset="utf8mb4",
            connect_timeout=10,
            autocommit=True
        )

        print("Подключение к MySQL успешно.")

        create_database(
            connection,
            args.database,
            replace=args.replace
        )

        import_database(
            mysql_executable,
            args.database,
            args.host,
            args.port,
            admin_user,
            admin_password
        )

        create_app_user(
            connection,
            args.database,
            args.app_user,
            app_password
        )

        test_connection = pymysql.connect(
            host=args.host,
            port=args.port,
            user=args.app_user,
            password=app_password,
            database=args.database,
            charset="utf8mb4",
            connect_timeout=10
        )

        with test_connection.cursor() as cursor:
            cursor.execute("SELECT COUNT(*) FROM crime")
            print("Количество преступлений:", cursor.fetchone()[0])

        test_connection.close()
        print("Подключение пользователя приложения успешно проверено.")

        # save_application_config(
        #     args.host,
        #     args.port,
        #     args.app_user,
        #     app_password,
        #     args.database
        # )

        if not args.skip_config:
            save_application_config(
                args.host,
                args.port,
                args.app_user,
                app_password,
                args.database
            )
        else:
            print("Настройки основного приложения не изменены.")

        print("--------------------------------")
        print("Установка базы данных завершена!")

    finally:
        if connection:
            connection.close()


if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(f"\nОШИБКА УСТАНОВКИ: {error}")
        sys.exit(1)
