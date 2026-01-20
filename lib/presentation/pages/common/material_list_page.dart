import 'package:flutter/material.dart' hide MaterialState;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/material/material_bloc.dart';
import '../../blocs/material/material_event.dart';
import '../../blocs/material/material_state.dart';
import '../guru/material_form_page.dart';
import 'material_detail_page.dart';

class MaterialListPage extends StatefulWidget {
  final bool isGuru;
  final int? currentUserId;
  final String? subject; // Added subject

  const MaterialListPage({super.key, required this.isGuru, this.currentUserId, this.subject});

  @override
  State<MaterialListPage> createState() => _MaterialListPageState();
}

class _MaterialListPageState extends State<MaterialListPage> {
  @override
  void initState() {
    super.initState();
    _loadMaterials();
  }

  @override
  void didUpdateWidget(MaterialListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.subject != widget.subject) {
      _loadMaterials();
    }
  }

  void _loadMaterials() {
    context.read<MaterialBloc>().add(
          LoadMaterials(
            guruId: widget.isGuru ? widget.currentUserId : null,
            subject: widget.subject, // Pass subject
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.subject ?? 'Materials')),
      floatingActionButton: widget.isGuru
          ? FloatingActionButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MaterialFormPage()),
                );
                _loadMaterials();
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: BlocListener<MaterialBloc, MaterialState>(
        listener: (context, state) {
          if (state is MaterialOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Operation Successful')),
            );
            _loadMaterials();
          }
        },
        child: BlocBuilder<MaterialBloc, MaterialState>(
          builder: (context, state) {
            if (state is MaterialLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is MaterialFailure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Error: ${state.message}'),
                    ElevatedButton(
                      onPressed: _loadMaterials,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            if (state is MaterialLoaded) {
              if (state.materials.isEmpty) {
                return const Center(child: Text('No materials found.'));
              }
              return ListView.builder(
                itemCount: state.materials.length,
                itemBuilder: (context, index) {
                  final material = state.materials[index];
                  return ListTile(
                    title: Text(material.title),
                    subtitle: Text(material.description ?? 'No description'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MaterialDetailPage(material: material),
                        ),
                      );
                    },
                    trailing: widget.isGuru
                        ? IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              context
                                  .read<MaterialBloc>()
                                  .add(DeleteMaterial(material.id!));
                            },
                          )
                        : null,
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
