import 'package:flutter/material.dart';
import 'package:marketing_agent_flutter/core/services/secure_storage_service.dart';

class DashboardPage extends StatefulWidget {
  static MaterialPageRoute route() =>
      MaterialPageRoute(builder: (context) => const DashboardPage());
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ssService = SecureStorageService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Welcome to the Dashboard!'),
            FutureBuilder<String?>(
              future: ssService.getToken(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (snapshot.hasData) {
                  return Text('Your token is: ${snapshot.data}');
                } else {
                  return const Text('No token found.');
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Add your action here
          print("FAB Pressed!");
        },
        // The text that appears on the button
        label: const Text(
          'Onboard Vendor',
          style: TextStyle(color: Colors.white70),
        ),
        // The icon that appears on the button
        // icon: const Icon(Icons.add, color: Colors.white70),
        backgroundColor: Colors.black,
      ),
    );
  }
}
