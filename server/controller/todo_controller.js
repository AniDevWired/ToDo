const TodoServices = require('../services/todo_services');

exports.createTodo = async(req, res, next) => {
    try {
        const { title, description } = req.body;
        const userId = req.body.userId || req.body.userID;

        let todo = await TodoServices.createTodo(userId, title, description);
        res.status(201).json({
            status: true,
            success: todo,
        });

    } catch (error) {
        next(error);
    }
};

exports.getUserTodo = async(req, res, next) => {
    try {
        const userId = req.body.userId || req.body.userID;

        let todo = await TodoServices.getTodoData(userId);
        res.status(201).json({
            status: true,
            success: todo,
        });

    } catch (error) {
        next(error);
    }
};

exports.deleteTodo = async(req, res, next) => {
    try {
        const { id } = req.body;

        let deleted = await TodoServices.deleteTodo(id);
        res.status(201).json({
            status: true,
            success: deleted,
        });

    } catch (error) {
        next(error);
    }
};