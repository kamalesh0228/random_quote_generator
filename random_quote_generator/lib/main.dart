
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
      title: 'Random Quote Generator',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const QuoteHomePage(),
    );
  }
}

class QuoteHomePage extends StatefulWidget {
  const QuoteHomePage({super.key});

  @override
  State<QuoteHomePage> createState() => _QuoteHomePageState();
}

class _QuoteHomePageState extends State<QuoteHomePage> {
  final Random random = Random();

  final List<Map<String, String>> quotes = [
    {
      'quote': 'Believe you can and you are halfway there.',
      'author': 'Theodore Roosevelt',
    },
    {
      'quote': 'Dream big and dare to fail.',
      'author': 'Norman Vaughan',
    },
    {
      'quote': 'Do what you can, with what you have.',
      'author': 'Theodore Roosevelt',
    },
    {
      'quote': 'Every moment is a fresh beginning.',
      'author': 'T. S. Eliot',
    },
    {
      'quote': 'Stay positive and never give up.',
      'author': 'Anonymous',
    },
    {
      'quote': 'Great things take time.',
      'author': 'Anonymous',
    },
    {
      'quote': 'Success is the sum of small efforts.',
      'author': 'Robert Collier',
    },
    {
      'quote': 'Make each day your masterpiece.',
      'author': 'John Wooden',
    },
  ];

  late Map<String, String> currentQuote;

  @override
  void initState() {
    super.initState();
    currentQuote = quotes[random.nextInt(quotes.length)];
  }

  void newQuote() {
    setState(() {
      Map<String, String> nextQuote;
      do {
        nextQuote = quotes[random.nextInt(quotes.length)];
      } while (nextQuote == currentQuote);

      currentQuote = nextQuote;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0FF),
      appBar: AppBar(
        title: const Text(
          'Daily Inspiration',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF5F0FF),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.format_quote,
                size: 65,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.12),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      '"${currentQuote['quote']}"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Text(
                      '- ${currentQuote['author']}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 35),
              ElevatedButton.icon(
                onPressed: newQuote,
                icon: const Icon(Icons.refresh),
                label: const Text('New Quote'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 17,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
