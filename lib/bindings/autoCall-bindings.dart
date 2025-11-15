import 'package:get/get.dart';
import 'package:nexuscrm/controller/autoCall-controller.dart';
import 'package:nexuscrm/services/autoCall-services.dart';

class AutoCallBinding extends Bindings
{
  @override
  void dependencies() {
    // Service
    Get.lazyPut<AutoCallService>(()=>AutoCallService());
    //Controller
    Get.lazyPut<AutoCallController>(()=>AutoCallController());


  }
  
}