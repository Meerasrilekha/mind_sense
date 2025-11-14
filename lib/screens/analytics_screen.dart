import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/wellness_provider.dart';
import '../models/wellness_entry.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WellnessProvider>(context);
    final isDark = provider.isDarkMode;
    final entries = provider.entries.where((e) => e.date.isAfter(DateTime.now().subtract(Duration(days: _days)))).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
        backgroundColor: isDark ? Colors.grey[900] : Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Period Toggle
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 7, label: Text('7 Days')),
                ButtonSegment(value: 30, label: Text('30 Days')),
                ButtonSegment(value: 90, label: Text('90 Days')),
              ],
              selected: {_days},
              onSelectionChanged: (value) => setState(() => _days = value.first),
            ),
            const SizedBox(height: 20),

            // Charts
            _buildChart('Mood Trend', entries, (e) => e.moodIndex.toDouble()),
            const SizedBox(height: 20.0),
            _buildChart('Stress Trend', entries, (e) => e.stressIndex.toDouble()),
            const SizedBox(height: 20.0),
            _buildChart('Sleep Hours', entries, (e) => e.sleepHours),

            const SizedBox(height: 20.0),

            // Stats Cards
            Row(
              children: [
                Expanded(child: _buildStatCard('Avg Mood', _calculateAverage(entries, (e) => e.moodIndex.toDouble()), '/10')),
                const SizedBox(width: 16.0),
                Expanded(child: _buildStatCard('Max Stress', _calculateMax(entries, (e) => e.stressIndex.toDouble()), '/10')),
              ],
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(child: _buildStatCard('Avg Sleep', _calculateAverage(entries, (e) => e.sleepHours), 'h')),
                const SizedBox(width: 16.0),
                Expanded(child: _buildStatCard('Nights <6h', _countNightsLessThan6(entries).toDouble(), '')),
              ],
            ),

            const SizedBox(height: 20.0),

            // Export Button
            ElevatedButton.icon(
              onPressed: () => _mockExport(context),
              icon: const Icon(Icons.share),
              label: const Text('Export/Share Data'),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.tealAccent : Colors.teal,
                foregroundColor: isDark ? Colors.black : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart(String title, List<WellnessEntry> entries, double Function(WellnessEntry) valueGetter) {
    final spots = entries.asMap().entries.map((e) => FlSpot(e.key.toDouble(), valueGetter(e.value))).toList();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16.0),
            SizedBox(
              height: 200.0,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: Colors.teal,
                      barWidth: 3.0,
                      dotData: FlDotData(show: true),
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

  Widget _buildStatCard(String title, double value, String unit) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 14.0, color: Colors.grey)),
            const SizedBox(height: 8.0),
            Text(
              '${value.toStringAsFixed(1)}$unit',
              style: const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  double _calculateAverage(List<WellnessEntry> entries, double Function(WellnessEntry) valueGetter) {
    if (entries.isEmpty) return 0;
    final sum = entries.map(valueGetter).reduce((a, b) => a + b);
    return sum / entries.length;
  }

  double _calculateMax(List<WellnessEntry> entries, double Function(WellnessEntry) valueGetter) {
    if (entries.isEmpty) return 0;
    return entries.map(valueGetter).reduce((a, b) => a > b ? a : b);
  }

  int _countNightsLessThan6(List<WellnessEntry> entries) {
    return entries.where((e) => e.sleepHours < 6).length;
  }

  void _mockExport(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data exported/shared (mock functionality)')),
    );
  }
}
