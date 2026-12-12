import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();

  @override
  void dispose() {
    _namecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF131313),
        appBar: header(),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 80),
                Padding(
                  padding: EdgeInsets.only(left: 35),
                  child: Text(
                    "Welcome To Tasky 👋🏻",
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    "Your productivity journey starts here.",
                    style: TextStyle(color: Colors.grey, fontSize: 20),
                  ),
                ),
                SizedBox(height: 20),

                Image.asset('assets/images/welcome.jpeg'),
                SizedBox(height: 50),
                Form(
                  key: formkey,
                  child: TextFormField(
                    decoration: decorated(),
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    controller: _namecontroller,
                    keyboardType: TextInputType.name,
                    maxLength: 40,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please Enter Your name";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF15B864),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.only(bottom: 20, top: 20),
                    ),
                    onPressed: () {
                      if (formkey.currentState!.validate()) {
                        final name = _namecontroller.text;
                        setState(() {
                          Text("welcome $name");
                        });
                      }
                    },

                    child: Text(
                      "Let's Get Started",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

AppBar header() {
  return AppBar(
    leading: Padding(
      padding: const EdgeInsets.only(left: 110),
      child: const Icon(
        Icons.check_circle_sharp,
        color: Color(0xFF15B864),
        size: 55,
      ),
    ),
    backgroundColor: const Color(0xFF131313),
    title: Padding(
      padding: const EdgeInsets.only(left: 20),
      child: const Text(
        "Tasky",
        style: TextStyle(color: Colors.white, fontSize: 35),
      ),
    ),
    centerTitle: true,
  );
}

InputDecoration decorated() {
  return InputDecoration(
    hintText: "mohamed abdullah",
    hintStyle: TextStyle(color: Colors.grey),
    prefixIcon: Icon(Icons.person, color: Colors.grey),
    suffixIcon: Icon(Icons.check, color: Colors.grey),

    filled: true,
    fillColor: Color(0xFF303030),
    contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
  );
}
