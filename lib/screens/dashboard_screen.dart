import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/animated_button.dart';
import 'add_task_screen.dart';
import 'edit_task_screen.dart';
import 'detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const DashboardScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<Task> tasks;
  String _searchQuery = '';
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    tasks = [];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Task> get _filteredTasks {
    if (_searchQuery.isEmpty) {
      return tasks;
    }
    return tasks
        .where((task) =>
            task.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            task.description.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  void _addTask(Task newTask) {
    setState(() {
      tasks.add(newTask);
    });
  }

  void _deleteTask(String taskId) {
    setState(() {
      tasks.removeWhere((task) => task.id == taskId);
    });
  }

  void _updateTask(Task updatedTask) {
    setState(() {
      final index = tasks.indexWhere((task) => task.id == updatedTask.id);
      if (index != -1) {
        tasks[index] = updatedTask;
      }
    });
  }

  void _reorderTasks(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      final Task task = tasks.removeAt(oldIndex);
      tasks.insert(newIndex, task);
    });
  }

  void _navigateToAddTask() async {
    final newTask = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );

    if (newTask != null && newTask is Task) {
      _addTask(newTask);
    }
  }

  void _navigateToDetail(Task task) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(task: task),
      ),
    );
  }

  void _navigateToEditTask(Task task) async {
    final updatedTask = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditTaskScreen(task: task),
      ),
    );

    if (updatedTask != null && updatedTask is Task) {
      _updateTask(updatedTask);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Thesis/Project Log'),
        centerTitle: true,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: GestureDetector(
                onTap: widget.onThemeToggle,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: Icon(
                    widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    key: ValueKey<bool>(widget.isDarkMode),
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'ค้นหาหรือกรองรายการ...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          // Task List
          Expanded(
            child: _filteredTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _searchQuery.isNotEmpty
                              ? Icons.search_off
                              : Icons.inbox,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'ไม่พบผลการค้นหา'
                              : 'ยังไม่มีงาน',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: Colors.grey[600],
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'ลองค้นหาคำอื่นดู'
                              : 'กดปุ่ม + เพื่อเพิ่มงานใหม่',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.grey[500],
                                  ),
                        ),
                      ],
                    ),
                  )
                : ReorderableListView(
                    onReorder: _reorderTasks,
                    children: [
                      for (int index = 0;
                          index < _filteredTasks.length;
                          index++)
                        Dismissible(
                          key: ValueKey(_filteredTasks[index].id),
                          direction: DismissDirection.horizontal,
                          background: Container(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.only(left: 20),
                            color: Colors.red,
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          secondaryBackground: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            color: Colors.blue,
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                            ),
                          ),
                          confirmDismiss: (direction) async {
                            if (direction == DismissDirection.startToEnd) {
                              // Left swipe (ซ้าย) = Delete
                              return true; // ให้ dismiss ได้
                            } else if (direction ==
                                DismissDirection.endToStart) {
                              // Right swipe (ขวา) = Edit
                              _navigateToEditTask(_filteredTasks[index]);
                              return false; // ไม่ให้ dismiss
                            }
                            return false;
                          },
                          onDismissed: (direction) {
                            if (direction == DismissDirection.startToEnd) {
                              final deletedTask = _filteredTasks[index];
                              _deleteTask(_filteredTasks[index].id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('ลบงาน "${deletedTask.name}" แล้ว'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                          child: TaskTile(
                            task: _filteredTasks[index],
                            onTap: () =>
                                _navigateToDetail(_filteredTasks[index]),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
      floatingActionButton: AnimatedFAB(
        icon: Icons.add,
        onPressed: _navigateToAddTask,
        tooltip: 'เพิ่มงานใหม่',
      ),
    );
  }
}

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const TaskTile({
    Key? key,
    required this.task,
    required this.onTap,
  }) : super(key: key);

  String _getPriorityLabel(int priority) {
    if (priority >= 8) return 'ด่วนมาก 🔴';
    if (priority >= 6) return 'ด่วน 🟠';
    if (priority >= 4) return 'ปกติ 🟡';
    return 'ไม่ด่วน 🟢';
  }

  Color _getPriorityColor(int priority) {
    if (priority >= 8) return Colors.red;
    if (priority >= 6) return Colors.orange;
    if (priority >= 4) return Colors.amber;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _getPriorityColor(task.priority),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  task.priority.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        title: Text(
          task.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          _getPriorityLabel(task.priority),
          style: TextStyle(color: _getPriorityColor(task.priority)),
        ),
        trailing: const Icon(Icons.drag_handle),
        onTap: onTap,
      ),
    );
  }
}
