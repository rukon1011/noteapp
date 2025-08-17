import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:notepad/Home/Hometow.dart';
import 'package:notepad/eddit/eddit.dart';

import '../controller/Homecontroller.dart';
import '../controller/notesController.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  

  @override
  Widget build(BuildContext context) {
    final noteController=Get.put(ControllerNote());
    final controllerHome = Get.put(HomeController());
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () => controllerHome.onChang(),
              icon: Icon(
                Icons.ac_unit,
                color: Colors.white,
              ))
        ],
        backgroundColor: Colors.black,
        title: Center(
          child: Text(
            "Notepad",
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Obx(() {
        if(noteController.notes.isEmpty){
          return Center(child: Text("no Data"));
        }
        if (controllerHome.isGid.value) {
          return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 9,
                mainAxisSpacing: 9,
              ),
              itemCount: noteController.notes.length,
              itemBuilder: (_, index) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  child: InkWell(

                    onTap: ()=>Get.to(()=>Eddit (
                  note: noteController.notes[index],
                  index: index,
                      )),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              noteController.notes[index].title??'Untitle',
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              noteController.notes[index].description??'',
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              noteController.notes[index].caratIime.toString(),
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              });
        } else {
          return ListView.separated(
              itemBuilder: (_, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Dismissible(
                    key: UniqueKey(),
                   onDismissed: (direction){
                      noteController.deleatData(index);
                   },
                    child: InkWell(
                      onTap: ()=>Get.to(()=>Eddit (
                    note: noteController.notes[index],
                    index: index,)),
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(noteController.notes[index].title??'Untitle',

                                style: TextStyle(
                                  color: Colors.black38,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.timelapse_sharp),
                                  SizedBox(
                                    width: 15,
                                  ),
                                  Text(noteController.notes[index].caratIime.toString()),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (_, index) => SizedBox(
                    height: 5,
                  ),
              itemCount: noteController.notes.length);
        }
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {},
        child: IconButton(
            onPressed: () => Get.to(() => Hometow()),
            icon: Icon(
              Icons.add,
              color: Colors.white,
            )),
      ),
    );
  }
}
