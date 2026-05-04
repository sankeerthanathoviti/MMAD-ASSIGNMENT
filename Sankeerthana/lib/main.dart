import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Password Generator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PasswordGenerator(),
    );
  }
}

class PasswordGenerator extends StatefulWidget {
  const PasswordGenerator({super.key});

  @override
  State<PasswordGenerator> createState() => _PasswordGeneratorState();
}

class _PasswordGeneratorState extends State<PasswordGenerator> {
  String password = '';
  double length = 8;
  bool includeSymbols = true;

  final String letters =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
  final String numbers = '0123456789';
  final String symbols = '!@#\$%^&*()_+';

  void generatePassword() {
    String chars = letters + numbers;
    if (includeSymbols) {
      chars += symbols;
    }

    Random random = Random();
    String newPassword = '';

    for (int i = 0; i < length.toInt(); i++) {
      newPassword += chars[random.nextInt(chars.length)];
    }

    setState(() {
      password = newPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Password Generator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Generated Password:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                password.isEmpty ? 'Press Generate' : password,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
              ),
            ),

            const SizedBox(height: 20),

            Text('Length: ${length.toInt()}'),
            Slider(
              value: length,
              min: 6,
              max: 20,
              divisions: 14,
              label: length.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  length = value;
                });
              },
            ),

            SwitchListTile(
              title: const Text('Include Symbols'),
              value: includeSymbols,
              onChanged: (value) {
                setState(() {
                  includeSymbols = value;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: generatePassword,
              child: const Text('Generate Password'),
            ),

            const Spacer(),

            const Divider(),

            const Text(
              'Sankeerthana Thoviti\n160124737161',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}