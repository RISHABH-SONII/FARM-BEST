/*

import 'package:bakulfresh/model/pastOrder/my_order_response.dart';
import 'package:bakulfresh/ui/pastOrders/my_orders_card.dart';
import 'package:bakulfresh/utils/shared_pref.dart';

import '../di/di_module.dart';
import '../model/categoriesAndProducts/categories_and_products_response.dart';
import '../model/home/home_response.dart';
import 'common.dart';
import 'package:kommunicate_flutter/kommunicate_flutter.dart';



class KommunicateHelper {

  startChat(SadReason sadReason, KommunicateData? kommunicateData) async {
    print("--kommunicateData: ${kommunicateData?.order_uuid}");
    print("--kommunicateData reason: ${sadReason.name}");

    dynamic chatContext = {
      'order_id': kommunicateData?.order_id??"",
      "product_name": kommunicateData?.product_name??"",
      "product_image": kommunicateData?.product_image??"",
      "order_item_id":kommunicateData?.order_item_id??"",
      "max_weight": kommunicateData?.max_weight??"",
      "max_weight_unit": kommunicateData?.max_weight_unit??"",
      "count": kommunicateData?.count??"",
      "price": kommunicateData?.price??"",
      "status": kommunicateData?.status??"",
      "category": kommunicateData?.category??"",
      "reason": kommunicateData?.reason??"",
      "order_uuid": kommunicateData?.order_uuid??"",
    };

    var user = await getUser();

    dynamic kmUser = {
      'userId': user?.id??"",
      'displayName': user?.name??"",
      'contactNumber': user?.mobileNumber??"",
    };


    KommunicateFlutterPlugin.updateUserDetail(kmUser)
        .then((response) {
      print("User details updated successfully : " + response.toString());
    }).catchError((error) {
      print("Error occurred while update user details : " + error.toString());
    });

    dynamic conversationObject = {
      'appId': "1a34787409be8eaf95f738d93df33f722",
      'isSingleConversation': false,
      'botIds': [getSadBotIds(sadReason)],
      'conversationAssignee': getSadBotIds(sadReason),
      'clientConversationId': getConversationId(sadReason, user, kommunicateData),
    };

    Common.showLoader();
    KommunicateFlutterPlugin.updateChatContext(chatContext).then((value) {
      KommunicateFlutterPlugin.buildConversation(conversationObject).then((result) {
        Common.hideLoader();
        print("Conversation builder success: " + result.toString());
      });
    }).catchError((error) {
      print("Conversation builder error occurred : " + error.toString());
    });

  }

  getConversationId(SadReason? sadReason, User? user, KommunicateData? kommunicateData){
    switch (sadReason) {
      case SadReason.GeneralQueries:
        //return user?.id??"".toString()+"bakul";
        return "random";
      case SadReason.NotDelivered:
        return kommunicateData?.order_uuid;
      default:
        return kommunicateData?.order_item_id;
    }
  }

  getSadBotIds(SadReason? sadReason) {
    switch (sadReason) {
      case SadReason.GeneralQueries:
        return "general-issues-bot-9yoho";
      default:
        return "one-bot-gnyg0";
    }
  }

  login(String useruuid, String name, String phone, String displayName, String contactNumber) {

    dynamic user = {
      'userId': useruuid??"",
      'appId': "1a34787409be8eaf95f738d93df33f722",
      'displayName': displayName,
    };
    KommunicateFlutterPlugin.isLoggedIn().then((value) {
      if (value) {
        print("User is already logged in");
      } else {
        print("User is not logged in");
        KommunicateFlutterPlugin.login(user).then((result) {
          print("Login successful : " + result.toString());
        }).catchError((error) {
          print("Login failed : " + error.toString());
        });
      }
    });
  }

  Future<User?> getUser() async {
    User? user = await getIt<SharedPref>().getUser();
    return user;
  }

  logout() {
    KommunicateFlutterPlugin.logout();
  }

}

class KommunicateData {
  final String? order_id;
  final String? product_name;
  final String? product_image;
  final String? order_item_id;
  final String? max_weight;
  final String? max_weight_unit;
  final String? count;
  final String? price;
  final String? status;
  final String? category;
  final String? reason;
  final String? order_uuid;

  KommunicateData(
      {required this.order_id, required this.product_name, required this.product_image, required this.order_item_id, required this.max_weight, required this.max_weight_unit, required this.count, required this.price, required this.status, required this.category, required this.reason, required this.order_uuid});

  static KommunicateData create(OrderData? orderData, Products? products, SadReason? sadReason){
    return KommunicateData(
      order_id: orderData?.id,
      product_name: products?.name,
      product_image: products?.image,
      order_item_id: products?.orderItemId,
      max_weight: products?.maxWeight.toString(),
      max_weight_unit: products?.maxWeightUnit.toString(),
      count: products?.count.toString(),
      price: products?.price.toString(),
      status: products?.status.toString(),
      category: products?.category.toString(),
      reason: sadReason?.name,
      order_uuid: orderData?.orderId,
    );
  }
}
*/
