from flask import Flask
from config import Config
from flask_sqlalchemy import SQLAlchemy
import os



# Initialisation des extensions

db = SQLAlchemy()


def create_app(config_class=Config):
    app = Flask(__name__)
    app.secret_key = 'test_secret_key' # /!\ à changer par la suite, elle ne doit pas figurer dans le code
    app.config.from_object(config_class)

  # ... configurez votre app ici (ex: app.config['SECRET_KEY'] = '...') ...
    # ... configurez la base de données ...
    app.config['SQLALCHEMY_DATABASE_URI'] = f"mysql+pymysql://{os.environ['DB_USER']}:{os.environ['DB_PASSWORD']}@db:3306/ma_base"  # Initialisation de la BDD (MariaDB)
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

    # Initialisez (liez) 'db' avec votre 'app'
    db.init_app(app)

    # Importez le Blueprint (après la création de 'app' et 'db')
    from .routes import main as main_blueprint
    
    # Enregistrez le Blueprint sur l'application
    app.register_blueprint(main_blueprint)

    # Vous pouvez enregistrer d'autres blueprints ici (ex: auth, api)
    # Import et enregistrement des blueprints
    from .routes import main # Importer routes depuis routes.py
    from app import models

    return app