import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/animated_button.dart';

class EditTaskScreen extends StatefulWidget {
  final Task task;

  const EditTaskScreen({
    Key? key,
    required this.task,
  }) : super(key: key);

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priorityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.task.name);
    _descriptionController =
        TextEditingController(text: widget.task.description);
    _priorityController =
        TextEditingController(text: widget.task.priority.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priorityController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกชื่องาน';
    }
    return null;
  }

  String? _validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกรายละเอียด';
    }
    if (value.length < 10) {
      return 'รายละเอียดต้องมีความยาวอย่างน้อย 10 ตัวอักษร';
    }
    return null;
  }

  String? _validatePriority(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกระดับความสำคัญ';
    }
    final priority = int.tryParse(value);
    if (priority == null) {
      return 'ต้องเป็นตัวเลขเท่านั้น';
    }
    if (priority < 1 || priority > 10) {
      return 'ต้องอยู่ระหว่าง 1 ถึง 10';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final updatedTask = widget.task.copyWith(
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        priority: int.parse(_priorityController.text),
      );

      Navigator.pop(context, updatedTask);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขงาน'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Task Name Field
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'ชื่องาน',
                    hintText: 'กรอกชื่องานที่ต้องทำ',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.title),
                  ),
                  validator: _validateName,
                ),
                const SizedBox(height: 16),

                // Description Field
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: 'รายละเอียด/หมายเหตุ',
                    hintText: 'กรอกรายละเอียดชัดเจน (อย่างน้อย 10 ตัวอักษร)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.description),
                  ),
                  minLines: 3,
                  maxLines: 6,
                  validator: _validateDescription,
                ),
                const SizedBox(height: 16),

                // Priority Field
                TextFormField(
                  controller: _priorityController,
                  decoration: InputDecoration(
                    labelText: 'ระดับความสำคัญ (1-10)',
                    hintText: '1 = ไม่ด่วน, 10 = ด่วนมากที่สุด',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.priority_high),
                  ),
                  keyboardType: TextInputType.number,
                  validator: _validatePriority,
                ),
                const SizedBox(height: 24),

                // Priority Scale Guide
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[850]
                        : Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[700]!
                          : Colors.blue[200]!,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'คำแนะนำระดับความสำคัญ:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildPriorityGuide('1-3', 'ไม่ด่วน 🟢', Colors.green),
                      _buildPriorityGuide('4-6', 'ปกติ 🟡', Colors.amber),
                      _buildPriorityGuide('7-8', 'ด่วน 🟠', Colors.orange),
                      _buildPriorityGuide('9-10', 'ด่วนมาก 🔴', Colors.red),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: AnimatedButton(
                    label: 'บันทึกการแก้ไข',
                    onPressed: _submitForm,
                  ),
                ),
                const SizedBox(height: 12),

                // Cancel Button
                SizedBox(
                  width: double.infinity,
                  child: AnimatedButton(
                    label: 'ยกเลิก',
                    onPressed: () => Navigator.pop(context),
                    isOutlined: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityGuide(String range, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text('$range: $label'),
        ],
      ),
    );
  }
}
