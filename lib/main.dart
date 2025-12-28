import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0";
  double? first;
  String? op;

  void onPress(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
        first = null;
        op = null;
      } else if ("+-×÷".contains(value)) {
        first = double.tryParse(display);
        op = value;
        display = "0";
      } else if (value == "=") {
        if (first != null && op != null) {
          final second = double.tryParse(display) ?? 0;
          double result = 0;

          switch (op) {
            case "+": result = first! + second; break;
            case "-": result = first! - second; break;
            case "×": result = first! * second; break;
            case "÷":
              if (second == 0) {
                display = "Error";
                return;
              }
              result = first! / second;
              break;
          }

          display = result.toString();
          first = null;
          op = null;
        }
      } else {
        display = display == "0" ? value : display + value;
      }
    });
  }

  Widget btn(String t, {Color? c, double h = 52}) {
    return SizedBox(
      height: h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: c ?? const Color(0xFF2B2B36),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () => onPress(t),
        child: Text(t, style: const TextStyle(fontSize: 18)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E13),
      body: Center(
        child: Container(
          width: 340, // 🔥 KEY: compact frame
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF16161E),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 20,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // DISPLAY
              Container(
                height: 80,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(12),
                child: Text(
                  display,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // BUTTON GRID
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  btn("7"), btn("8"), btn("9"), btn("÷", c: Colors.orange),
                  btn("4"), btn("5"), btn("6"), btn("×", c: Colors.orange),
                  btn("1"), btn("2"), btn("3"), btn("-", c: Colors.orange),
                  btn("C", c: Colors.red),
                  btn("0"),
                  btn("=", c: Colors.green),
                  btn("+", c: Colors.orange),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
