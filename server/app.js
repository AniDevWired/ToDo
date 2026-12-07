const express = require('express');
const body_parser = require('body-parser');
const userRouter = require('./routers/user_route');
const todoRouter = require('./routers/todo_route');

const app = express();

app.use(body_parser.json());
app.use('/', userRouter);
app.use('/', todoRouter);

module.exports = app;