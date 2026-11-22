import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/providers/dark_mode_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              context.read<Themes>().toggleTheme();
            },
            icon: const Icon(Icons.change_circle),
          ),
        ],
      ),
      body: Column(
        children: [
          Center(
            child: Text(
              'Hello',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,

                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Center(
            child: Container(
              width: 200,
              height: 100,
              color: Theme.of(context).colorScheme.primary,
              child: Center(
                child: Text(
                  'Primary Color',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
