import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp ({Key? key}) : super(key: key);

@override
Widget build(BuildContext context) {
  return MaterialApp(
    title: 'To-Do App',
    debugShowCheckedModeBanner: false,
    theme : ThemeData(useMaterial3: true, colorSchemeSeed : Colors.indigo),
    home: const TodoPage(), 
  );
 }
}
class Task {
String title;
bool isDone;

Task({required this.title, this.isDone =  false});
}

class TodoPage extends  StatefulWidget {
  const TodoPage({Key ? key}) : super (key: key);
  
  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController controller = TextEditingController();
  final List<Task> tasks = [
    Task(title: 'Learn Flutter', isDone: true),
    Task(title: 'Build an app'),
  ];

  int get remaining => tasks.where((task) => !task.isDone).length;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
      }

  void addTask() {
    final text = controller.text.trim();
    if(text.isEmpty) return;


    setState(() {
      tasks.add(Task(title: text));
    });
    controller.clear();
  } 

  void toggleTask(int index){
    setState(() {
      tasks[index].isDone =  !tasks[index].isDone;
    });
  }
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Tasks ($remaining left)'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration : const InputDecoration(
                      hintText: 'Add a task...',
                      border : OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => addTask(),
                  ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: addTask,
                     child: const Text('Add'),
                    ),
              ],
            ),
    ),

    Expanded (
      child: tasks.isEmpty
      ? const Center(child: Text('No tasks yet. Add one above!'))
      : ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];

      return Dismissible(
        key: ObjectKey(task),
         direction: DismissDirection.endToStart,
         onDismissed: (_)=> deleteTask(index),
         background: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white),
         ),
          child: ListTile(
            leading: Checkbox(
              value: task.isDone,
              onChanged: (_)=> toggleTask(index),
              ), 
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: task.isDone
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,

                  color: task.isDone ? Colors.grey : null,
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: ()=> deleteTask(index),
              ),
         ),
      );
        },
      ),),
      ],
    ),
    );
  }

}