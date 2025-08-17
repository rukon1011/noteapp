import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/notesController.dart';

class Hometow extends StatelessWidget {
  const Hometow({super.key});

  @override
  Widget build(BuildContext context) {
    final noteController=Get.put(ControllerNote());
    final titleController=TextEditingController();
    final descriptionController=TextEditingController();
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
            noteController. toChange(
                titleController.text,
                descriptionController.text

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
