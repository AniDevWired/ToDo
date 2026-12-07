const mongoose = require('mongoose');

const uri = process.env.MONGODB_URI;

if (!uri) {
    console.error("MONGODB_URI is missing! Check your .env file.");
}

const connection = mongoose.createConnection(uri);

connection.on('open', () => {
    console.log("MongoDB connected!!");
});

connection.on('error', (err) => {
    console.error("MongoDB connection error:", err.message);
});

module.exports = connection;