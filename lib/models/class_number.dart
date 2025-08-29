
import 'package:audioplayers/audioplayers.dart';

class Item_componant {
  final String? image;
  final String jname;
  final String ename;
   final String sound;
  const Item_componant(
      { required this.sound, this.image, required this.jname, required this.ename});

       playsounds(){
         AudioCache.instance = AudioCache(prefix: '');
            final player = AudioPlayer();
            player.play(AssetSource(sound));

      }
}
