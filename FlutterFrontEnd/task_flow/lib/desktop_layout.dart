import 'package:flutter/material.dart';

class DesktopLayout extends StatefulWidget {
  const DesktopLayout({super.key});

  @override
  State<DesktopLayout> createState() => _DesktopLayoutState();
}

class _DesktopLayoutState extends State<DesktopLayout> {
  bool rightSide = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: 320,
            child: Text("Sidebar here nigga"),
          ),
          Container(width: 1, color: Colors.amber),
          Expanded(
            child: Center(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    rightSide = !rightSide;
                  });
                },
                child: Text("TOGGLE!"),
              ),
            ),
          ),
          SizedBox(
            width: (rightSide ? 320 : 0),
            child: Text("'Nother Side"),
          ),
        ],
      ),
    );
  }
}
