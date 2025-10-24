import 'package:flutter/material.dart';

class DismissibleExample extends StatefulWidget {
  const DismissibleExample({super.key});

  @override
  State<DismissibleExample> createState() => _DismissibleExample();
}

class _DismissibleExample extends State<DismissibleExample> {
  final List<String> items = [
    'Apple',
    'Banana',
    'Cherry',
    'Date',
    'Elderberry'
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Dismissible(
            key: Key(item),
            background: Container(
              color: Colors.teal,
            ),
            onDismissed: (direction) {
              setState(() {
                items.removeAt(index);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Deleted successfully!',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green, // ✅ Change background color
                  shape: RoundedRectangleBorder(
                    // ✅ Make it rounded
                    borderRadius: BorderRadius.circular(12),
                  ),
                  behavior: SnackBarBehavior
                      .floating, // ✅ Make it “float” (not attached to bottom)
                  margin: const EdgeInsets.all(16), // ✅ Add space around it
                  duration: const Duration(seconds: 2), // ✅ How long it shows
                  action: SnackBarAction(
                    // ✅ Add an optional button
                    label: 'UNDO',
                    textColor: Colors.yellow,
                    onPressed: () {
                      // Optional undo logic
                    },
                  ),
                ),
              );
            },
            child: ListTile(
              title: Text(item),
            ),
          );
        });
  }
}
