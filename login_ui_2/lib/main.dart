import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: ''),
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
  var uNameController = TextEditingController();
  var passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
            ),
            Center(
              child: Container(
                width: 400,
                height: 500,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(21),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Text("LOGIN", style: GoogleFonts.poppins(color: Colors.blue, fontSize: 35, fontWeight: FontWeight.w700),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(21.0),
                      child: TextField(
                        controller: uNameController,
                        decoration: InputDecoration(
                          label: Text("Username", style: GoogleFonts.poppins(color: Colors.blue, fontSize: 25, fontWeight: FontWeight.w500),),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(21.0),
                      child: Column(
                        children: [
                          TextField(
                            controller: passController,
                            decoration: InputDecoration(
                              label: Text('Password', style: GoogleFonts.poppins(color: Colors.blue, fontSize: 25, fontWeight: FontWeight.w500),),
                              floatingLabelBehavior: FloatingLabelBehavior.always,
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FaIcon(FontAwesomeIcons.lock, size: 15,),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 70),
                              child: TextButton(onPressed: (){},
                                  child: Text("Forget your Password", style: GoogleFonts.poppins(
                                      color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w500),)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(onPressed: (){},
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,
                        padding: EdgeInsets.symmetric(horizontal: 70, vertical: 16),
                        ),
                      child: Text('LOGIN', style: GoogleFonts.poppins(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w500),),
                      ),
                    ),
                        Padding(
                          padding: const EdgeInsets.all(11.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                                  Text("Don't have an account?", style: GoogleFonts.poppins(
                                      color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w600),),
                              TextButton(onPressed: (){},
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                              child: Text("Sign Up", style: GoogleFonts.poppins(
                                      color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w600),),
                              ),
                            ],
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
