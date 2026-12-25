import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  //? This widget is the root of application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bible Verse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        //? This is the theme of application.
        colorScheme: .fromSeed(seedColor: Colors.brown.shade900),
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //? A simple list of verses to practice with
  final List<Map<String, String>> _verses = [
    {
      'text':
          'For I know the plans I have for you, declares the Lord, plans to prosper you and not to harm you, plans to give you hope and a future.',
      'reference': 'Jeremiah 29:11',
    },
    {
      'text': 'I can do all this through him who gives me strength.',
      'reference': 'Philippians 4:13',
    },
    {
      'text': 'The Lord is my shepherd, I lack nothing.',
      'reference': 'Psalm 23:1',
    },
  ];

  int _currentIndex = 0;

  void _nextVerse() {
    setState(() {
      //? Moves to the next verse, and loops back to 0 at the end
      _currentIndex = (_currentIndex + 1) % _verses.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentVerse = _verses[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Bible Verse'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //? Verse Card
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Text(
                      '"${currentVerse['text']}"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, height: 1.5),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '- ${currentVerse['reference']}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown.shade800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            //? Next Verse Button
            FilledButton.icon(
              onPressed: _nextVerse,
              icon: const Icon(Icons.refresh),
              label: const Text('Next Verse'),
            ),
          ],
        ),
      ),
    );
  }
}
