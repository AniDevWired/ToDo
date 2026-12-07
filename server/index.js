require('dotenv').config();
const app = require('./app.js');
const db = require('./config/db.js');
const userModel = require('./model/user_model.js');
const todoModel = require('./model/todo_model.js');

const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => {
    res.send("Hello World")
});

app.listen(PORT, () => {
    console.log(`Listening on port http://localhost:${PORT}`);
});