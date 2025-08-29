import 'package:flutter/material.dart';
import 'package:toku_app/components/item_num.dart';
import 'package:toku_app/models/class_number.dart';

class Colors_page extends StatelessWidget {
  const Colors_page({super.key});

  final List<Item_componant> colors = const [
   Item_componant(
        sound: 'assets/sounds/colors/white.wav',
        image: 'assets/images/colors/color_white.png',
        jname: ' Shiro',
        ename: 'White'),
   Item_componant(
        sound: 'assets/sounds/colors/black.wav',
        image: 'assets/images/colors/color_black.png',
        jname: 'Kuro',
        ename: 'Black'),
   Item_componant(
        sound: 'assets/sounds/colors/red.wav',
        image: 'assets/images/colors/color_red.png',
        jname: ' Aka',
        ename: 'Red'),
   Item_componant(
        sound: 'assets/sounds/colors/green.wav',
        image: 'assets/images/colors/color_green.png',
        jname: 'Midori',
        ename: 'Green'),
    Item_componant(
        sound: 'assets/sounds/colors/yellow.wav',
        image: 'assets/images/colors/yellow.png',
        jname: 'Kiiro',
        ename: 'Yellow'),
   Item_componant(
        sound: 'assets/sounds/colors/brown.wav',
        image: 'assets/images/colors/color_brown.png',
        jname: 'chairo',
        ename: 'Brown'),
   Item_componant(
        sound: 'assets/sounds/colors/dusty yellow.wav',
        image: 'assets/images/colors/color_dusty_yellow.png',
        jname: 'Hokori ppoi kiiro',
        ename: 'Dusty Yellow'),
   Item_componant(
        sound: 'assets/sounds/colors/gray.wav',
        image: 'assets/images/colors/color_gray.png',
        jname: 'Gurē',
        ename: 'Gray'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF6DC),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Colors',
          style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        ),
      ),

      // زييها زي اللوب بتشتغل الي مالا نهايه
      // , بتبني الويدجتس اللي ظاهره فقط , ولما تعمل اسكرول تبني الباقي
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return ItemNum(object: colors[index]);
        },
      ),
    );
  }
}
