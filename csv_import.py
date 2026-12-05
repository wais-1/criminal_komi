
import csv
from datetime import datetime


REQUIRED_COLUMNS = [
    "name",
    "mini_description",
    "description",
    "date",
    "status",
    "type",
    "security_level"
]


def read_and_validate_csv(filepath):
    valid_rows = []
    errors = []

    try:
        with open(filepath, "r", encoding="utf-8-sig", newline="") as file:
            sample = file.read(4096)
            file.seek(0)

            # Определяем разделитель: запятая или точка с запятой
            try:
                dialect = csv.Sniffer().sniff(
                    sample,
                    delimiters=",;"
                )
            except csv.Error:
                dialect = csv.excel

            reader = csv.DictReader(file, dialect=dialect)

            if not reader.fieldnames:
                return [], ["CSV-файл пустой или не содержит заголовков"]

            # Убираем пробелы из названий колонок
            reader.fieldnames = [
                name.strip() if name else ""
                for name in reader.fieldnames
            ]

            missing = [
                column for column in REQUIRED_COLUMNS
                if column not in reader.fieldnames
            ]

            if missing:
                return [], [
                    "Отсутствуют обязательные колонки: "
                    + ", ".join(missing)
                ]

            for row_number, row in enumerate(reader, start=2):
                row_errors = []

                description = (row.get("description") or "").strip()
                date_text = (row.get("date") or "").strip()
                crime_type = (row.get("type") or "").strip()

                if not description:
                    row_errors.append("Не заполнено описание")

                if not crime_type:
                    row_errors.append("Не указан тип преступления")

                try:
                    parsed_date = datetime.strptime(
                        date_text,
                        "%Y-%m-%d"
                    ).date()
                except ValueError:
                    parsed_date = None
                    row_errors.append(
                        "Неверная дата. Формат: ГГГГ-ММ-ДД"
                    )

                if row_errors:
                    errors.append(
                        f"Строка {row_number}: "
                        + "; ".join(row_errors)
                    )
                    continue

                valid_rows.append({
                    "name": (row.get("name") or "").strip(),
                    "mini_description": (row.get("mini_description") or "").strip(),
                    "description": (row.get("description") or "").strip(),
                    "date": parsed_date,
                    "status": (row.get("status") or "").strip(),
                    "type": (row.get("type") or "").strip(),
                    "security_level": (row.get("security_level") or "").strip()
                })

    except UnicodeDecodeError:
        errors.append(
            "Не удалось прочитать файл. Сохраните CSV в UTF-8."
        )

    except OSError as e:
        errors.append(f"Ошибка открытия файла: {e}")

    except Exception as e:
        errors.append(f"Ошибка обработки CSV: {e}")

    return valid_rows, errors
