import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:notepad/model/model.dart';

import '../controller/notesController.dart';

class Eddit extends StatelessWidget {
  final NoteModel note;
  final int index;
  const Eddit({super.key, required this.note, required this.index});

  @override
  Widget build(BuildContext context) {
    final noteController=Get.put(ControllerNote());
    final titleController=TextEditingController(
      text: note.title
    );
    final descriptionController=TextEditingController(
      text: note.description
    );
    return Scaffold(
      backgroundColor: Colors.black38,
      appBar: AppBar(
        title: Center(
            child: Text(
              "Notepad Update",
              style: TextStyle(
                  color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            )),
        backgroundColor: Colors.green,
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
        actions: [
          IconButton(onPressed: (){
            noteController.updateData(
              index,
                NoteModel(
                    title: titleController.text,
                  description: descriptionController.text
                )



            );
          }, icon: Icon(Icons.done),color: Colors.white,)
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  controller: titleController,
                  style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                  decoration: InputDecoration(

                      border: InputBorder.none,
                      hintText: 'Title',
                      hintStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  keyboardType: TextInputType.multiline,
                  maxLines: null,
                  controller: descriptionController,
                  style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold),
                  decoration: InputDecoration(

                      border: InputBorder.none,
                      hintText: 'Description',
                      hintStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
