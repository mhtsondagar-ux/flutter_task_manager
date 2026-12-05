import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import 'package:task_manager/Models/task_model.dart';
import 'package:task_manager/provider/task_provider.dart';

import 'package:task_manager/Screens/widgets/Empty_state/empty_state.dart';
import 'package:task_manager/Screens/widgets/add_tasks/add_tasks.dart';
import 'package:task_manager/Screens/widgets/app_bar/app_bar.dart';
import 'package:task_manager/Screens/widgets/search_bar/search_bar.dart';
import 'package:task_manager/Screens/widgets/summery_card/summery_card.dart';
import 'package:task_manager/Screens/widgets/task_card/task_card.dart';
import 'package:task_manager/Screens/widgets/task_card/task_filter.dart';
import 'package:task_manager/Screens/widgets/welcome_section/welcome.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Selected Task Filter
  String selectedFilter = 'All';

  // Search Controller
  final TextEditingController searchController = TextEditingController();

  final FocusNode searchFocusNode = FocusNode();
  // ADD AND EDIT TASK
  Future<void> showTaskDialog({TaskModel? task}) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AddTaskDialog(
        title: task?.title,
        description: task?.description,
        dueDate: task == null
            ? null
            : DateFormat('dd MMM yyyy').parseStrict(task.dueDate),
        priority: task?.priority,
      ),
    );

    if (result == null) return;

    // Create Task Model
    final newTask = TaskModel(
      id: task?.id,
      title: result['title'],
      description: result['description'],
      dueDate: result['dueDate'],
      priority: result['priority'],
      isCompleted: task?.isCompleted ?? false,
    );

    try {
      final provider = context.read<TaskProvider>();

      if (task == null) {
        // Add New Task
        await provider.addTask(newTask);
      } else {
        // Update Existing Task
        await provider.updateTask(newTask);
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to save task')));
    }
  }

  // DELETE TASK

// DELETE TASK
  Future<void> deleteTask(TaskModel task) async {
    final confirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),

        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // DELETE ICON
              Container(
                height: 68,
                width: 68,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEEEE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  size: 34,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 20),

              // TITLE
              const Text(
                'Delete Task?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF252525),
                ),
              ),

              const SizedBox(height: 10),

              // DESCRIPTION
              const Text(
                'Are you sure you want to delete this task? '
                    'This action cannot be undone.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Color(0xFF777777),
                ),
              ),

              const SizedBox(height: 26),

              // CANCEL AND DELETE BUTTONS
              Row(
                children: [

                  // CANCEL BUTTON
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext, false);
                      },

                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF555555),
                        side: const BorderSide(
                          color: Color(0xFFE5E5E5),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // DELETE BUTTON
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext, true);
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: const Text(
                        'Delete',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    // EXISTING DELETE LOGIC - UNCHANGED
    if (confirm == true && task.id != null) {
      try {
        await context.read<TaskProvider>().deleteTask(task.id!);
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          const SnackBar(
            content: Text('Unable to delete task'),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: const Color(0xFFF8FAF8),

        appBar: const CustomAppBar(),

        // PROVIDER CONNECTION
        body: Consumer<TaskProvider>(
          builder: (context, taskProvider, child) {
            // All tasks from SQLite
            final tasks = taskProvider.tasks;

            // Task Summary
            final totalTasks = tasks.length;

            final pendingTasks = tasks
                .where((task) => !task.isCompleted)
                .length;

            final completedTasks = tasks
                .where((task) => task.isCompleted)
                .length;

            // SEARCH + FILTER
            final filteredTasks = tasks.where((task) {
              final searchMatch = task.title.toLowerCase().contains(
                searchController.text.toLowerCase(),
              );

              final filterMatch =
                  selectedFilter == 'All' ||
                  (selectedFilter == 'Pending' && !task.isCompleted) ||
                  (selectedFilter == 'Completed' && task.isCompleted);

              return searchMatch && filterMatch;
            }).toList();

            // Loading Screen
            if (taskProvider.isLoading && tasks.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF198754)),
              );
            }

            // Error Screen
            if (taskProvider.error != null && tasks.isEmpty) {
              return Center(child: Text(taskProvider.error!));
            }

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // Welcome Section
                    const WelcomeSection(),

                    const SizedBox(height: 22),

                    // Search Bar
                    TaskSearchBar(
                      controller: searchController,
                      focusNode: searchFocusNode,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),

                    const SizedBox(height: 22),

                    // Task Summary Heading
                    const Text(
                      'Task Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF252525),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Summary Cards
                    Row(
                      children: [
                        Expanded(
                          child: SummaryCard(
                            title: 'Total Tasks',
                            count: totalTasks,
                            icon: Icons.assignment_outlined,
                            backgroundColor: const Color(0xFFE8F5EC),
                            iconColor: const Color(0xFF198754),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: SummaryCard(
                            title: 'Pending',
                            count: pendingTasks,
                            icon: Icons.access_time,
                            backgroundColor: const Color(0xFFFFF4DD),
                            iconColor: Colors.orange,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: SummaryCard(
                            title: 'Completed',
                            count: completedTasks,
                            icon: Icons.check_circle_outline,
                            backgroundColor: const Color(0xFFE6F5EB),
                            iconColor: const Color(0xFF198754),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // My Tasks Heading
                    const Text(
                      'My Tasks',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF252525),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Task Filter
                    TaskFilter(
                      selectedFilter: selectedFilter,
                      onFilterChanged: (value) {
                        setState(() {
                          selectedFilter = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // EMPTY STATE / TASK LIST
                    if (tasks.isEmpty)
                      const EmptyState()
                    else if (filteredTasks.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            'No matching tasks found',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ),
                      )
                    else
                      Column(
                        children: filteredTasks.map((task) {
                          return TaskCard(
                            title: task.title,
                            description: task.description,
                            dueDate: task.dueDate,
                            priority: task.priority,
                            isCompleted: task.isCompleted,

                            // UPDATE TASK STATUS
                            onStatusChanged: (value) async {
                              final updatedTask = TaskModel(
                                id: task.id,
                                title: task.title,
                                description: task.description,
                                dueDate: task.dueDate,
                                priority: task.priority,
                                isCompleted: value,
                              );

                              await context.read<TaskProvider>().updateTask(
                                updatedTask,
                              );
                            },

                            // EDIT TASK
                            onEdit: () {
                              showTaskDialog(task: task);
                            },

                            // DELETE TASK
                            onDelete: () {
                              deleteTask(task);
                            },
                          );
                        }).toList(),
                      ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        ),

        // ADD TASK BUTTON
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showTaskDialog();
          },

          backgroundColor: const Color(0xFF198754),
          elevation: 5,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          child: const Icon(Icons.add, color: Colors.white, size: 40),
        ),

        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      );
  }
}
