# Base image Python
FROM python:3.12-slim

# Définir le working directory
WORKDIR /app

# Copier les fichiers requirements
COPY requirements.txt .

# Installer les dépendances Python
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code de l'application
COPY . .

# Exposer le port Flask
EXPOSE 5000

# Commande pour lancer Flask
CMD ["python", "run.py"]
