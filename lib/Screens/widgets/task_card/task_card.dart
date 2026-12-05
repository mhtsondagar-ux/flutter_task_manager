
import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String dueDate;
  final String priority;
  final bool isCompleted;

  final ValueChanged<bool> onStatusChanged;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    required this.isCompleted,
    required this.onStatusChanged,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    // Priority Color
    Color priorityColor;

    if (priority == 'High') {
      priorityColor = Colors.red;
    } else if (priority == 'Medium') {
      priorityColor = Colors.orange;
    } else {
      priorityColor = const Color(0xFF198754);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEAEAEA),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // TASK TITLE AND OPTIONS
          Row(
            children: [

              // CHECKBOX
              Checkbox(
                value: isCompleted,
                activeColor: const Color(0xFF198754),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                onChanged: (value) {
                  onStatusChanged(value ?? false);
                },
              ),

              // TASK TITLE
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    decoration: isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: isCompleted
                        ? Colors.grey
                        : const Color(0xFF252525),
                  ),
                ),
              ),

              // EDIT AND DELETE MENU
              PopupMenuButton<String>(
                tooltip: 'More options',
                icon: const Icon(
                  Icons.more_vert_rounded,
                  color: Color(0xFF777777),
                  size: 23,
                ),


                color: Colors.white,
                elevation: 12,
                shadowColor: const Color(0xFF198754).withOpacity(0.22),
                surfaceTintColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(
                    color: Color(0xFFD5EBDD),
                    width: 1.2,
                  ),
                ),


                offset: const Offset(0, 8),

                onSelected: (value) {
                  if (value == 'edit') {
                    onEdit();
                  } else if (value == 'delete') {
                    onDelete();
                  }
                },

                itemBuilder: (context) => [

                  // EDIT OPTION
                  const PopupMenuItem<String>(
                    value: 'edit',
                    height: 48,
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 19,
                          color: Color(0xFF198754),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Edit Task',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF252525),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const PopupMenuDivider(height: 1),

                  // DELETE OPTION
                  const PopupMenuItem<String>(
                    value: 'delete',
                    height: 48,
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          size: 19,
                          color: Colors.red,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Delete Task',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          // TASK DESCRIPTION
          Padding(
            padding: const EdgeInsets.only(left: 48),
            child: Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                height: 1.4,
                color: Color(0xFF888888),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // DUE DATE AND PRIORITY
          Padding(
            padding: const EdgeInsets.only(left: 48),
            child: Row(
              children: [

                const Icon(
                  Icons.calendar_today_outlined,
                  size: 15,
                  color: Color(0xFF999999),
                ),

                const SizedBox(width: 6),

                Text(
                  dueDate,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF888888),
                  ),
                ),

                const Spacer(),

                // PRIORITY
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: priorityColor.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    priority,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: priorityColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
