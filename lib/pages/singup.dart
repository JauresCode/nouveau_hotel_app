import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hotel_app/pages/login.dart';
import 'package:flutter_hotel_app/service/widget_support.dart';

class Singup extends StatefulWidget {
  const Singup({super.key});

  @override
  State<Singup> createState() => _SingupState();
}

class _SingupState extends State<Singup> {
  String email = "", password = "", name = "";
  TextEditingController nameController = TextEditingController();
  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = new TextEditingController();

  registration() async {
    if (nameController.text != "" &&
        mailController.text != "") {
      try {

      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                'Le mot de passe est trop faible.',
                style: TextStyle(fontSize: 18.0),
              ),
            ),
          );
        } else if (e.code == 'adresse e-mail déjà utilisée') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                'Cette adresse e-mail est déjà utilisée.',
                style: TextStyle(fontSize: 18.0),
              ),
            ),
          );
        } else {
          print('Erreur inconnue: ${e.message}');
        }
      } catch (e) {
        print('Erreur lors de l\'inscription: $e');
      }
    } else {
      print("Please fill all fields");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 50, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  'assets/images/signup.png',
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10.0),
              Center(
                child: Text(
                  "S'inscrire",
                  style: appWidget.heidlinetextstyle(25.0),
                ),
              ),
              SizedBox(height: 10.0),
              Center(
                child: Text(
                  "Créez votre compte pour continuer.",
                  style: appWidget.normaletextstyle(17.0),
                ),
              ),

              SizedBox(height: 15.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text("Nom ", style: appWidget.normaletextstyle(22.0)),
              ),
              SizedBox(height: 10.0),
              Container(
                margin: EdgeInsets.only(left: 20.0, right: 20.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 234, 228, 228),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.person,
                      size: 33,
                      color: const Color.fromARGB(255, 2, 56, 143),
                    ),
                    hintText: "Entrez votre nom d'utilisateur",
                    hintStyle: appWidget.normaletextstyle(18.0),
                  ),
                ),
              ),

              SizedBox(height: 15.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text("Email", style: appWidget.normaletextstyle(22.0)),
              ),
              SizedBox(height: 10.0),
              Container(
                margin: EdgeInsets.only(left: 20.0, right: 20.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 234, 228, 228),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.mail,
                      size: 33,
                      color: const Color.fromARGB(255, 2, 56, 143),
                    ),
                    hintText: "Entrez votre Email",
                    hintStyle: appWidget.normaletextstyle(18.0),
                  ),
                ),
              ),

              SizedBox(height: 15.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "Mot de passe",
                  style: appWidget.normaletextstyle(22.0),
                ),
              ),
              SizedBox(height: 10.0),
              Container(
                margin: EdgeInsets.only(left: 20.0, right: 20.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 234, 228, 228),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.password,
                      size: 33,
                      color: const Color.fromARGB(255, 2, 56, 143),
                    ),
                    hintText: "Entrez votre mot de passe",
                    hintStyle: appWidget.normaletextstyle(18.0),
                  ),
                ),
              ),

              SizedBox(height: 30.0),

              Center(
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 89, 197, 93),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  width: MediaQuery.of(context).size.width / 2,
                  child: Center(
                    child: Text(
                      "S'inscrire",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 5.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Vous avez déjà un compte ?",
                    style: appWidget.normaletextstyle(18.0),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Navigate to the registration page
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: Text(
                      " Se connecter",
                      style: appWidget
                          .normaletextstyle(19.0)
                          .copyWith(
                            color: const Color.fromARGB(255, 2, 56, 143),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 50.0),
            ],
          ),
        ),
      ),
    );
  }
}
