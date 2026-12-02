from cryptography.fernet import Fernet
import os


BASE_DIR = os.path.dirname(os.path.abspath(__file__))
KEY_FILE = os.path.join(BASE_DIR, "secret.key")


def get_key():
    if os.path.exists(KEY_FILE):
        with open(KEY_FILE, "rb") as file:
            return file.read()

    key = Fernet.generate_key()

    with open(KEY_FILE, "wb") as file:
        file.write(key)

    return key


def encrypt_secret(value):
    if not value:
        return None

    cipher = Fernet(get_key())

    return cipher.encrypt(
        value.encode("utf-8")
    ).decode("utf-8")


def decrypt_secret(value):
    if not value:
        return ""

    cipher = Fernet(get_key())

    return cipher.decrypt(
        value.encode("utf-8")
    ).decode("utf-8")