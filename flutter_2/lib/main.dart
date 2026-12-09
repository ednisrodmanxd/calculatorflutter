import 'package:material_ui/material_ui.dart';
 
void main() {

  runApp(const MyApp());

}
 
class MyApp extends StatelessWidget {

  const MyApp({super.key});
 
  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      title: 'Lance Xedrick Benin Counter',

      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),

      ),

      home: const MyHomePage(title: 'Benin Counter'),

    );

  }

}
 
class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key, required this.title});
 
  final String title;
 
  @override

  State<MyHomePage> createState() => _MyHomePageState();

}
 
class _MyHomePageState extends State<MyHomePage> {

  int _counter = 0;
 
  void _incrementCounter() {

    setState(() {

      if (_counter >= 15) {

        _counter = 0; // reset after reaching 20

      } else {

        _counter++;

      }

    });

  }
 
  void _resetCounter() {

    setState(() {

      _counter = 0;

    });

  }
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),

      ),

      body: Center(

        child: SingleChildScrollView(

          child: Column(

            mainAxisAlignment: .center,

            children: [

              const Text('You have pushed the button this many times:'),

              Text(

                '$_counter',

                style: Theme.of(context).textTheme.headlineMedium,

              ),

              const SizedBox(height: 12),
 
              // FOR LOOP: shows 1 up to the current count (max 20)

              for (int i = 1; i <= _counter; i++)

                Text('Count: $i', style: const TextStyle(fontSize: 18)),
 
              const SizedBox(height: 12),

              ElevatedButton(

                onPressed: _resetCounter,

                child: const Text('Reset'),

              ),

            ],

          ),

        ),

      ),

      floatingActionButton: FloatingActionButton(

        onPressed: _incrementCounter,

        tooltip: 'Increment',

        child: const Icon(Icons.add),

      ),

    );

  }

}
 