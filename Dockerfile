# Radar ADS-B en un contenedor: solo la biblioteca estándar de Python.
FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
WORKDIR /app
COPY *.py ./
COPY public ./public
COPY tools ./tools
COPY config.example.json ./
USER 1000:1000
EXPOSE 8090
CMD ["python3", "server.py"]
