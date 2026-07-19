import 'package:flutter/material.dart';
import 'package:flutter_hotel_app/pages/singup.dart';
import 'package:flutter_hotel_app/service/widget_support.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 35, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/login.png",
                  width: double.infinity,
                  height: 350,
                  fit: BoxFit.cover,
                ),
              ),

              Center(
                child: Text(
                  "Connectez-vous",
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
                child: Text("Email", style: appWidget.normaletextstyle(22.0)),
              ),

              SizedBox(height: 15.0),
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

              SizedBox(height: 30.0),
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

              SizedBox(height: 10.0),
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "mot de passe oublié ?",
                      style: appWidget.normaletextstyle(18.0),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30.0),
              Center(
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 62, 130, 240),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  width: MediaQuery.of(context).size.width / 2,
                  child: Center(
                    child: Text(
                      "Se connecter",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Vous n'avez pas de compte ?",
                    style: appWidget.normaletextstyle(18.0),
                  ),

                  GestureDetector(
                    onTap: () {
                      // Navigate to the registration page
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Singup()),
                      );
                    },
                    child: Text(
                      " S'inscrire",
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

              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
