import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Sea {
  final String title;
  final String description;
  final String imagePath;

  Sea({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Matheran',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(builder: (_) => HomePage());
        } else if (settings.name == '/detail') {
          return MaterialPageRoute(
            builder: (_) => DetailPage(),
            settings: settings,
          );
        }
        return null;
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Sea> seaList = [
    Sea(
      title: 'Sea 1',
      description: 'Ocean view for Sea 1',
      imagePath: 'assets/sea1.jpg',
    ),
    Sea(
      title: 'Sea 2',
      description: 'Ocean view for Sea 2',
      imagePath: 'assets/sea2.jpg',
    ),
    Sea(
      title: 'Sea 3',
      description: 'Ocean view for Sea 3',
      imagePath: 'assets/sea3.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Matheran')),
      body: ListView.builder(
        itemCount: seaList.length,
        itemBuilder: (context, index) {
          final sea = seaList[index];
          return ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage(sea.imagePath)),
            title: Text(sea.title),
            subtitle: Text(sea.description),
            onTap: () async {
              final result = await Navigator.pushNamed(
                context,
                '/detail',
                arguments: sea,
              );

              if (result != null && result is String) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(result)));
              }
            },
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Sea sea = ModalRoute.of(context)!.settings.arguments as Sea;

    return Scaffold(
      appBar: AppBar(title: Text(sea.title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(sea.imagePath, fit: BoxFit.cover, height: 300),
          SizedBox(height: 16),
          Center(child: Text(sea.description, style: TextStyle(fontSize: 20))),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.check),
        onPressed: () {
          Navigator.pop(context, '${sea.title} is marked as favorite.');
        },
      ),
    );
  }
}