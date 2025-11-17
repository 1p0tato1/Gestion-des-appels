from flask import Flask

def create_app():
    app = Flask(__name__)
    app.secret_key = 'test_secret_key' # /!\ à changer par la suite, elle ne doit pas figurer dans le code

    # Import et enregistrement des blueprints
    from .routes import main # Importer routes depuis routes.py
    app.register_blueprint(main) # Utiliser ces routes dans l'application principale

    return app