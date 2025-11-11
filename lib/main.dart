import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'models/trend_report.dart';
import 'services/github_service.dart';
import 'services/parser_service.dart';
import 'pages/home_page.dart';
import 'pages/trends_page.dart';
import 'pages/ideas_page.dart';
import 'pages/script_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const TrendApp());
}

class TrendApp extends StatefulWidget {
  const TrendApp({super.key});

  @override
  State<TrendApp> createState() => _TrendAppState();
}

class _TrendAppState extends State<TrendApp> {
  final _github = GithubService();
  final _parser = ParserService();

  TrendReport _report = TrendReport.empty();
  String _region = 'IN';
  DateTime _date = DateTime.now();

  int _index = 0;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      await _github.loadConfig();
      _region = _github.defaultRegion;
      await _loadReport();
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _loadReport() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final dateStr = DateFormat('yyyy-MM-dd').format(_date);
    try {
      final md = await _github.fetchTrendingMarkdown(date: dateStr);
      final parsed = _parser.parse(dateStr, _region, md);
      setState(() {
        _report = parsed;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Could not load report for $dateStr: $e';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube Trend AI Dashboard',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF4F46E5),
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: const Color(0xFF4F46E5),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('YouTube Trend AI Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _loadReport,
              tooltip: 'Reload',
            ),
          ],
        ),
        body: _buildBody(),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.trending_up_outlined), label: 'Trends'),
            NavigationDestination(icon: Icon(Icons.lightbulb_outline), label: 'Ideas'),
            NavigationDestination(icon: Icon(Icons.article_outlined), label: 'Script'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _loadReport, child: const Text('Retry'))
            ],
          ),
        ),
      );
    }
    switch (_index) {
      case 0:
        return HomePage(report: _report);
      case 1:
        return TrendsPage(report: _report);
      case 2:
        return IdeasPage(report: _report);
      case 3:
        return ScriptPage(report: _report);
      case 4:
        return SettingsPage(
          region: _region,
          onRegionChange: (r) => setState(() => _region = r),
          date: _date,
          onDateChange: (d) => setState(() { _date = d; _loadReport(); }),
        );
      default:
        return HomePage(report: _report);
    }
  }
}
