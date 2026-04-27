import 'package:get/get.dart';
import 'package:getx_practice/models/homemodel.dart';

class Homecontroller extends GetxController {
  var home = <Homemodel>[].obs;

  void addStudent(String name, String roll) {
    if (name.isNotEmpty && roll.isNotEmpty) {
      home.add(Homemodel(name: name, rollNumber: roll));
    }
  }
}
