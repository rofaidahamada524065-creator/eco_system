import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quize2/Provider/auth_provider.dart';
import 'package:quize2/Screens/home_page.dart';
import 'package:quize2/Widget/auth_custom.dart';

class Login extends StatelessWidget {
  new({super.key});

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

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
                  "Login",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 8, 6, 129),
                    fontSize: 100,
                  ),
                ),
                SizedBox(height: 10),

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

                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool succes = await object.Login(
                        email: email.text,
                        password: password.text,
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
                        print("Success: $succes");
                        print("Message: ${object.authModel?.message}");
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
