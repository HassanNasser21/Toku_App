import "package:flutter/material.dart";
import 'package:toku_app/screens/Colors.dart';
import 'package:toku_app/screens/family_members.dart';
import 'dart:ui';

import 'package:toku_app/screens/numbers.dart';
import 'package:toku_app/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 247, 242),
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.home,
              color: Colors.white,
            ),
            Center(
              child: Text(
                '  Toku',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: const Color.fromARGB(255, 9, 11, 55),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(
            flex: 2,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              containers(
                ontap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext) {
                    return const Numbers();
                  }));
                },
                imegelink: 'assets/images/numbers.png',
                text: 'Numbers',
                color: Colors.blue,
              ),
              containers(
                ontap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext) {
                    return const Colors_page();
                  }));
                },
                imegelink: 'assets/images/colors.png',
                text: 'Colors',
                color: Colors.blue,
              )
            ],
          ),
          const Spacer(
            flex: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              containers(
                ontap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext) {
                    return const FamilyMembers();
                  }));
                },
                imegelink: 'assets/images/family.png',
                text: 'FamilyMembers',
                color: Colors.blue,
              ),
              containers(
                ontap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext) {
                    return const PhrasesPage();
                  }));
                },
                imegelink: 'assets/images/phrases.png',
                text: 'Phrases',
                color: Colors.blue,
              )
            ],
          ),
          const Spacer(
            flex: 2,
          )
        ],
      ),
    );
  }
}

class containers extends StatelessWidget {
  containers({super.key, this.text, this.color, this.imegelink, this.ontap});
  String? text;
  Color? color;
  String? imegelink;
  Function()? ontap;
  //final Icon myIcon = Icon(Icons.numbers, color: Colors.white);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        margin: const EdgeInsets.all(11),
        width: 150,
        height: 170,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 97, 97, 97).withOpacity(0.5),
              spreadRadius: 5,
              blurRadius: 7,
              offset: const Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imegelink!,
              height: 80,
              width: 80,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              text!,
              style: const TextStyle(
                fontSize: 20,
                fontStyle: FontStyle.italic,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
