import 'package:flutter/material.dart';
import 'package:toku_app/components/item_num.dart';
import 'package:toku_app/models/class_number.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({super.key});

  final List<Item_componant> phrases = const [
    Item_componant(
        sound: 'assets/sounds/phrases/i_love_programming.wav',
        jname: 'Watashi wa puroguramingu gadaisukide',
        ename: 'I Love Programing'),
    Item_componant(
        sound: 'assets/sounds/phrases/programming_is_easy.wav',
        jname: 'Puroguramingu wa kantan',
        ename: 'Programing is Easy'),
    Item_componant(
        sound: 'assets/sounds/phrases/what_is_your_name.wav',
        jname: 'Anata no namae wa nandesuka',
        ename: 'What is your name'),
    Item_componant(
        sound: 'assets/sounds/phrases/where_are_you_going.wav',
        jname: 'Doko ni iku no',
        ename: 'Where are you going'),
    Item_componant(
        sound: 'assets/sounds/phrases/yes_im_coming.wav',
        jname: 'Hai, ikimasu',
        ename: 'Yes i am coming'),
    Item_componant(
        sound: 'assets/sounds/phrases/i_love_anime.wav',
        jname: 'Watashi wa anime ga daisukidesu',
        ename: 'I love anime'),
    Item_componant(
        sound: 'assets/sounds/phrases/how_are_you_feeling.wav',
        jname: 'Kibun wa dōdesu ka',
        ename: 'How are you feeling'),
    Item_componant(
      sound: 'assets/sounds/phrases/dont_forget_to_subscribe.wav',
      jname: 'Kōdoku o o wasurenaku',
      ename: 'Dont forget to subscribe',
    ),
    Item_componant(
        sound: 'assets/sounds/phrases/are_you_coming.wav',
        jname: 'Kimasu ka',
        ename: 'Are you coming'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF6DC),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Phrases',
          style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        ),
      ),

      // زييها زي اللوب بتشتغل الي مالا نهايه
      // , بتبني الويدجتس اللي ظاهره فقط , ولما تعمل اسكرول تبني الباقي
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) {
          return phrasesitem(object: phrases[index]);
        },
      ),
    );
  }
}
