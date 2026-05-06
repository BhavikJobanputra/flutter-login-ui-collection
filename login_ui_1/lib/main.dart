import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Login Page'),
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
  var passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Center(child: Text(widget.title)),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Container(
                      width: double.infinity,
                      height: 350,
                      color: Colors.pink,
                      margin: EdgeInsets.zero,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.circle_notifications, size: 120,),
                          Text('Hello Bhavik', style: GoogleFonts.poppins(color: Colors.white,
                              fontSize: 30, fontWeight: FontWeight.w300),),
                        ],
                      )
                    ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Container(
                  width: double.infinity,
                  height: 450,
                  color: Colors.lightBlue,
                ),
              ),
            ],
          ),
            Align(
              alignment: Alignment(0, 0.75),
              child: Container(
                width: 300,
                height: 520,
                color: Colors.white,
                child: Column(
                  children: [
                    Text('Sign In', style: GoogleFonts.poppins(color: Colors.black, fontSize: 25),),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: uNameController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(21),
                          ),
                          label: Text('User Name', style: GoogleFonts.poppins(fontSize: 21, color: Colors.black),),
                          prefixIcon: Icon(Icons.account_circle, size: 40,),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: passwordController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(21),
                          ),
                          label: Text('Password', style: GoogleFonts.poppins(fontSize: 21, color: Colors.black),),
                          hintText: "Enter Your Password",
                          prefixIcon: Icon(Icons.security_rounded, size: 40,),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(onPressed: (){}, child: Text("Forget Password")),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        onPressed: (){

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                        ),
                        child: Text("Sign In", style: GoogleFonts.poppins(color: Colors.white, fontSize: 21,),),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                              Text("Still not Connected?", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 18),),
                              TextButton(onPressed: (){}, style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                              ),
                                  child: Text("Sign Up", style: GoogleFonts.poppins(color: Colors.blue, fontSize: 19),
                              )),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                        padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.facebook_rounded, color: Colors.blue, size: 50,),
                          SizedBox(
                            width: 20,
                          ),
                          FaIcon(FontAwesomeIcons.twitter, color: Colors.blue, size: 50,),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ]
        ),
      ),
    );
  }
}
