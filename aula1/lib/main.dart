import 'package:aulaum/telaDois.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lime),
      ),
      initialRoute: '/',
      routes: <String, WidgetBuilder>{
        '/': (BuildContext context) => const MyHomePage(title: "teste"),
        '/telaDois': (BuildContext context) => const TelaDois(),
      },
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

  int cliques = 0;

  void _passarTela(){
    Navigator.pushNamed(context, '/telaDois');
  }
  
  void _incrementarValor(){
    setState(() {
      cliques++;
    });
  }

  void _zerarValor(){
    setState(() {
      cliques = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HELLO WORLD",
          style: TextStyle(
            color: Colors.white
          ),
        ),
        backgroundColor: Colors.red,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _incrementarValor,
            onLongPress: _zerarValor,
            child: Image.asset("images/wobb.png", width: 100, height: 100),
          ),
          Text("$cliques vezes",  style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25
          )),
          Text("Com sucesso", style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25
          )),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: _passarTela,
        backgroundColor: Colors.black,
        shape: CircleBorder(),
        child: Icon(Icons.check, color: Colors.white,),
      ),
    );
  }
}
