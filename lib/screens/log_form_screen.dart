import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wellness_provider.dart';
import '../models/wellness_entry.dart';
import 'insights_screen.dart';

class LogFormScreen extends StatefulWidget {
  const LogFormScreen({super.key});

  @override
  State<LogFormScreen> createState() => _LogFormScreenState();
}

class _LogFormScreenState extends State<LogFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _hasUnsavedChanges = false;

  // Form fields
  int _alcoholUse = 0;
  double _sleepQuality = 5.0;
  double _sleepHours = 7.0;
  double _hydration = 2.0;
  int _steps = 5000;
  String _activityLevel = 'Moderate';
  int _moodIndex = 5;
  int _stressIndex = 5;
  final List<String> _copingBehaviors = [];
  final List<String> _symptoms = [];

  final List<String> _copingOptions = ['Smoking', 'Alcohol', 'Caffeine', 'Social Support'];
  final List<String> _symptomOptions = ['Fatigue', 'Headache', 'Dizziness', 'Insomnia', 'Appetite loss'];

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<WellnessProvider>(context, listen: false);
    final todayEntry = provider.getTodayEntry();
    if (todayEntry != null) {
      _alcoholUse = todayEntry.alcoholUse;
      _sleepQuality = todayEntry.sleepQuality;
      _sleepHours = todayEntry.sleepHours;
      _hydration = todayEntry.hydration;
      _steps = todayEntry.physicalActivitySteps;
      _activityLevel = todayEntry.activityLevel;
      _moodIndex = todayEntry.moodIndex;
      _stressIndex = todayEntry.stressIndex;
      _copingBehaviors.addAll(todayEntry.copingBehaviors);
      _symptoms.addAll(todayEntry.symptoms);
    }
  }

  void _markAsChanged() {
    if (!_hasUnsavedChanges) {
      setState(() => _hasUnsavedChanges = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WellnessProvider>(context);
    final isDark = provider.isDarkMode;

    return PopScope(
      canPop: !_hasUnsavedChanges,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _hasUnsavedChanges) {
          showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Unsaved Changes'),
              content: const Text('You have unsaved changes. Do you want to discard them?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Discard'),
                ),
              ],
            ),
          ).then((shouldPop) {
            if (shouldPop == true) {
              Navigator.of(context).pop();
            }
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Daily Log'),
          backgroundColor: isDark ? Colors.grey[900] : Colors.teal,
          foregroundColor: Colors.white,
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Alcohol Use
                const Text('Alcohol Use Pattern', style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8.0),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 0, label: Text('None')),
                    ButtonSegment(value: 1, label: Text('Occasional')),
                    ButtonSegment(value: 2, label: Text('Frequent')),
                  ],
                  selected: {_alcoholUse},
                  onSelectionChanged: (value) {
                    setState(() => _alcoholUse = value.first);
                    _markAsChanged();
                  },
                ),
                const SizedBox(height: 20.0),

                // Sleep Quality
                Text('Sleep Quality: ${_sleepQuality.toStringAsFixed(1)}', style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                Slider(
                  value: _sleepQuality,
                  min: 0,
                  max: 10,
                  divisions: 10,
                  label: _sleepQuality.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() => _sleepQuality = value);
                    _markAsChanged();
                  },
                ),
                TextFormField(
                  controller: TextEditingController(text: _sleepHours.toString()),
                  decoration: const InputDecoration(labelText: 'Sleep Hours'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    final hours = double.tryParse(value) ?? 7.0;
                    setState(() => _sleepHours = hours);
                    _markAsChanged();
                  },
                ),
                const SizedBox(height: 20.0),

                // Hydration
                Text('Hydration Level: ${_hydration.toStringAsFixed(1)} L', style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                Slider(
                  value: _hydration,
                  min: 0,
                  max: 10,
                  divisions: 10,
                  label: _hydration.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() => _hydration = value);
                    _markAsChanged();
                  },
                ),
                const SizedBox(height: 20.0),

                // Physical Activity
                TextFormField(
                  controller: TextEditingController(text: _steps.toString()),
                  decoration: const InputDecoration(labelText: 'Steps Today'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    final steps = int.tryParse(value) ?? 5000;
                    setState(() => _steps = steps);
                    _markAsChanged();
                  },
                ),
                const SizedBox(height: 8.0),
                DropdownButtonFormField<String>(
                  initialValue: _activityLevel,
                  decoration: const InputDecoration(labelText: 'Activity Level'),
                  items: ['Low', 'Moderate', 'High'].map((level) => DropdownMenuItem(
                    value: level,
                    child: Text(level),
                  )).toList(),
                  onChanged: (value) {
                    setState(() => _activityLevel = value!);
                    _markAsChanged();
                  },
                ),
                const SizedBox(height: 20.0),

                // Mood Index
                Text('Mood Index: $_moodIndex', style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                Row(
                  children: List.generate(10, (index) {
                    final mood = index + 1;
                    return Expanded(
                      child: IconButton(
                        icon: Icon(
                          mood <= 3 ? Icons.sentiment_dissatisfied :
                          mood <= 7 ? Icons.sentiment_neutral : Icons.sentiment_satisfied,
                          color: _moodIndex == mood ? Colors.teal : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() => _moodIndex = mood);
                          _markAsChanged();
                        },
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20.0),

                // Stress Index
                Text('Stress Index: $_stressIndex', style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                Slider(
                  value: _stressIndex.toDouble(),
                  min: 1,
                  max: 10,
                  divisions: 9,
                  label: _stressIndex.toString(),
                  activeColor: Color.lerp(Colors.green, Colors.red, (_stressIndex - 1) / 9)!,
                  onChanged: (value) {
                    setState(() => _stressIndex = value.toInt());
                    _markAsChanged();
                  },
                ),
                const SizedBox(height: 20.0),

                // Coping Behaviors
                const Text('Coping Behaviors', style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                Wrap(
                  spacing: 8.0,
                  children: _copingOptions.map((option) => FilterChip(
                    label: Text(option),
                    selected: _copingBehaviors.contains(option),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _copingBehaviors.add(option);
                        } else {
                          _copingBehaviors.remove(option);
                        }
                      });
                      _markAsChanged();
                    },
                  )).toList(),
                ),
                const SizedBox(height: 20.0),

                // Symptoms
                const Text('Psychosomatic Symptoms', style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold)),
                Wrap(
                  spacing: 8.0,
                  children: _symptomOptions.map((option) => FilterChip(
                    label: Text(option),
                    selected: _symptoms.contains(option),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _symptoms.add(option);
                        } else {
                          _symptoms.remove(option);
                        }
                      });
                      _markAsChanged();
                    },
                  )).toList(),
                ),
                const SizedBox(height: 30.0),

                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveEntry,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? Colors.tealAccent : Colors.teal,
                          foregroundColor: isDark ? Colors.black : Colors.white,
                        ),
                        child: const Text('Save'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveEntry() {
    if (_formKey.currentState!.validate()) {
      final entry = WellnessEntry(
        date: DateTime.now(),
        alcoholUse: _alcoholUse,
        sleepQuality: _sleepQuality,
        sleepHours: _sleepHours,
        hydration: _hydration,
        physicalActivitySteps: _steps,
        activityLevel: _activityLevel,
        moodIndex: _moodIndex,
        stressIndex: _stressIndex,
        copingBehaviors: List.from(_copingBehaviors),
        symptoms: List.from(_symptoms),
      );

      final provider = Provider.of<WellnessProvider>(context, listen: false);
      provider.addOrUpdateEntry(entry);

      setState(() => _hasUnsavedChanges = false);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const InsightsScreen()),
      );
    }
  }
}
