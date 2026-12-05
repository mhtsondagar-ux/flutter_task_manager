
import 'package:flutter/material.dart';

class AddTaskDialog extends StatefulWidget {
  final String? title;
  final String? description;
  final DateTime? dueDate;
  final String? priority;

  const AddTaskDialog({
    super.key,
    this.title,
    this.description,
    this.dueDate,
    this.priority,
  });

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {

  // FORM KEY
  final _formKey = GlobalKey<FormState>();

  // TEXT CONTROLLERS
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  // SELECTED VALUES
  DateTime? selectedDate;
  late String selectedPriority;

  bool showDateError = false;

  // COLORS
  static const Color primaryGreen = Color(0xFF198754);
  static const Color lightGreen = Color(0xFFE8F5EC);
  static const Color backgroundColor = Color(0xFFF8FAF8);
  static const Color textColor = Color(0xFF252525);
  static const Color greyColor = Color(0xFF999999);

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.title ?? '',
    );

    descriptionController = TextEditingController(
      text: widget.description ?? '',
    );

    selectedDate = widget.dueDate;
    selectedPriority = widget.priority ?? 'Medium';
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  String formatDate(DateTime date) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  // SELECT DUE DATE
  Future<void> selectDueDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryGreen,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
        showDateError = false;
      });
    }
  }

  // SAVE TASK
  void saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedDate == null) {
      setState(() {
        showDateError = true;
      });
      return;
    }

    Navigator.pop(context, {
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'dueDate': formatDate(selectedDate!),
      'priority': selectedPriority,
      'isCompleted': false,
    });
  }

  @override
  Widget build(BuildContext context) {

    // RESPONSIVE DIALOG HEIGHT
    final availableHeight = MediaQuery.of(context).size.height -
        MediaQuery.of(context).viewInsets.bottom - 40;

    final dialogHeight = availableHeight.clamp(300.0, 560.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),

      child: SizedBox(
        width: 420,
        height: dialogHeight,

        child: Column(
          children: [

            // HEADER SECTION
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: lightGreen,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),

              child: Row(
                children: [

                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: primaryGreen,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.edit_note_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          widget.title == null
                              ? 'Add New Task'
                              : 'Edit Task',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          'Organize your work efficiently',
                          style: TextStyle(
                            fontSize: 12,
                            color: greyColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),

            // FORM SECTION
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // TASK TITLE
                      const Text(
                        'Task Title',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextFormField(
                        controller: titleController,
                        maxLength: 80,

                        decoration: inputDecoration(
                          hint: 'Enter your task title',
                          icon: Icons.task_alt_rounded,
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Please enter task title';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 14),

                      // DESCRIPTION
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextFormField(
                        controller: descriptionController,
                        maxLength: 500,
                        maxLines: 3,
                        minLines: 3,

                        decoration: inputDecoration(
                          hint: 'Describe your task...',
                          icon: Icons.description_outlined,
                        ).copyWith(
                          alignLabelWithHint: true,
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Please enter description';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 14),

                      // DUE DATE
                      const Text(
                        'Due Date',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      InkWell(
                        onTap: selectDueDate,
                        borderRadius: BorderRadius.circular(12),

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 15,
                          ),

                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFE5EAE5),
                            ),
                          ),

                          child: Row(
                            children: [

                              const Icon(
                                Icons.calendar_month_rounded,
                                color: primaryGreen,
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Text(
                                  selectedDate == null
                                      ? 'Select due date'
                                      : formatDate(selectedDate!),

                                  style: TextStyle(
                                    fontSize: 14,
                                    color: selectedDate == null
                                        ? greyColor
                                        : textColor,
                                  ),
                                ),
                              ),

                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: greyColor,
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (showDateError)
                        const Padding(
                          padding: EdgeInsets.only(top: 6, left: 4),
                          child: Text(
                            'Due date is required',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ),

                      const SizedBox(height: 14),

                      // PRIORITY
                      const Text(
                        'Priority',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),


                      DropdownButtonFormField<String>(
                        value: selectedPriority,

                        isExpanded: true,
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFF198754),
                          size: 24,
                        ),

                        decoration: inputDecoration(
                          hint: 'Select priority',
                          icon: Icons.flag_rounded,
                        ).copyWith(
                          filled: true,
                          fillColor: const Color(0xFFF7FAF7),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                        ),

                        dropdownColor: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        elevation: 8,

                        items: [
                          DropdownMenuItem(
                            value: 'Low',
                            child: Row(
                              children: [
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF198754),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Low',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF252525),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          DropdownMenuItem(
                            value: 'Medium',
                            child: Row(
                              children: [
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFFA726),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Medium',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF252525),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          DropdownMenuItem(
                            value: 'High',
                            child: Row(
                              children: [
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFE05252),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'High',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF252525),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedPriority = value;
                            });
                          }
                        },
                      ),

                    ],
                  ),
                ),
              ),
            ),

            // BOTTOM BUTTONS
            Container(
              padding: const EdgeInsets.all(16),

              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Color(0xFFEEEEEE),
                  ),
                ),
              ),

              child: Row(
                children: [

                  // CANCEL BUTTON
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),

                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        foregroundColor: Colors.grey,
                        side: const BorderSide(
                          color: Color(0xFFDDDDDD),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: const Text('Cancel'),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // SAVE BUTTON
                  Expanded(
                    child: ElevatedButton(
                      onPressed: saveTask,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: Text(
                        widget.title == null
                            ? 'Save Task'
                            : 'Update Task',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // COMMON INPUT DESIGN
  InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: greyColor,
        fontSize: 13,
      ),

      prefixIcon: Icon(
        icon,
        color: primaryGreen,
        size: 21,
      ),

      counterText: '',
      filled: true,
      fillColor: backgroundColor,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFE5EAE5),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: primaryGreen,
          width: 1.5,
        ),
      ),
    );
  }
}
