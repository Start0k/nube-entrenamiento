from flask import Flask, jsonify, request
import psycopg2
import os

app = Flask(__name__)

def conectar():
    return psycopg2.connect(
        host=os.environ["DB_HOST"],
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        dbname=os.environ["DB_NAME"],
        port=5432
    )

@app.get("/")
def inicio():
    return "Sistema de Pedidos"

@app.get("/health")
def health():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT 1")
        return "OK", 200
    except Exception:
        return "ERROR", 503

@app.get("/pedidos")
def pedidos():
    try:
        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("""
                    SELECT p.id, c.nombre, p.total
                    FROM pedidos p
                    JOIN clientes c
                    ON p.cliente_id = c.id
                    ORDER BY p.id
                """)
                datos = cur.fetchall()

        return jsonify([
            {
                "id": fila[0],
                "cliente": fila[1],
                "total": fila[2]
            }
            for fila in datos
        ])
    except Exception:
        return jsonify({"error": "Error de BD"}), 500

@app.post("/pedidos")
def crear_pedido():
    try:
        datos = request.get_json()

        with conectar() as conn:
            with conn.cursor() as cur:
                cur.execute("""
                    INSERT INTO pedidos (cliente_id, total)
                    VALUES (%s, %s)
                    RETURNING id
                """, (datos["cliente_id"], datos["total"]))

                nuevo_id = cur.fetchone()[0]

        return jsonify({"id": nuevo_id}), 201

    except Exception:
        return jsonify({"error": "Error al crear pedido"}), 400

app.run(host="0.0.0.0", port=5000)
