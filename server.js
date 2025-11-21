import express from 'express';
import { db } from './db.js';
import path from 'path';
import { fileURLToPath } from 'url';

const app = express();
const PORT = 3000;

// Path correcto para __dirname
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Middleware
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, 'public')));

// Verificar conexión a la DB
(async () => {
    try {
        await db.query('SELECT 1');
        console.log('✅ Conexión a la base de datos exitosa');
    } catch (err) {
        console.error('❌ Error de conexión a la base de datos:', err);
    }
})();

// LOGIN
app.post('/api/login', async (req, res) => {
    const { email, password } = req.body;
    try {
        const [rows] = await db.query('SELECT * FROM usuarios WHERE email=? AND password=?', [email, password]);
        if(rows.length > 0){
            res.json({ success:true, usuario: rows[0] });
        } else {
            res.json({ success:false, message:'Usuario o contraseña incorrecta' });
        }
    } catch(err){
        console.error(err);
        res.status(500).json({ success:false, message:'Error en el servidor' });
    }
});

// OBTENER PRODUCTOS
app.get('/api/productos', async (req,res)=>{
    try{
        const [rows] = await db.query('SELECT * FROM productos');
        res.json(rows);
    } catch(err){
        console.error(err);
        res.status(500).json({ message:'Error al obtener productos' });
    }
});

// OBTENER CARRITO
app.get('/api/carrito/:usuario_id', async (req,res)=>{
    const usuario_id = req.params.usuario_id;
    try{
        const [rows] = await db.query(`
            SELECT c.id as carrito_id, p.id as producto_id, p.nombre, p.precio, c.cantidad
            FROM carrito c
            JOIN productos p ON c.producto_id = p.id
            WHERE c.usuario_id=?
        `, [usuario_id]);
        res.json(rows);
    } catch(err){
        console.error(err);
        res.status(500).json({ message:'Error al obtener carrito' });
    }
});

// AGREGAR AL CARRITO
app.post('/api/carrito', async (req,res)=>{
    const { usuario_id, producto_id, cantidad } = req.body;
    try{
        const [rows] = await db.query('SELECT * FROM carrito WHERE usuario_id=? AND producto_id=?', [usuario_id, producto_id]);
        if(rows.length > 0){
            await db.query('UPDATE carrito SET cantidad = cantidad + ? WHERE id=?', [cantidad, rows[0].id]);
        } else {
            await db.query('INSERT INTO carrito (usuario_id, producto_id, cantidad) VALUES (?,?,?)', [usuario_id, producto_id, cantidad]);
        }
        res.json({ success:true });
    } catch(err){
        console.error(err);
        res.status(500).json({ success:false });
    }
});

// ELIMINAR DEL CARRITO
app.delete('/api/carrito/:id', async (req,res)=>{
    const id = req.params.id;
    try{
        await db.query('DELETE FROM carrito WHERE id=?', [id]);
        res.json({ success:true });
    } catch(err){
        console.error(err);
        res.status(500).json({ success:false });
    }
});

// INICIAR SERVIDOR
app.listen(PORT, ()=> console.log(`Servidor corriendo en http://localhost:${PORT}`));
