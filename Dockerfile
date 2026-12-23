FROM ghcr.io/astral-sh/uv:python3.12-trixie-slim

# Indispensable pour LightGBM
RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# uv.lock* : copie aussi le fichier de verrouillage s'il existe
COPY pyproject.toml uv.lock* /app/
COPY app.py /app/app.py
COPY src/ /app/src/

RUN uv sync --no-dev --no-install-project

# On expose le port 80
EXPOSE 80

# Lancement de l'API (ne pas lancer en daemon)
CMD ["uv", "run", "--no-sync", "gunicorn", "app:app", "-b", "0.0.0.0:80", "-w", "4"]