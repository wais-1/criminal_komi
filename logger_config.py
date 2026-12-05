
import os
import logging
from logging.handlers import TimedRotatingFileHandler


BASE_DIR = os.path.dirname(os.path.abspath(__file__))

LOG_DIR = os.path.join(BASE_DIR, "logs")
os.makedirs(LOG_DIR, exist_ok=True)


APP_LOG_FILE = os.path.join(LOG_DIR, "app.log")


app_logger = logging.getLogger("criminal11_app")

app_logger.setLevel(logging.INFO)
app_logger.propagate = False


if not any(
    isinstance(handler, TimedRotatingFileHandler)
    and os.path.abspath(handler.baseFilename) == APP_LOG_FILE
    for handler in app_logger.handlers
):

    for old_handler in app_logger.handlers[:]:
        if isinstance(old_handler, logging.FileHandler):
            app_logger.removeHandler(old_handler)
            old_handler.close()

    file_handler = TimedRotatingFileHandler(
        filename=APP_LOG_FILE,
        when="midnight",
        interval=1,
        backupCount=30,
        encoding="utf-8",
        delay=False
    )

    file_handler.setLevel(logging.INFO)

    formatter = logging.Formatter(
        "%(asctime)s | %(levelname)s | %(message)s",
        datefmt="%Y-%m-%d %H:%M:%S"
    )

    file_handler.setFormatter(formatter)

    app_logger.addHandler(file_handler)


def log_info(message):
    app_logger.info(message)


def log_warning(message):
    app_logger.warning(message)


def log_error(message):
    app_logger.error(message)


def log_critical(message):
    app_logger.critical(message)


if __name__ == "__main__":
    app_logger.info("Проверка работы логгера")
    print("Логгер приложения успешно настроен.")
    print("Файл журнала:", APP_LOG_FILE)
