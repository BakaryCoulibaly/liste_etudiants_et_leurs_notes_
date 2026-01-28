import 'package:flutter/material.dart';
import '../models/student.dart';
import 'student_form.dart';

class StudentListScreen extends StatefulWidget {
  final List<Student>? initialStudents;

  const StudentListScreen({Key? key, this.initialStudents}) : super(key: key);

  @override
  _StudentListScreenState createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  List<Student> students = [];
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchMode = 'Numéro'; // 'Numéro' or 'Nom'

  @override
  void initState() {
    super.initState();
    if (widget.initialStudents != null) {
      students = List.from(widget.initialStudents!);
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Student> get _filteredStudents {
    final q = _searchCtrl.text.trim().toLowerCase();
    if (q.isEmpty) return students;
    if (_searchMode == 'Numéro') {
      return students
          .where((s) => s.numeroEtudiant.toLowerCase().contains(q))
          .toList();
    } else {
      return students
          .where(
            (s) =>
                s.prenom.toLowerCase().contains(q) ||
                s.nom.toLowerCase().contains(q),
          )
          .toList();
    }
  }

  Future<void> _openForm({Student? initial, int? index}) async {
    final result = await Navigator.of(context).push<Student>(
      MaterialPageRoute(builder: (_) => StudentForm(initial: initial)),
    );
    if (result == null) return;
    setState(() {
      if (index == null) {
        students.add(result);
      } else {
        students[index] = result;
      }
    });
  }

  void _delete(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmer'),
        content: const Text('Supprimer cet étudiant ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() => students.removeAt(index));
              Navigator.of(context).pop();
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  double average() {
    if (students.isEmpty) return 0;
    double sum = 0;
    for (var s in students) sum += s.noteFinale;
    return sum / students.length;
  }

  double best() {
    if (students.isEmpty) return 0;
    double m = students[0].noteFinale;
    for (var s in students) if (s.noteFinale > m) m = s.noteFinale;
    return m;
  }

  double worst() {
    if (students.isEmpty) return 0;
    double m = students[0].noteFinale;
    for (var s in students) if (s.noteFinale < m) m = s.noteFinale;
    return m;
  }

  int admittedCount() {
    int c = 0;
    for (var s in students) if (s.noteFinale >= 10) c++;
    return c;
  }

  int failedCount() {
    return students.length - admittedCount();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Étudiants')),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                DropdownButton<String>(
                  value: _searchMode,
                  items: const [
                    DropdownMenuItem(value: 'Numéro', child: Text('Numéro')),
                    DropdownMenuItem(value: 'Nom', child: Text('Nom')),
                  ],
                  onChanged: (v) => setState(() => _searchMode = v ?? 'Numéro'),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    decoration: InputDecoration(
                      hintText: _searchMode == 'Numéro'
                          ? 'Recherche par numéro'
                          : 'Recherche par prénom/nom',
                      suffixIcon: _searchCtrl.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () =>
                                  setState(() => _searchCtrl.clear()),
                            ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('Moyenne'),
                    Text(average().toStringAsFixed(2)),
                  ],
                ),
                Column(
                  children: [
                    const Text('Meilleure'),
                    Text(best().toStringAsFixed(2)),
                  ],
                ),
                Column(
                  children: [
                    const Text('Plus faible'),
                    Text(worst().toStringAsFixed(2)),
                  ],
                ),
                Column(
                  children: [const Text('Admis'), Text('${admittedCount()}')],
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: _filteredStudents.isEmpty
                ? const Center(
                    child: Text('Aucun étudiant. Ajouter via le bouton +'),
                  )
                : ListView.builder(
                    itemCount: _filteredStudents.length,
                    itemBuilder: (context, index) {
                      final s = _filteredStudents[index];
                      return ListTile(
                        title: Text('${s.prenom} ${s.nom}'),
                        subtitle: Text(
                          'N°${s.numeroEtudiant} • ${s.className} • Note: ${s.noteFinale}',
                        ),
                        onTap: () {
                          // find real index in full list
                          final realIndex = students.indexOf(s);
                          _openForm(
                            initial: s,
                            index: realIndex == -1 ? null : realIndex,
                          );
                        },
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            final realIndex = students.indexOf(s);
                            if (realIndex != -1) _delete(realIndex);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
