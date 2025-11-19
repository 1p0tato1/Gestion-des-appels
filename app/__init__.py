from flask import Flask
from config import Config
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy()


def create_app(config_class=Config):
    app = Flask(__name__)
    app.config.from_object(config_class)

    # Initialisation des extensions avec l'application
    db.init_app(app)

    # Import et enregistrement des blueprints
    from app import models

    # Importer le Blueprint (après la création de 'app' et 'db')
    from .routes import main as main_blueprint
    
    # Enregistrer le Blueprint sur l'application
    app.register_blueprint(main_blueprint)

    return app