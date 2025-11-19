# config.py
import os

basedir = os.path.abspath(os.path.dirname(__file__))

class Config:
    # Clé secrète pour Flask (nécessaire pour les sessions, etc.)
    SECRET_KEY = os.environ.get('SECRET_KEY') or 'votre-cle-secrete-difficile-a-deviner'
    
    # Configuration de la base de données SQLite
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL') or \
        'sqlite:///' + os.path.join(basedir, 'project.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False