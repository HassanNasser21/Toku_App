import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku_app/models/class_number.dart';

class ItemNum extends StatelessWidget {
  const ItemNum({super.key, required this.object});
  final Item_componant object;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 100,
          child: Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Row(
              children: [
                Image.asset(object.image!),
                Expanded(child: item_info(object: object)),
              ],
            ),
          ),
        ),
        const Divider(
          color: Color.fromARGB(255, 128, 126, 126),
          thickness: 1,
          indent: 40,
          endIndent: 40,
        ),
      ],
    );
  }
}

class item_info extends StatelessWidget {
  const item_info({super.key, required this.object});
  final Item_componant object;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              object.jname,
              style: const TextStyle(fontSize: 18, color: Colors.black),
            ),
            Text(
              object.ename,
              style: const TextStyle(fontSize: 18, color: Colors.black),
            )
          ],
        ),
        const Spacer(
          flex: 1,
        ),
        IconButton(
          onPressed: () {
            object.playsounds();
          },
          icon: const Icon(
            Icons.play_arrow,
            size: 30,
          ),
        )
      ],
    );
  }
}

class phrasesitem extends StatelessWidget {
  const phrasesitem({super.key, required this.object});
  final Item_componant object;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 100,
          child: Padding(
              padding: const EdgeInsets.only(right: 25),
              child: item_info(
                object: object,
              )),
        ),
        const Divider(
          color: Color.fromARGB(255, 128, 126, 126),
          thickness: 1,
          indent: 40,
          endIndent: 40,
        ),
      ],
    );
  }
}
