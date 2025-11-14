import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wellness_provider.dart';
import '../models/wellness_entry.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WellnessProvider>(context);
    final isDark = provider.isDarkMode;
    final entries = provider.entries;

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        backgroundColor: isDark ? Colors.grey[900] : Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: entries.isEmpty
          ? const Center(child: Text('No entries yet. Start logging your wellness!'))
          : ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: ListTile(
                    title: Text(
                      '${entry.date.month}/${entry.date.day}/${entry.date.year}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Risk Score: ${entry.riskScore}% - ${entry.riskSummary}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _confirmDelete(context, provider, entry.date),
                    ),
                    onTap: () => _showEntryDetails(context, entry),
                  ),
                );
              },
            ),
    );
  }

  void _showEntryDetails(BuildContext context, WellnessEntry entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${entry.date.month}/${entry.date.day}/${entry.date.year}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Risk Score: ${entry.riskScore}%'),
              Text('Mood: ${entry.moodIndex}/10'),
              Text('Stress: ${entry.stressIndex}/10'),
              Text('Sleep: ${entry.sleepHours}h (Quality: ${entry.sleepQuality}/10)'),
              Text('Hydration: ${entry.hydration}L'),
              Text('Steps: ${entry.physicalActivitySteps} (${entry.activityLevel})'),
              Text('Alcohol: ${entry.alcoholUse == 0 ? 'None' : entry.alcoholUse == 1 ? 'Occasional' : 'Frequent'}'),
              if (entry.copingBehaviors.isNotEmpty)
                Text('Coping: ${entry.copingBehaviors.join(', ')}'),
              if (entry.symptoms.isNotEmpty)
                Text('Symptoms: ${entry.symptoms.join(', ')}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WellnessProvider provider, DateTime date) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Entry'),
        content: const Text('Are you sure you want to delete this entry?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.deleteEntry(date);
              Navigator.of(context).pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
