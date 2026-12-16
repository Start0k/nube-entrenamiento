const express = require("express");
const mysql = require("mysql2/promise");
const cors = require("cors");

const app = express();
app.use(cors());

const db = mysql.createPool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME
});

app.get("/", (req, res) => {
    res.send("Servidor funcionando");
});

app.get("/health", async (req, res) => {
    try {
        await db.query("SELECT 1");
        res.status(200).send("OK");
    } catch (error) {
        res.status(503).send("ERROR");
    }
});

app.get("/productos", async (req, res) => {
    try {
        const [rows] = await db.query("SELECT * FROM productos");
        res.json(rows);
    } catch (error) {
        res.status(500).send("Error de base de datos");
    }
});

app.listen(3000, "0.0.0.0");
