import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyHomePage(), debugShowCheckedModeBanner: false);
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> titres = [
    'Morning Adhkar',
    'Evening Adhkar',
    'Waking-up Adhkar',
    'Sleeping Adhkar',
    'After-Adhan Adhkar',
    'After-Prayer Adhkar',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Text(
            "My remembrances",
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 3, 97, 88),
        toolbarHeight: 100,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 9, 35, 63),
              const Color.fromARGB(255, 11, 64, 105),
            ],
          ),
        ),
        child: Container(
          margin: EdgeInsets.only(left: 80, right: 80),
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                margin: EdgeInsets.only(top: 30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 3, 97, 88),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "12:33",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 202, 236, 7),
                              fontSize: 40,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(left: 5, top: 18),
                            child: Text(
                              "AM",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Container(
                          child: Text(
                            "Monday",
                            style: TextStyle(
                              color: Colors.lightGreen,
                              fontSize: 25,
                            ),
                          ),
                        ),
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "13 Rajab 1441 AH",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                "|",
                                style: TextStyle(
                                  color: const Color.fromARGB(
                                    255,
                                    114,
                                    163,
                                    57,
                                  ),
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                "13 January 2025",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "The Holy Qur’an Radio",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.play_arrow,
                        color: const Color.fromARGB(255, 12, 83, 45),
                        size: 23,
                      ),
                      label: Text(''),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          128,
                          203,
                          42,
                        ),
                        shape: CircleBorder(),
                        alignment: Alignment.center,
                        iconAlignment: IconAlignment.values[1],
                        minimumSize: Size(44, 44),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10)
                        ),
                  margin: EdgeInsets.only(left: 200, right: 200),
                  padding: EdgeInsets.all(10),
                  alignment: Alignment.center,
                  child: GridView.builder(
                    itemCount: titres.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 35,
                      mainAxisSpacing: 20,
                      childAspectRatio: 2.1,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        
                        
                       decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                           gradient: LinearGradient(
                             colors: [
                               const Color.fromARGB(255, 1, 122, 104),
                               const Color.fromARGB(255, 12, 7, 59),
                             ],
                           ),
                        ),
                        alignment: Alignment.center,
                        child: Center(
                          child: Text(
                            titres[index],
                            style: TextStyle(
                              color: const Color.fromARGB(255, 244, 244, 240),
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    },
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
