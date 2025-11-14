import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wellness_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WellnessProvider>(context);
    final isDark = provider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: isDark ? Colors.grey[900] : Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Toggle
          Card(
            child: ListTile(
              title: const Text('Dark Mode'),
              trailing: Switch(
                value: isDark,
                onChanged: (_) => provider.toggleTheme(),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Accessibility
          const Text('Accessibility', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8.0),
          Card(
            child: ListTile(
              title: const Text('Larger Text'),
              trailing: Switch(
                value: provider.largerText,
                onChanged: (_) => provider.toggleLargerText(),
              ),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('High Contrast'),
              trailing: Switch(
                value: provider.highContrast,
                onChanged: (_) => provider.toggleHighContrast(),
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // Reminders
          const Text('Reminders', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8.0),
          Card(
            child: ListTile(
              title: const Text('Daily Logging Reminders'),
              trailing: Switch(
                value: provider.remindersEnabled,
                onChanged: (_) => provider.toggleReminders(),
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // Data Management
          const Text('Data Management', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8.0),
          Card(
            child: ListTile(
              title: const Text('Reset All Data'),
              subtitle: const Text('This will delete all your wellness entries'),
              trailing: const Icon(Icons.delete_forever, color: Colors.red),
              onTap: () => _confirmReset(context, provider),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmReset(BuildContext context, WellnessProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset All Data'),
        content: const Text('Are you sure you want to delete all wellness entries? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.resetData();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All data has been reset')),
              );
            },
            child: const Text('Reset', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
