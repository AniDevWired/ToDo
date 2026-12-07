const todoModel = require('../model/todo_model');

class TodoServices {

    static async createTodo(userId, title, description) {
        const createTodo = new todoModel({userId, title, description});
        return await createTodo.save();
    }

    static async getTodoData(userId) {
        const todoData = await todoModel.find({userId});
        return todoData;
    }

    static async deleteTodo(id) {
        const deleted = await todoModel.findOneAndDelete({_id: id});
        return deleted;
    }
}

module.exports = TodoServices;