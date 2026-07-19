import 'package:flutter/material.dart';
import 'package:flutter_hotel_app/service/widget_support.dart';

class HomeDot extends StatefulWidget {
  const HomeDot({super.key});

  @override
  State<HomeDot> createState() => _HomeDotState();
}

class _HomeDotState extends State<HomeDot> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(243, 237, 232, 232),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // image au début de la page
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                    child: Image.asset(
                      'assets/images/home.jpg',
                      width: MediaQuery.of(context).size.width,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // couchette noire en bas de l'image
                  Container(
                    padding: EdgeInsets.only(top: 40.0, left: 20.0),
                    width: MediaQuery.of(context).size.width,
                    height: 250,
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    // texte ou icon au milieu de la couchette noire et le a gauche en haut
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white),
                            Text(
                              "Abidjan,cocody",
                              style: appWidget.whiteTextStyle(17.0),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.0),
                        Text(
                          "Bonjour, Jaures! comment aller-vous?",
                          style: appWidget.whiteTextStyle(20.0),
                        ),
                        SizedBox(height: 19.0),

                        Container(
                          padding: EdgeInsets.only(bottom: 5.0, top: 5.0),
                          margin: EdgeInsets.only(right: 20.0),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(77, 255, 255, 255),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.white,
                              ),
                              hintText: "Rechercher un hôtel...",
                              hintStyle: appWidget.whiteTextStyle(20.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "the most relevant ",
                  style: appWidget.heidlinetextstyle(22.0),
                ),
              ),

              SizedBox(height: 20.0),

              Container(
                margin: EdgeInsets.only(left: 20.0),
                // hauteur de la liste
                height: 330,
                // largeur de la liste
                child: SizedBox(
                  width: double.infinity, // Donne une largeur maximale
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 2.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20.0),
                                  child: Image.asset(
                                    "assets/images/hotel1.jpg",
                                    width:
                                        MediaQuery.of(context).size.width / 1.2,
                                    fit: BoxFit.cover,
                                    height: 220,
                                  ),
                                ),
                                SizedBox(height: 20.0),

                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        "hotel beach",
                                        style: appWidget.heidlinetextstyle(
                                          22.0,
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                            11,
                                      ),
                                      Text(
                                        " 25 000 FCFA",

                                        style: appWidget.heidlinetextstyle(
                                          20.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 5.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.blue,
                                        size: 35.0,
                                      ),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "djorobite, Abidjan",
                                        style: appWidget.normaletextstyle(17.0),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 20.0),

                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 2.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20.0),
                                  child: Image.asset(
                                    "assets/images/hotel2.jpg",
                                    width:
                                        MediaQuery.of(context).size.width / 1.2,
                                    fit: BoxFit.cover,
                                    height: 220,
                                  ),
                                ),
                                SizedBox(height: 20.0),

                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        "Hotel la plage",
                                        style: appWidget.heidlinetextstyle(
                                          22.0,
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                            11,
                                      ),
                                      Text(
                                        " 47 000 FCFA",

                                        style: appWidget.heidlinetextstyle(
                                          20.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 5.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.blue,
                                        size: 35.0,
                                      ),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "san pedro, laje",
                                        style: appWidget.normaletextstyle(17.0),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 20.0),

                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 2.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20.0),
                                  child: Image.asset(
                                    "assets/images/hotel3.jpg",
                                    width:
                                        MediaQuery.of(context).size.width / 1.2,
                                    fit: BoxFit.cover,
                                    height: 220,
                                  ),
                                ),
                                SizedBox(height: 20.0),

                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        "Hotel le grand",
                                        style: appWidget.heidlinetextstyle(
                                          22.0,
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                            11,
                                      ),
                                      Text(
                                        " 27 000 FCFA",

                                        style: appWidget.heidlinetextstyle(
                                          20.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 5.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.blue,
                                        size: 35.0,
                                      ),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "yamoussoukro, baie",
                                        style: appWidget.normaletextstyle(17.0),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "decouvrir de nouveaux endroit",
                  style: appWidget.heidlinetextstyle(22.0),
                ),
              ),
              SizedBox(height: 20.0),
              Container(
                margin: EdgeInsets.only(left: 20.0),
                child: SizedBox(
                  height: 280, // hauteur fixe pour la liste
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 11.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30.0),
                                  child: Image.asset(
                                    "assets/images/mumbai.jpg",
                                    height: 200,
                                    width: 180,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 10.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Text(
                                    "Mumbai",
                                    style: appWidget.normaletextstyle(20.0),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.hotel, color: Colors.blue),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "10 Hotels",
                                        style: appWidget.normaletextstyle(18.0),
                                      ),
                                    ],
                                  ),
                                ), // style de la liste
                              ],
                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 11.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30.0),
                                  child: Image.asset(
                                    "assets/images/newyork.jpg",
                                    height: 200,
                                    width: 180,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 10.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Text(
                                    "NewYork",
                                    style: appWidget.normaletextstyle(20.0),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.hotel, color: Colors.blue),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "8 Hotels",
                                        style: appWidget.normaletextstyle(18.0),
                                      ),
                                    ],
                                  ),
                                ), // style de la liste
                              ],
                            ),
                          ),
                        ),
                      ),

                      //
                      //Ajoute d'autres images ici si besoin
                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 11.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30.0),
                                  child: Image.asset(
                                    "assets/images/bali.jpg",
                                    height: 200,
                                    width: 180,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 10.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Text(
                                    "Bali",
                                    style: appWidget.normaletextstyle(20.0),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.hotel, color: Colors.blue),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "5 Hotels",
                                        style: appWidget.normaletextstyle(18.0),
                                      ),
                                    ],
                                  ),
                                ), // style de la liste
                              ],
                            ),
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(left: 20.0, bottom: 9.0),
                        child: Material(
                          elevation: 11.0,
                          borderRadius: BorderRadius.circular(30.0),
                          shadowColor: Colors.black,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30.0),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30.0),
                                  child: Image.asset(
                                    "assets/images/dubai.jpg",
                                    height: 200,
                                    width: 180,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 10.0),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Text(
                                    "Dubai",
                                    style: appWidget.normaletextstyle(20.0),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.hotel, color: Colors.blue),
                                      SizedBox(width: 5.0),
                                      Text(
                                        "20 Hotels",
                                        style: appWidget.normaletextstyle(18.0),
                                      ),
                                    ],
                                  ),
                                ), // style de la liste
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ...existing code...
              SizedBox(height: 70.0),
            ],
          ),
        ),
      ),
    );
  }
}
