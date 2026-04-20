import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Giriş Sayfası',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.lightBlueAccent),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String kullaniciIsmi = "";
  String kullaniciParola = "";
  String durum = "";
  bool giris = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("Giriş Sayfası"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: TextField(
                onChanged: (gelenMetin) {
                  setState(() {
                    kullaniciIsmi = gelenMetin;
                  });
                },
                decoration: InputDecoration(
                  labelText: 'Kullanıcı Adı',
                  hintText: 'Örn. slymn',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.only(left: 20, right: 20),
              child: TextField(
                onChanged: (gelenMetin) {
                  setState(() {
                    kullaniciParola = gelenMetin;
                  });
                },
                decoration: InputDecoration(
                  labelText: 'Parola',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.password),
                ),
              ),
            ),

            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                if (kullaniciIsmi == 'bgt' && kullaniciParola == '28') {
                  setState(() {
                    durum = "Giriş Başarılı";
                    giris = true;
                  });
                } else {
                  setState(() {
                    durum = "Girdiğiniz Bilgileri kontrol ediniz";
                    giris = false;
                  });
                }
              },
              icon: Icon(Icons.login),
              label: Text("Giriş Yap"),
            ),
            SizedBox(height: 20),
            Text(
              durum,
              style: TextStyle(
                fontSize: 30,
                color: giris == true ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
