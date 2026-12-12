FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y curl \ 
    && rm -rf /var/lib/apt/lists/*

COPY fuente/servicio/requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt

COPY fuente/servicio/ .

EXPOSE 5000

CMD ["python", "main.py"]
