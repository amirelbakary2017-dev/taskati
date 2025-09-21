import 'package:flutter/material.dart';
import '../../data/models/task_model.dart';


class TaskCard extends StatelessWidget {
final TaskModel task;
final VoidCallback? onToggle;
final VoidCallback? onEdit;


const TaskCard({super.key, required this.task, this.onToggle, this.onEdit});

  get $ => null;


@override
Widget build(BuildContext context) {
return Card(
color: Color(task.color),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
child: ListTile(
title: Text(task.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
subtitle: Text(
  "${task.startTime} - ${task.endTime}\n${task.description}",
  style: const TextStyle(
    color: Colors.white70,
  ),
),
isThreeLine: true,
trailing: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
IconButton(
onPressed: onEdit,
icon: const Icon(Icons.edit, color: Colors.white),
),
Checkbox(value: task.isCompleted, onChanged: (_) => onToggle?.call(), checkColor: Colors.black),
],
),
),
);
}
}

