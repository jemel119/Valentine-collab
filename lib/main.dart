import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4,
        child: TabsDemo(),
      ),
    );
  }
}

class TabsDemo extends StatefulWidget {
  const TabsDemo({super.key});

  @override
  State<TabsDemo> createState() => _TabsDemoState();
}

class _TabsDemoState extends State<TabsDemo>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _tabOne(BuildContext context) {
    return Container(
      color: Colors.blue.shade100,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Welcome to Tab 1',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Alert'),
                    content: const Text('This is an Alert Dialog'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      )
                    ],
                  ),
                );
              },
              child: const Text('Show Alert'),
            )
          ],
        ),
      ),
    );
  }

  Widget _tabTwo() {
    return Container(
      color: Colors.green.shade100,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const TextField(
            decoration: InputDecoration(
              labelText: 'Enter text',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Image.network(
            'https://images.wallpapersden.com/image/download/pc-marvel-s-spider-man-remastered_bWpqameUmZqaraWkpJRmbmdlrWZlbWU.jpg',
            width: 150,
            height: 150,
          ),
        ],
      ),
    );
  }

  Widget _tabThree(BuildContext context) {
    return Container(
      color: Colors.orange.shade100,
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Button pressed in Tab 3!'),
              ),
            );
          },
          child: const Text('Click me'),
        ),
      ),
    );
  }

  Widget _tabFour() {
    return Container(
      color: Colors.purple.shade100,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            elevation: 4,
            child: ListTile(
              title: const Text('Item 1'),
              subtitle: const Text('Details for item 1'),
            ),
          ),
          Card(
            elevation: 4,
            child: ListTile(
              title: const Text('Item 2'),
              subtitle: const Text('Details for item 2'),
            ),
          ),
          Card(
            elevation: 4,
            child: ListTile(
              title: const Text('Item 3'),
              subtitle: const Text('Details for item 3'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            for (final tab in tabs) Tab(text: tab),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _tabOne(context),
          _tabTwo(),
          _tabThree(context),
          _tabFour(),
        ],
      ),
      bottomNavigationBar: const BottomAppBar(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            'Bottom App Bar',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
