import 'package:material_ui/material_ui.dart';

import '../models/measurement_record.dart';
import '../providers/measora_controller.dart';
import '../utils/formatters.dart';
import '../widgets/section_card.dart';

class MeasureScreen extends StatefulWidget {
  const MeasureScreen({super.key, required this.controller});

  final MeasoraController controller;

  @override
  State<MeasureScreen> createState() => _MeasureScreenState();
}

class _MeasureScreenState extends State<MeasureScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _valueController = TextEditingController();
  final _notesController = TextEditingController();

  String _category = 'Length';
  static const List<String> _categories = [
    'Length',
    'Area',
    'Volume',
    'Weight',
    'General',
  ];

  String get _defaultUnit {
    final isMetric = widget.controller.unitSystem == UnitSystem.metric;
    return switch (_category) {
      'Length' => isMetric ? 'm' : 'ft',
      'Area' => isMetric ? 'm²' : 'ft²',
      'Volume' => isMetric ? 'L' : 'gal',
      'Weight' => isMetric ? 'kg' : 'lb',
      _ => 'units',
    };
  }

  @override
  void dispose() {
    _titleController.dispose();
    _valueController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveMeasurement() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final record = MeasurementRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      category: _category,
      primaryValue: double.parse(_valueController.text.trim()),
      primaryUnit: _defaultUnit,
      createdAt: DateTime.now(),
      notes: _notesController.text.trim(),
    );

    await widget.controller.addRecord(record);
    if (!mounted) return;

    _titleController.clear();
    _valueController.clear();
    _notesController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Measurement saved locally.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Measurement')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SectionCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _titleController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      hintText: 'e.g. Living room width',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Title is required.'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: _categories
                        .map(
                          (cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _category = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _valueController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Value ($_defaultUnit)',
                      hintText: 'Enter measurement value',
                    ),
                    validator: (raw) =>
                        Formatters.positiveNumberValidator(raw, field: 'Value'),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      hintText: 'Add context or reference details',
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _saveMeasurement,
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Save measurement'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
