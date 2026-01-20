import 'package:flutter/material.dart';
import '../../../domain/entities/question.dart';

class QuestionDialog extends StatefulWidget {
  const QuestionDialog({super.key});

  @override
  State<QuestionDialog> createState() => _QuestionDialogState();
}

class _QuestionDialogState extends State<QuestionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _textCtrl = TextEditingController();
  final _optACtrl = TextEditingController();
  final _optBCtrl = TextEditingController();
  final _optCCtrl = TextEditingController();
  final _optDCtrl = TextEditingController();
  String _correctOption = 'A';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Question'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _textCtrl,
                decoration: const InputDecoration(labelText: 'Question Text'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _optACtrl,
                decoration: const InputDecoration(labelText: 'Option A'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _optBCtrl,
                decoration: const InputDecoration(labelText: 'Option B'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _optCCtrl,
                decoration: const InputDecoration(labelText: 'Option C'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _optDCtrl,
                decoration: const InputDecoration(labelText: 'Option D'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              DropdownButtonFormField<String>(
                value: _correctOption,
                decoration: const InputDecoration(labelText: 'Correct Option'),
                items: ['A', 'B', 'C', 'D']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _correctOption = v!),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final question = Question(
                questionText: _textCtrl.text,
                optionA: _optACtrl.text,
                optionB: _optBCtrl.text,
                optionC: _optCCtrl.text,
                optionD: _optDCtrl.text,
                correctOption: _correctOption,
                weight: 0.0, // Weight will be auto-calculated
              );
              Navigator.pop(context, question);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}