import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentForm extends StatefulWidget {
  final Student? initial;

  const StudentForm({Key? key, this.initial}) : super(key: key);

  @override
  _StudentFormState createState() => _StudentFormState();
}

class _StudentFormState extends State<StudentForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstCtrl;
  late TextEditingController _lastCtrl;
  late TextEditingController _gradeCtrl;

  @override
  void initState() {
    super.initState();
    final s = widget.initial;
    _firstCtrl = TextEditingController(text: s?.prenom ?? '');
    _lastCtrl = TextEditingController(text: s?.nom ?? '');
    _gradeCtrl = TextEditingController(
      text: s != null ? s.noteFinale.toString() : '',
    );
  }

  @override
  void dispose() {
    _firstCtrl.dispose();
    _lastCtrl.dispose();
    _gradeCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final grade = double.tryParse(_gradeCtrl.text.trim()) ?? 0.0;
    final student = Student(
      numeroEtudiant: widget.initial?.numeroEtudiant ?? '',
      prenom: _firstCtrl.text.trim(),
      nom: _lastCtrl.text.trim(),
      className: widget.initial?.className ?? '',
      noteFinale: grade,
    );
    Navigator.of(context).pop(student);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initial == null ? 'Ajouter étudiant' : 'Modifier étudiant',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _firstCtrl,
                decoration: const InputDecoration(labelText: 'Prénom'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
              ),
              TextFormField(
                controller: _lastCtrl,
                decoration: const InputDecoration(labelText: 'Nom'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
              ),
              TextFormField(
                controller: _gradeCtrl,
                decoration: const InputDecoration(labelText: 'Note (0-20)'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final val = double.tryParse(v);
                  if (val == null) return 'Nombre invalide';
                  if (val < 0 || val > 20) return 'Doit être entre 0 et 20';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
