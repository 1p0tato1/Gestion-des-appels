# config.py
import os

basedir = os.path.abspath(os.path.dirname(__file__))

class Config:
    # Clé secrète pour Flask (pour les sessions etc...)
    SECRET_KEY = os.environ.get('SECRET_KEY') or 'votre-cle-secrete-difficile-a-deviner'
    
    # Configuration de la BDD
    SQLALCHEMY_DATABASE_URI = (
    f"mysql+pymysql://{os.environ['DB_USER']}:{os.environ['DB_PASSWORD']}"
    "@db:3306/ma_base"
    )