import 'dart:convert';

import 'package:get/get.dart';
import 'package:notepad/model/model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ControllerNote extends GetxController{
  final notes=<NoteModel>[].obs;
  toChange(String title,String description){
    notes.add(NoteModel(
      title: title.isEmpty?null:title,
      description: description,
      caratIime: DateTime.now().toString()
    ));
    Get.back();
    saveData();
    update();
  }
  updateData(int index,NoteModel note){
    notes[index]=note;
    Get.back();
    update();
    saveData();

  }
  deleatData(int index){
    notes.removeAt(index);
    Get.back();
    update();
  }
  saveData()async{
    final prefs=await SharedPreferences.getInstance();
    final toSting=notes.map((note)=>note.toJson()).toList();
    final jsonSting=jsonEncode(toSting);
    prefs.setString('notes',jsonSting);
    
  }
  loteData()async {
    final prefs = await SharedPreferences.getInstance();
    final jsonSting = prefs.getString('notes');
    if (jsonSting != null) {
      final jsonList = jsonDecode(jsonSting) as List;
      final objList = jsonList.map((json) => NoteModel.fromjson(json)).toList();
      notes.value = objList;
      update();
    }
  }
    @override
    void onInit() {
      super.onInit();
      // TODO: implement onInit
      loteData();
    }


}
