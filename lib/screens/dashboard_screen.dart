import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/wellness_provider.dart';
import '../models/wellness_entry.dart';
import 'log_form_screen.dart';
import 'settings_screen.dart';
import 'insights_screen.dart';
import 'history_screen.dart';
import 'analytics_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WellnessProvider>(context);
    final isDark = provider.isDarkMode;
    final todayEntry = provider.getTodayEntry();

    return Scaffold(
      appBar: AppBar(
        title: const Text('MindSense'),
        backgroundColor: isDark ? Colors.grey[900] : Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {},
            tooltip: 'Profile',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today's Risk Score Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text(
                      'Today\'s Risk Score',
                      style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20.0),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 120.0,
                          width: 120.0,
                          child: CircularProgressIndicator(
                            value: (todayEntry?.riskScore ?? 0) / 100,
                            strokeWidth: 12.0,
                            backgroundColor: Colors.grey[300],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              (todayEntry?.riskScore ?? 0) < 30
                                  ? Colors.green
                                  : (todayEntry?.riskScore ?? 0) < 60
                                      ? Colors.orange
                                      : Colors.red,
                            ),
                          ),
                        ),
                        Text(
                          '${todayEntry?.riskScore ?? 0}%',
                          style: const TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      todayEntry?.riskSummary ?? 'No data for today',
                      style: const TextStyle(fontSize: 16.0),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            // Mini Charts Row
            const Text(
              'Last 7 Days Trends',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10.0),
            Row(
              children: [
                Expanded(
                  child: _buildMiniChart('Mood', provider.entries.take(7).toList(), (e) => e.moodIndex.toDouble()),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: _buildMiniChart('Sleep', provider.entries.take(7).toList(), (e) => e.sleepHours),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: _buildMiniChart('Stress', provider.entries.take(7).toList(), (e) => e.stressIndex.toDouble()),
                ),
              ],
            ),
            const SizedBox(height: 30.0),
            // Navigation Buttons
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const LogFormScreen()),
                        ),
                        child: Container(
                          height: 80.0,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.edit, size: 32.0),
                              const SizedBox(height: 8.0),
                              Text('Log Today', textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const InsightsScreen()),
                        ),
                        child: Container(
                          height: 80.0,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.lightbulb, size: 32.0),
                              const SizedBox(height: 8.0),
                              Text('Insights', textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const HistoryScreen()),
                        ),
                        child: Container(
                          height: 80.0,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.calendar_today, size: 32.0),
                              const SizedBox(height: 8.0),
                              Text('History', textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AnalyticsScreen()),
                        ),
                        child: Container(
                          height: 80.0,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.analytics, size: 32.0),
                              const SizedBox(height: 8.0),
                              Text('Analytics', textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LogFormScreen()),
        ),
        backgroundColor: isDark ? Colors.tealAccent : Colors.teal,
        child: const Icon(Icons.add),
        tooltip: 'Log Today',
      ),
    );
  }

  Widget _buildMiniChart(String title, List<WellnessEntry> entries, double Function(WellnessEntry) valueGetter) {
    final spots = entries.asMap().entries.map((e) => FlSpot(e.key.toDouble(), valueGetter(e.value))).toList();

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8.0),
            SizedBox(
              height: 100.0,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: Colors.teal,
                      barWidth: 2.0,
                      dotData: FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
