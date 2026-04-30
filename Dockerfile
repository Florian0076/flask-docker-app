# Image de base officielle Python 3.9
FROM python:3.9

# Définit /app comme répertoire de travail dans le conteneur
WORKDIR /app

# Copie app.py depuis ton PC vers /app dans l'image
COPY app.py /app/

# Copie requirements.txt
COPY requirements.txt /app/

# Installe Flask dans l'image
RUN pip install -r requirements.txt

# Commande lancée au démarrage du conteneur
CMD ["python", "app.py"]