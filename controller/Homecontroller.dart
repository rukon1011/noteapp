import 'package:get/get.dart';

class HomeController extends GetxController{

  RxBool isGid=RxBool(false);
  onChang(){
    isGid.value=!isGid.value;
  }
}