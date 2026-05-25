import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/validators.dart';
import '../viewmodels/tasks_viewmodel.dart';
import '../../domain/entities/task.dart';

class TaskFormScreen extends StatefulWidget {
  final Task? task;

  const TaskFormScreen({super.key, this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  bool _isCompleted = false;

  bool get isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    _isCompleted = widget.task?.isCompleted ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      final viewModel = context.read<TasksViewModel>();
      final task = Task(
        id: widget.task?.id ?? '',  // Si es nuevo, el ID se generará en el backend
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        isCompleted: _isCompleted,
      );

      if (isEditing) {
        await viewModel.updateTask(task);
      } else {
        await viewModel.createTask(task);
      }

      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TasksViewModel>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Tarea' : 'Nueva Tarea'),
        actions: [
          // Botón de guardar en la AppBar
          TextButton.icon(
            onPressed: viewModel.isLoading ? null : _handleSubmit,
            icon: viewModel.isLoading
                ? const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.save),
            label: const Text('Guardar'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Campo de título
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  prefixIcon: Icon(Icons.title),
                  hintText: '¿Qué necesitas hacer?',
                ),
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                validator: Validators.title,
                autofocus: !isEditing,
              ),
              const SizedBox(height: 20),

              // Campo de descripción
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  prefixIcon: Icon(Icons.description),
                  hintText: 'Describe tu tarea en detalle...',
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                validator: Validators.description,
              ),

              // Solo mostrar el switch de completado en edición
              if (isEditing) ...[
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        Icon(
                          _isCompleted ? Icons.check_circle : Icons.pending,
                          color: _isCompleted ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Text('Tarea completada'),
                        ),
                        Switch(
                          value: _isCompleted,
                          onChanged: (value) {
                            setState(() {
                              _isCompleted = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // Botón principal de guardar
              ElevatedButton.icon(
                onPressed: viewModel.isLoading ? null : _handleSubmit,
                icon: viewModel.isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : Icon(isEditing ? Icons.save : Icons.add_task),
                label: Text(isEditing ? 'Actualizar Tarea' : 'Crear Tarea'),
              ),

              // Botón de cancelar
              if (isEditing) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: viewModel.isLoading
                      ? null
                      : () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Cancelar'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}