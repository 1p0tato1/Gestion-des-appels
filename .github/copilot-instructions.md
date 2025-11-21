# Copilot Instructions for AI Agents

## Project Overview
- This is a Python web application, likely using Flask, organized with an `app/` package containing models, routes, and static/template assets.
- The project uses a `Dockerfile` and `docker-compose.yml` for containerization and orchestration.
- The `database/` directory contains SQL scripts for database setup.
- The `instance/` directory is present, likely for Flask instance configuration or runtime data.

## Key Components
- `app/`:
  - `models.py`: Data models (likely ORM or custom classes).
  - `routes.py`: Web routes and request handling.
  - `static/`: Frontend assets (CSS, JS, images, photos).
  - `templates/`: Jinja2 HTML templates for rendering views.
- `run.py`: Main entry point for running the application.
- `config.py`: Application configuration (environment, secrets, etc.).
- `requirements.txt`: Python dependencies.
- `database/test_db.sql`: SQL for initializing or testing the database.

## Developer Workflows
- **Run the app locally:**
  - Use `docker-compose up` to build and start all services.
  - Alternatively, run `python run.py` if not using Docker (ensure dependencies from `requirements.txt` are installed).
- **Database setup:**
  - Use the SQL in `database/test_db.sql` to initialize the database if needed.
- **Static/Template changes:**
  - Edit files in `app/static/` and `app/templates/` for frontend updates.
- **Configuration:**
  - Adjust `config.py` and/or files in `instance/` for environment-specific settings.

## Project Conventions
- Follows standard Flask project structure: `app/` as the main package, templates and static assets separated.
- Uses Docker for consistent development and deployment environments.
- Database scripts are managed in `database/` and not embedded in Python code.
- All web-facing logic is routed through `app/routes.py`.

## Integration Points
- **Docker:**
  - `Dockerfile` defines the app image; `docker-compose.yml` manages multi-service setup.
- **Database:**
  - Likely uses SQLite or another RDBMS, initialized via `test_db.sql`.
- **Frontend:**
  - Uses Bootstrap (see `static/css/bootstrap.min.css` and `static/js/bootstrap.bundle.min.js`).

## Examples
- To add a new route, edit `app/routes.py` and create a corresponding template in `app/templates/`.
- To add a new model, define it in `app/models.py` and update the database schema as needed.

## References
- See `README.md` for generic project setup advice (not project-specific).
- Key files: `run.py`, `app/routes.py`, `app/models.py`, `config.py`, `requirements.txt`, `Dockerfile`, `docker-compose.yml`.

---

**If you are unsure about a workflow or convention, check for examples in the `app/` directory or ask for clarification.**
