import 'package:get/get.dart';

class NoteModel extends GetxController{
   String? title;
   String? description;
   String?caratIime;
   NoteModel({this.title,this.caratIime,this.description});
   factory NoteModel.fromjson(Map<String,dynamic>json){
     return NoteModel(
        title: json['title'],
        description: json['description'],
        caratIime: json['caratIime']
     );
   }
   Map<String,dynamic>toJson(){
      return{
        'title':title,
         'description':description,
         'caratIime':caratIime,
      };
   }
}
