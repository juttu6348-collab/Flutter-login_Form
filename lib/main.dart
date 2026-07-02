import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ROOT STATELESS WIDGET
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Form',
      home: LoginScreen(),
    );
  }
}

// STATEFUL WIDGET
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // FORM KEY
  final _formKey = GlobalKey<FormState>();

  // CONTROLLERS
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // FEEDBACK MESSAGE
  String feedbackMessage = "Please enter your email and password";

  // EMAIL REGEX METHOD
  bool isValidEmailRegex(String email) {

    String pattern =
        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';

    RegExp regex = RegExp(pattern);

    return regex.hasMatch(email);
  }

  // PASSWORD REGEX METHOD
  bool isPasswordRegexOk(String password) {

    String pattern =
        r'^(?=.*[A-Za-z])(?=.*\d).+$';

    RegExp regex = RegExp(pattern);

    return regex.hasMatch(password);
  }

  // SUBMIT FUNCTION
  void submit() {

    if (_formKey.currentState!.validate()) {

      setState(() {
        feedbackMessage = "Login Successful ✅";
      });

    } else {

      setState(() {
        feedbackMessage = "Invalid Email or Password ❌";
      });
    }
  }

  // DISPOSE CONTROLLERS
  @override
  void dispose() {

    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Login Form"),
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: const EdgeInsets.all(20.0),

          child: Form(

            key: _formKey,

            autovalidateMode:
            AutovalidateMode.onUserInteraction,

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                SizedBox(height: 20),

                // FEEDBACK MESSAGE
                Text(
                  feedbackMessage,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),

                SizedBox(height: 30),

                // EMAIL FIELD
                Text(
                  "Email",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                TextFormField(

                  controller: emailController,

                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Enter Email",
                    prefixIcon: Icon(Icons.email),
                  ),

                  validator: (value) {

                    if (value == null ||
                        value.isEmpty) {

                      return
                        "Email field cannot be empty";
                    }

                    else if (
                    !isValidEmailRegex(value)) {

                      return
                        "Enter a valid email";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 25),

                // PASSWORD FIELD
                Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                TextFormField(

                  controller: passwordController,

                  obscureText: true,

                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Enter Password",
                    prefixIcon: Icon(Icons.lock),
                  ),

                  validator: (value) {

                    if (value == null ||
                        value.isEmpty) {

                      return
                        "Password field cannot be empty";
                    }

                    else if (value.length < 8) {

                      return
                        "Password must be at least 8 characters";
                    }

                    else if (value.length > 20) {

                      return
                        "Password cannot exceed 20 characters";
                    }

                    else if (
                    !isPasswordRegexOk(value)) {

                      return
                        "Password must contain letters and digits";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 40),

                // INKWELL BUTTON
                Material(

                  color: Colors.blue,
                  borderRadius:
                  BorderRadius.circular(10),

                  child: InkWell(

                    borderRadius:
                    BorderRadius.circular(10),

                    onTap: submit,

                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: 15,
                      ),

                      child: Center(
                        child: Text(
                          "Submit using InkWell",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // GESTURE DETECTOR BUTTON
                GestureDetector(

                  onTap: submit,

                  child: Container(

                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: 15,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius:
                      BorderRadius.circular(10),
                    ),

                    child: Center(
                      child: Text(
                        "Submit using GestureDetector",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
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