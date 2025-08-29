import 'package:flutter/material.dart';
import 'package:toku_app/components/item_num.dart';
import 'package:toku_app/models/class_number.dart';

class Numbers extends StatelessWidget {
  const Numbers({super.key});

  final List<Item_componant> numbers = const [
    Item_componant(
        sound: 'assets/sounds/numbers/number_one_sound.mp3',
        image: 'assets/images/numbers/number_one.png',
        jname: 'ichi',
        ename: 'one'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_two_sound.mp3',
        image: 'assets/images/numbers/number_two.png',
        jname: 'ni',
        ename: 'two'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_three_sound.mp3',
        image: 'assets/images/numbers/number_three.png',
        jname: 'san',
        ename: 'three'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_four_sound.mp3',
        image: 'assets/images/numbers/number_four.png',
        jname: 'shi',
        ename: 'four'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_five_sound.mp3',
        image: 'assets/images/numbers/number_five.png',
        jname: 'go',
        ename: 'five'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_six_sound.mp3',
        image: 'assets/images/numbers/number_six.png',
        jname: 'roku',
        ename: 'six'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_seven_sound.mp3',
        image: 'assets/images/numbers/number_seven.png',
        jname: 'shichi',
        ename: 'seven'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_eight_sound.mp3',
        image: 'assets/images/numbers/number_eight.png',
        jname: 'hachi',
        ename: 'eight'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_nine_sound.mp3',
        image: 'assets/images/numbers/number_nine.png',
        jname: 'kyuu',
        ename: 'nine'),
    Item_componant(
        sound: 'assets/sounds/numbers/number_ten_sound.mp3',
        image: 'assets/images/numbers/number_ten.png',
        jname: 'juu',
        ename: 'ten'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF6DC),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Numbers',
          style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        ),
      ),

      // زييها زي اللوب بتشتغل الي مالا نهايه
      // , بتبني الويدجتس اللي ظاهره فقط , ولما تعمل اسكرول تبني الباقي
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return ItemNum(object: numbers[index]);
        },
      ),
    );
  }
}
