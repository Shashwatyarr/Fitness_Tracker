import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/fitness_provider.dart';
import '../../data/models/activity.dart';
import '../../core/theme.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({Key? key}) : super(key: key);

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  
  String _title = '';
  String _type = 'Running';
  int _duration = 0;
  int _calories = 0;

  final List<String> _activityTypes = ['Running', 'Cycling', 'Swimming', 'Weightlifting', 'Yoga', 'Other'];

  void _saveActivity() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final activity = Activity(
        title: _title,
        type: _type,
        durationMinutes: _duration,
        caloriesBurned: _calories,
        date: DateTime.now(),
      );

      Provider.of<FitnessProvider>(context, listen: false).addActivity(activity);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Activity'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Activity Title',
                  prefixIcon: Icon(Icons.title, color: AppTheme.primary),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Please enter a title' : null,
                onSaved: (val) => _title = val!,
              ),
              const SizedBox(height: 24),
              DropdownButtonFormField<String>(
                value: _type,
                decoration: const InputDecoration(
                  labelText: 'Activity Type',
                  prefixIcon: Icon(Icons.category, color: AppTheme.primary),
                ),
                dropdownColor: AppTheme.cardColor,
                items: _activityTypes.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _type = val!;
                  });
                },
                onSaved: (val) => _type = val!,
              ),
              const SizedBox(height: 24),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Duration (minutes)',
                  prefixIcon: Icon(Icons.timer, color: AppTheme.primary),
                ),
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Please enter duration';
                  if (int.tryParse(val) == null) return 'Must be a valid number';
                  return null;
                },
                onSaved: (val) => _duration = int.parse(val!),
              ),
              const SizedBox(height: 24),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Calories Burned',
                  prefixIcon: Icon(Icons.local_fire_department, color: AppTheme.primary),
                ),
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Please enter calories';
                  if (int.tryParse(val) == null) return 'Must be a valid number';
                  return null;
                },
                onSaved: (val) => _calories = int.parse(val!),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: _saveActivity,
                child: const Text('SAVE ACTIVITY'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
