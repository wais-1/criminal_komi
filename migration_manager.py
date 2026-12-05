
import os
import re
import hashlib

import dbconnect


MIGRATIONS_DIR = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "migrations"
)


def split_sql_statements(sql):
    statements = []
    current = []
    quote = None
    escaped = False

    for char in sql:
        if escaped:
            current.append(char)
            escaped = False
            continue

        if char == "\\":
            current.append(char)
            escaped = True
            continue

        if quote:
            current.append(char)

            if char == quote:
                quote = None

            continue

        if char in ("'", '"', "`"):
            quote = char
            current.append(char)

        elif char == ";":
            statement = "".join(current).strip()

            if statement:
                statements.append(statement)

            current = []

        else:
            current.append(char)

    remaining = "".join(current).strip()

    if remaining:
        statements.append(remaining)

    return statements


def get_applied_migrations(cursor):
    cursor.execute("""
        SELECT version
        FROM schema_migrations
    """)

    return {row[0] for row in cursor.fetchall()}


def run_migrations():
    conn = None
    cursor = None

    try:
        conn = dbconnect.get_db_connection()
        cursor = conn.cursor()

        cursor.execute("""
            CREATE TABLE IF NOT EXISTS schema_migrations (
                id INT AUTO_INCREMENT PRIMARY KEY,
                version VARCHAR(255) NOT NULL UNIQUE,
                applied_at DATETIME NOT NULL
                    DEFAULT CURRENT_TIMESTAMP
            )
        """)

        conn.commit()

        applied = get_applied_migrations(cursor)

        if not os.path.isdir(MIGRATIONS_DIR):
            return False, "Папка migrations не найдена"

        files = sorted(
            filename
            for filename in os.listdir(MIGRATIONS_DIR)
            if filename.endswith(".sql")
        )

        for filename in files:

            if filename in applied:
                continue

            filepath = os.path.join(
                MIGRATIONS_DIR,
                filename
            )

            with open(
                filepath,
                "r",
                encoding="utf-8"
            ) as file:
                sql = file.read()

            statements = split_sql_statements(sql)

            for statement in statements:
                cursor.execute(statement)

            cursor.execute("""
                INSERT INTO schema_migrations (version)
                VALUES (%s)
            """, (filename,))

            conn.commit()

            print(
                f"Миграция успешно применена: {filename}"
            )

        return True, "Все миграции успешно проверены"

    except Exception as e:
        if conn:
            conn.rollback()

        print("Ошибка миграции:", e)

        return False, str(e)

    finally:
        if cursor:
            cursor.close()

        if conn:
            conn.close()
# if __name__ == "__main__":
#     success, message = run_migrations()

#     print(message)