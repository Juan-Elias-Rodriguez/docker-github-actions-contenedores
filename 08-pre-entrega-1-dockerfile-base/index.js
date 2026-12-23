const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Ruta de bienvenida: devuelve un JSON simple para validar el contenedor
app.get('/', (req, res) => {
  res.json({ mensaje: 'Hola desde Docker', app: 'mi-app-node', estado: 'ok' });
});

app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
