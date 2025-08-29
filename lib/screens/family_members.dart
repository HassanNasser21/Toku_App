import 'package:flutter/material.dart';
import 'package:toku_app/components/item_num.dart';
import 'package:toku_app/models/class_number.dart';

class FamilyMembers extends StatelessWidget {
  const FamilyMembers({super.key});

  final List<Item_componant> members = const [
    Item_componant(
        sound: 'assets/sounds/family_members/grand father.wav',
        image: 'assets/images/family_members/family_grandfather.png',
        jname: 'Ojiisan',
        ename: 'Grand Father'),
   Item_componant(
        sound: 'assets/sounds/family_members/grand mother.wav',
        image: 'assets/images/family_members/family_grandmother.png',
        jname: 'Sobo',
        ename: 'Grand Mother'),
   Item_componant(
        sound: 'assets/sounds/family_members/father.wav',
        image: 'assets/images/family_members/family_father.png',
        jname: 'Chichioya',
        ename: 'Father'),
    Item_componant(
        sound: 'assets/sounds/family_members/mother.wav',
        image: 'assets/images/family_members/family_mother.png',
        jname: 'Hahaoya',
        ename: 'Mother'),
  Item_componant(
        sound: 'assets/sounds/family_members/daughter.wav',
        image: 'assets/images/family_members/family_daughter.png',
        jname: 'Musume',
        ename: 'Daughter'),
   Item_componant(
        sound: 'assets/sounds/family_members/son.wav',
        image: 'assets/images/family_members/family_son.png',
        jname: 'Musuko',
        ename: 'Son'),
    Item_componant(
        sound: 'assets/sounds/family_members/older bother.wav',
        image: 'assets/images/family_members/family_older_brother.png',
        jname: 'Oniisan',
        ename: 'Older Brother'),
   Item_componant(
        sound: 'assets/sounds/family_members/older sister.wav',
        image: 'assets/images/family_members/family_older_sister.png',
        jname: 'Ani',
        ename: 'Older Sister'),
    Item_componant(
        sound: 'assets/sounds/family_members/younger brohter.wav',
        image: 'assets/images/family_members/family_younger_brother.png',
        jname: 'Otouto',
        ename: 'Younger Brother'),
    Item_componant(
        sound: 'assets/sounds/family_members/younger sister.wav',
        image: 'assets/images/family_members/family_younger_sister.png',
        jname: 'Imouto',
        ename: 'Younger Sister'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF6DC),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'FamilyMembers',
          style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        ),
      ),

      // زييها زي اللوب بتشتغل الي مالا نهايه
      // , بتبني الويدجتس اللي ظاهره فقط , ولما تعمل اسكرول تبني الباقي
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (context, index) {
          return ItemNum(object: members[index]);
        },
      ),
    );
  }
}
