import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:todo/utils/colors.dart';
import 'package:todo/utils/text_field.dart';
import 'package:velocity_x/velocity_x.dart';

class DashboardPage extends StatefulWidget {
  final String token;
  const new({super.key, required this.token});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late String email;
  late String userId;
  final TextEditingController _todoTitle = TextEditingController();
  final TextEditingController _todoDesc = TextEditingController();
  List? items;
  //final List<String>? test = List<String>.generate(10, (i) => "item ${i+1}");
  bool _isNotValidate = false;

  @override
  void initState() {
    super.initState();
    Map<String, dynamic> jwtDecoderToken = JwtDecoder.decode(widget.token);

    userId = jwtDecoderToken['_id'];
    getTodoList(userId);
  }

  // register user
  void addTodo() async {
    if (_todoTitle.text.isEmpty || _todoDesc.text.isEmpty) {
      setState(() {
        _isNotValidate = true;
      });
      return;
    }

    setState(() {
      _isNotValidate = false;
    });

    Map<String, String> regBody = {
      "userId": userId,
      "title": _todoTitle.text.trim(),
      "description": _todoDesc.text.trim(),
    };

    var response = await http.post(
      Uri.parse(dotenv.get('ADD')),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(regBody),
    );

    var jsonResponse = jsonDecode(response.body);

    if (jsonResponse['status']) {
      if (!mounted) return;
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(builder: (context) => LoginPage()),
      // );
      getTodoList(userId);
      _todoTitle.clear();
      _todoDesc.clear();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Task Added",
            style: TextStyle(color: onSurface, fontSize: 16, letterSpacing: 2),
            textAlign: TextAlign.center,
          ),
          backgroundColor: surface,
        ),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Something went wrong",
            style: TextStyle(color: error, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          backgroundColor: onSurface,
        ),
      );
    }
  }

  // get to-do list
  void getTodoList(String userId) async {
    var regBody = {"userId": userId};

    var response = await http.post(
      Uri.parse(dotenv.get('GET')),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(regBody),
    );

    var jsonResponse = jsonDecode(response.body);

    items = jsonResponse["success"];

    setState(() {});
  }

  // delete id
  void deleteTodo(String id) async {
    var regBody = {"id": id};

    var response = await http.post(
      Uri.parse(dotenv.get('DELETE')),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(regBody),
    );

    var jsonResponse = jsonDecode(response.body);

    if (jsonResponse["status"]) {
      getTodoList(userId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Task Deleted",
            style: TextStyle(color: onPrimary, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          backgroundColor: primary,
        ),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Something went wrong",
            style: TextStyle(color: error, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          backgroundColor: onSurface,
        ),
      );
    }
  }

  @override
  void dispose() {
    _todoTitle.dispose();
    _todoDesc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tertiary,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(
              top: 60.0,
              left: 30.0,
              right: 30.0,
              bottom: 30.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10.0),
                Text(
                  'To-Do with Flutter + NodeJS + Mongodb',
                  style: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.w700,
                    color: secondary,
                  ),
                ),
                SizedBox(height: 8.0),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: onSurface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: items == null
                    ? null
                    : ListView.builder(
                        itemCount: items!.length,
                        padding: EdgeInsets.all(10),
                        itemBuilder: (BuildContext content, int index) {
                          return Slidable(
                            key: const ValueKey(0),
                            endActionPane: ActionPane(
                              motion: const ScrollMotion(),
                              dismissible: DismissiblePane(onDismissed: () {}),
                              children: [
                                SlidableAction(
                                  borderRadius: BorderRadius.circular(10),
                                  backgroundColor: error,
                                  foregroundColor: onPrimary,
                                  icon: Icons.delete,
                                  label: 'Delete',
                                  onPressed: (BuildContext context) {
                                    deleteTodo('${items![index]['_id']}');
                                  },
                                ),
                              ],
                            ),
                            child: Card(
                              borderOnForeground: false,
                              child: ListTile(
                                leading: Icon(Icons.task),
                                title: Text(
                                  '${items![index]['title']}',
                                  style: TextStyle(color: primary),
                                ),
                                subtitle: Text(
                                  '${items![index]['description']}',
                                ),
                                trailing: Icon(Icons.arrow_back),
                                iconColor: secondary,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _displayTextInputDialog(context),
        tooltip: 'Add-ToDo',
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> _displayTextInputDialog(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Add To-Do',
            style: TextStyle(fontSize: 22, color: primary, letterSpacing: 2),
          ),
          backgroundColor: onSurface,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyCustomTextField(
                controller: _todoTitle,
                enableSuggestions: true,
                errorText: _isNotValidate ? "Enter proper info" : null,
                hintText: "title",
                obscureText: false,
                readOnly: false,
              ).py4(),
              MyCustomTextField(
                controller: _todoDesc,
                enableSuggestions: true,
                errorText: _isNotValidate ? "Enter proper info" : null,
                hintText: "description",
                obscureText: false,
                readOnly: false,
              ).py8(),
              ElevatedButton(
                onPressed: addTodo,
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll<Color>(primary),
                ),
                child: Text(
                  "Add",
                  style: TextStyle(color: onPrimary, letterSpacing: 2),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
