import 'package:eco_system/Provider/auth_provider.dart';
import 'package:eco_system/Screens/login.dart';
import 'package:eco_system/Widget/auth_custom.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  new({super.key});
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController phone = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final object = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Form(
          key: formkey,
          child: Center(
            child: Column(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Text(
                  "SignUp",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 8, 6, 129),
                    fontSize: 100,
                  ),
                ),
                SizedBox(height: 10),
                AuthCustom(
                  Picon: Icons.account_circle,
                  text: "Name",
                  controller: name,
                ),
                SizedBox(height: 6),
                AuthCustom(
                  Picon: Icons.email,
                  text: "Email",
                  controller: email,
                ),
                SizedBox(height: 6),
                AuthCustom(
                  Picon: Icons.lock,
                  text: "Password",
                  controller: password,
                  Sicon: Icons.visibility,
                ),
                SizedBox(height: 6),
                AuthCustom(
                  Picon: Icons.phone,
                  text: "Phone",
                  controller: phone,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool succes = await object.SignUp(
                        email: email.text,
                        password: password.text,
                        name: name.text,
                        phone: phone.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(
                            child: Text("${object.authModel?.message ?? ""}"),
                          ),
                          backgroundColor: succes
                              ? Colors.greenAccent
                              : Colors.red,
                        ),
                      );
                      if (succes) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      }
                    }
                  },
                  child: Text("SignUp"),
                ),

                Center(
                  child: Row(
                    crossAxisAlignment: .center,
                    mainAxisAlignment: .center,
                    children: [
                      Text("Aleady Have Account ? "),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 8, 6, 129),
                          ),
                        ),
                      ),
                    ],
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
