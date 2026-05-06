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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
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
 var emailController = TextEditingController();
 var passController = TextEditingController();
 var nameController = TextEditingController();
 bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 60,),
              Text('New Register UI', style: GoogleFonts.poppins(
                color: Colors.red, fontSize: 25, fontWeight: FontWeight.w700,
              ),),
              SizedBox(height: 30,),
              TabBar(
                labelColor: Colors.red,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Colors.red,
                  tabs: [
                    Tab(text: 'LOGIN',),
                    Tab(text: 'CREATE ACCOUNT',),
                  ],
              ),
              SizedBox(height: 40,),
              Expanded(
                child: TabBarView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          TextField(
                            controller: emailController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.email),
                              label: Text('Email', style: GoogleFonts.poppins(
                                color: Colors.red, fontWeight: FontWeight.w500, fontSize: 15,
                              ),),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          SizedBox(height: 30,),
                          TextField(
                            controller: passController,
                            decoration: InputDecoration(
                              label: Text('Password', style: GoogleFonts.poppins(
                                  color: Colors.red, fontSize: 15, fontWeight: FontWeight.w500
                              ),),
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: Icon(Icons.remove_red_eye),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          SizedBox(height: 30,),
                          Container(
                            width: 350,
                            height: 50,
                            child: ElevatedButton.icon(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                label: Text('LOGIN', style: GoogleFonts.poppins(
                                  color: Colors.white, fontWeight: FontWeight.bold,
                                ),)),
                          ),
                          SizedBox(height: 150,),
                          Text('OR LOGIN WITH', style: GoogleFonts.poppins(
                            color: Colors.grey, fontWeight: FontWeight.w500,
                          ),),
                          SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FaIcon(FontAwesomeIcons.twitter, color: Colors.purpleAccent, size: 35,),
                                SizedBox(width: 25,),
                                FaIcon(FontAwesomeIcons.google, color: Colors.purpleAccent, size: 35,),
                                SizedBox(width: 25,),
                                FaIcon(FontAwesomeIcons.facebook, color: Colors.purpleAccent, size: 35,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FaIcon(FontAwesomeIcons.user),
                              ),
                              label: Text('Name', style: GoogleFonts.poppins(
                                color: Colors.red, fontWeight: FontWeight.w500, fontSize: 15,
                              ),),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          TextField(
                            controller: emailController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.email),
                              label: Text('Email', style: GoogleFonts.poppins(
                                color: Colors.red, fontWeight: FontWeight.w500, fontSize: 15,
                              ),),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          SizedBox(height: 30,),
                          TextField(
                            controller: passController,
                            decoration: InputDecoration(
                              label: Text('Password', style: GoogleFonts.poppins(
                                  color: Colors.red, fontSize: 15, fontWeight: FontWeight.w500
                              ),),
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: Icon(Icons.remove_red_eye),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              Checkbox(
                                value: isChecked,
                                onChanged: (value){
                                  setState(() {
                                    isChecked = value!;
                                  });
                                },
                                activeColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              Expanded(
                                child: Text('I have read and agree Privacy and Policy', style: GoogleFonts.poppins(
                                  color: Colors.grey, fontWeight: FontWeight.w500, fontSize: 12,
                                ),),
                              ),
                            ],
                          ),
                          SizedBox(height: 30,),
                          Container(
                            width: 350,
                            height: 50,
                            child: ElevatedButton.icon(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                label: Text('LOGIN', style: GoogleFonts.poppins(
                                  color: Colors.white, fontWeight: FontWeight.bold,
                                ),)),
                          ),
                          SizedBox(height: 50,),
                          Text('OR LOGIN WITH', style: GoogleFonts.poppins(
                            color: Colors.grey, fontWeight: FontWeight.w500,
                          ),),
                          SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FaIcon(FontAwesomeIcons.twitter, color: Colors.purpleAccent, size: 35,),
                                SizedBox(width: 25,),
                                FaIcon(FontAwesomeIcons.google, color: Colors.purpleAccent, size: 35,),
                                SizedBox(width: 25,),
                                FaIcon(FontAwesomeIcons.facebook, color: Colors.purpleAccent, size: 35,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
