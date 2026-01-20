import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/essay/essay_bloc.dart';
import '../../blocs/essay/essay_event.dart';
import '../../blocs/essay/essay_state.dart';
import '../guru/essay_form_page.dart';
import '../guru/essay_grading_page.dart';
import '../siswa/essay_submit_page.dart';

class EssayListPage extends StatefulWidget {
  final bool isGuru;
  final String? subject; // Added subject

  const EssayListPage({super.key, required this.isGuru, this.subject});

  @override
  State<EssayListPage> createState() => _EssayListPageState();
}

class _EssayListPageState extends State<EssayListPage> {
  @override
  void initState() {
    super.initState();
    _loadEssays();
  }

  @override
  void didUpdateWidget(EssayListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.subject != widget.subject) {
      _loadEssays();
    }
  }

  void _loadEssays() {
    context.read<EssayBloc>().add(LoadEssays(subject: widget.subject));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.subject ?? 'Essays')),
      floatingActionButton: widget.isGuru
          ? FloatingActionButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EssayFormPage()),
                );
                _loadEssays();
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: BlocBuilder<EssayBloc, EssayState>(
        builder: (context, state) {
          if (state is EssayLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is EssayFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}'),
                  ElevatedButton(
                    onPressed: _loadEssays,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          if (state is EssayListLoaded) {
            if (state.essays.isEmpty) {
              return const Center(child: Text('No essays found.'));
            }
            return ListView.builder(
              itemCount: state.essays.length,
              itemBuilder: (context, index) {
                final essay = state.essays[index];
                final deadline = essay.deadline != null ? DateTime.parse(essay.deadline!) : null;
                final isExpired = deadline != null && DateTime.now().isAfter(deadline);

                return ListTile(
                  title: Text(essay.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(essay.description ?? ''),
                      if (deadline != null)
                        Text(
                          'Deadline: ${deadline.toString().split('.')[0]}',
                          style: TextStyle(color: isExpired ? Colors.red : Colors.grey),
                        ),
                    ],
                  ),
                  trailing: isExpired ? const Text('EXPIRED', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)) : null,
                  onTap: () {
                    if (widget.isGuru) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EssayGradingPage(essay: essay),
                        ),
                      );
                    } else {
                      if (isExpired) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Submission closed for this essay')));
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EssaySubmitPage(essay: essay),
                        ),
                      );
                    }
                  },
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}