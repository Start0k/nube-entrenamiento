const express = require('express');
const app = express();

app.get('/', (req, res) => {
    res.send('Practica de Nube funcionando correctamente V2');
});

app.listen(3000, '0.0.0.0');
