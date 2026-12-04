import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DataWatchApp());
}

class DataWatchApp extends StatelessWidget {
  const DataWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DataWatch',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1220),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16C7B5),
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1220),
        title: const Row(
          children: [
            Icon(Icons.wifi_tethering, color: Color(0xFF16C7B5)),
            SizedBox(width: 10),
            Text(
              'DataWatch',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'Your Network. Your Data. Your Control.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 25),
            const Text(
              'Network Status',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF153B48),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.public, color: Color(0xFF16C7B5)),
                  SizedBox(height: 15),
                  Text(
                    'Awaiting permission',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Your SIM and network information will appear here.'),
                  SizedBox(height: 12),
                  Text(
                    'Monitoring not started',
                    style: TextStyle(color: Colors.orangeAccent),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              "Today's Data Usage",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    'Data consumed',
                    '-- GB',
                    Icons.data_usage,
                    'Awaiting data access',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MetricCard(
                    'Network type',
                    '--',
                    Icons.signal_cellular_alt,
                    'Not detected yet',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              'Live Network Speed',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF151F30),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  _SpeedRow(
                    icon: Icons.download,
                    label: 'Download speed',
                    value: '-- Mbps',
                  ),
                  Divider(height: 25),
                  _SpeedRow(
                    icon: Icons.upload,
                    label: 'Upload speed',
                    value: '-- Mbps',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              'Monitoring Features',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _featureTile(
              Icons.sim_card_outlined,
              'SIM & Network Detection',
              'Identify your carrier and network',
            ),
            _featureTile(
              Icons.apps,
              'App Data Usage',
              'Discover which apps consume your data',
            ),
            _featureTile(
              Icons.phone_in_talk_outlined,
              'Call Monitoring',
              'Monitor call duration and estimated costs',
            ),
            _featureTile(
              Icons.currency_exchange,
              'Tariff Manager',
              'Configure your local currency and rates',
            ),
            _featureTile(
              Icons.notifications_active_outlined,
              'Smart Alerts',
              'Receive data usage notifications',
            ),
            const SizedBox(height: 25),
            const Center(
              child: Text(
                'DATAWATCH • GLOBAL EDITION',
                style: TextStyle(
                  color: Colors.white38,
                  letterSpacing: 2,
                  fontSize: 11,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}


class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final String subtitle;

  const _MetricCard(
    this.title,
    this.value,
    this.icon,
    this.subtitle,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF151F30),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF16C7B5)),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white54,
            ),
          ),
        ],
      ),
    );
  }
}

class _SpeedRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SpeedRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF16C7B5)),
        const SizedBox(width: 12),
        Expanded(child: Text(label)),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

Widget _featureTile(
  IconData icon,
  String title,
  String subtitle,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    child: Material(
      color: const Color(0xFF151F30),
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF16C7B5),
        ),
        title: Text(title),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 12,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: Colors.white54,
        ),
      ),
    ),
  );
}