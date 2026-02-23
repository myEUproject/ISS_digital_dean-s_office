import os

class Config:
    SECRET_KEY = "super_secret_key"
    SQLALCHEMY_DATABASE_URI = os.getenv(
        "DATABASE_URL",
        "postgresql://dean:deanpass@db:5432/dean_db"
    )
    SQLALCHEMY_TRACK_MODIFICATIONS = False
