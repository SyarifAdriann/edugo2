import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/essay.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/essay/essay_bloc.dart';
import '../../blocs/essay/essay_event.dart';
import '../../blocs/essay/essay_state.dart';

class EssayFormPage extends StatefulWidget {
  const EssayFormPage({super.key});

  @override
  State<EssayFormPage> createState() => _EssayFormPageState();
}

class _EssayFormPageState extends State<EssayFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  DateTime? _selectedDeadline;

  Future<void> _pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null) return;

    if (!mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 23, minute: 59),
    );
    if (time == null) return;

    setState(() {
      _selectedDeadline = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return;

    if (_selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a deadline')),
      );
      return;
    }

    final essay = Essay(
      title: _titleCtrl.text,
      description: _descCtrl.text,
      subject: authState.user.subject ?? 'General',
      deadline: _selectedDeadline?.toIso8601String(),
      guruId: authState.user.id!,
      createdAt: DateTime.now().toIso8601String(),
    );

    context.read<EssayBloc>().add(CreateEssayEvent(essay));
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final subject = authState is AuthAuthenticated ? (authState.user.subject ?? 'General') : 'General';

    return Scaffold(
      appBar: AppBar(title: const Text('Create Essay')),
      body: BlocListener<EssayBloc, EssayState>(
        listener: (context, state) {
          if (state is EssayOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Essay Created!')),
            );
            Navigator.pop(context);
          } else if (state is EssayFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  initialValue: subject,
                  decoration: const InputDecoration(labelText: 'Mata Pelajaran', enabled: false),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _descCtrl,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('Deadline'),
                  subtitle: Text(_selectedDeadline == null ? 'Not set' : _selectedDeadline.toString()),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: _pickDeadline,
                  shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Save Essay'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}