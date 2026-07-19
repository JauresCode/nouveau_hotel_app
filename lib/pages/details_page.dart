import 'package:flutter/material.dart';
import 'package:flutter_hotel_app/service/widget_support.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height / 2.5,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),

                      child: Image.asset(
                        'assets/images/hotel1.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(5),
                      margin: EdgeInsets.only(top: 50.5, left: 20),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.0),
                    Text(
                      "Hotel beach",
                      style: appWidget.heidlinetextstyle(27.0),
                    ),
                    Text("25000 fcfa", style: appWidget.normaletextstyle(27.0)),
                    Divider(color: Colors.grey, thickness: 2.0),
                    SizedBox(height: 10.0),
                    Text(
                      "Ce que ce endroit offre",
                      style: appWidget.heidlinetextstyle(22.0),
                    ),

                    SizedBox(height: 10.0),
                    Row(
                      children: [
                        Icon(
                          Icons.wifi,
                          color: const Color.fromARGB(255, 11, 127, 222),
                          size: 30.0,
                        ),
                        SizedBox(width: 10.0),
                        Text("WiFi", style: appWidget.normaletextstyle(23.0)),
                      ],
                    ),

                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Icon(
                          Icons.tv,
                          color: const Color.fromARGB(255, 11, 127, 222),
                          size: 30.0,
                        ),
                        SizedBox(width: 10.0),
                        Text("HDTV", style: appWidget.normaletextstyle(23.0)),
                        SizedBox(width: 50.0),
                      ],
                    ),

                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Icon(
                          Icons.kitchen,
                          color: const Color.fromARGB(255, 11, 127, 222),
                          size: 30.0,
                        ),
                        SizedBox(width: 10.0),
                        Text(
                          "Cuisine",
                          style: appWidget.normaletextstyle(23.0),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Icon(
                          Icons.bathroom,
                          color: const Color.fromARGB(255, 11, 127, 222),
                          size: 30.0,
                        ),
                        SizedBox(width: 10.0),
                        Text(
                          "Salle de bain",
                          style: appWidget.normaletextstyle(23.0),
                        ),
                        SizedBox(width: 20.0),
                      ],
                    ),
                    Divider(color: Colors.grey, thickness: 2.0),
                    SizedBox(height: 5.0),
                    Text(
                      "à propos de cet endroit",
                      style: appWidget.heidlinetextstyle(22.0),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                      "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "
                      "Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. "
                      "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "
                      "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                      style: appWidget.normaletextstyle(18.0),
                    ),
                    SizedBox(height: 20.0),
                    Material(
                      elevation: 5.0,
                      borderRadius: BorderRadius.circular(20.0),
                      child: Container(
                        padding: EdgeInsets.all(20.0),

                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.0),
                            Text(
                              "2700FCFA pour 4 /nuit",
                              style: appWidget.heidlinetextstyle(22.0),
                            ),
                            SizedBox(height: 5.0),
                            Text(
                              "Date d'enregistrement",
                              style: appWidget.normaletextstyle(20.0),
                            ),
                            Divider(),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  child: Icon(
                                    Icons.calendar_month,
                                    color: Colors.white,
                                    size: 30.0,
                                  ),
                                ),

                                Text(
                                  "  10,juin 2025",
                                  style: appWidget.normaletextstyle(20.0),
                                ),
                              ],
                            ),

                            SizedBox(height: 5.0),
                            Text(
                              "Date de départ",
                              style: appWidget.normaletextstyle(20.0),
                            ),
                            Divider(),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  child: Icon(
                                    Icons.calendar_month,
                                    color: Colors.white,
                                    size: 30.0,
                                  ),
                                ),

                                Text(
                                  "  14,juin 2025",
                                  style: appWidget.normaletextstyle(20.0),
                                ),
                              ],
                            ),
                            SizedBox(height: 5.0),
                            Text(
                              "nombre d'invités",
                              style: appWidget.normaletextstyle(20.0),
                            ),
                            Divider(),
                            SizedBox(height: 10.0),
                            Container(
                              padding: EdgeInsets.only(left: 20.0),
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: TextField(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: ("1"),
                                  hintStyle: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 20.0),
                            Container(
                              height: 50.0,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Center(
                                child: Text(
                                  "Réservez maintenant",
                                  style: appWidget.whiteTextStyle(20.0),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 50.0),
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
