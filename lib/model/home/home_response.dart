//
// import 'dart:ffi';
//
// import 'package:bakulfresh/ui/pastOrders/my_orders_card.dart';
// import 'package:json_annotation/json_annotation.dart';
//
// import '../packages/new_package_response.dart';
//
// @JsonSerializable()
// class HomeResponse {
//   HomeData? data;
//
//   HomeResponse({this.data});
//
//   HomeResponse.fromJson(Map<String, dynamic> json) {
//     data = json['data'] != null ? new HomeData.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class HomeData {
//   bool? allowedDailyOrder;
//   int? cartBadge;
//   DailyBanner? dailyBanner;
//   Deal? deal;
//   Membership? membership;
//   List<OnboardingBanner>? onboardingBanner;
//   List<ProductCategories>? productCategories;
//   List<StaticSteps>? staticSteps;
//   OrderFeedback? orderFeedback;
//   List<Testimony>? testimony;
//   User? user;
//   MembershipOffer? membershipOffer;
//   List<CheapestProduct>? cheapestProducts;
//   List<CheapestProduct>? cheapestHerbs;
//   bool? showRenewBanner;
//   String? renewBannerText;
//
//   HomeData(
//       {this.allowedDailyOrder,
//         this.cartBadge,
//         this.dailyBanner,
//         this.deal,
//         this.membership,
//         this.onboardingBanner,
//         this.productCategories,
//         this.staticSteps,
//         this.orderFeedback,
//         this.testimony,
//         this.user,
//         this.membershipOffer,
//         this.cheapestProducts,
//         this.cheapestHerbs,
//         this.showRenewBanner,
//         this.renewBannerText,
//       });
//
//   HomeData.fromJson(Map<String, dynamic> json) {
//     allowedDailyOrder = json['allowed_daily_order'];
//     cartBadge = json['cart_badge'];
//     dailyBanner = json['daily_banner'] != null
//         ? DailyBanner.fromJson(json['daily_banner'])
//         : null;
//     deal = json['deal'] != null ? Deal.fromJson(json['deal']) : null;
//     membership = json['membership'] != null
//         ? Membership.fromJson(json['membership'])
//         : null;
//     if (json['onboarding_banner'] != null) {
//       onboardingBanner = <OnboardingBanner>[];
//       json['onboarding_banner'].forEach((v) {
//         onboardingBanner!.add(OnboardingBanner.fromJson(v));
//       });
//     }
//     orderFeedback = json['order_feedback'] != null
//         ? OrderFeedback.fromJson(json['order_feedback'])
//         : null;
//     if (json['product_categories'] != null) {
//       productCategories = <ProductCategories>[];
//       json['product_categories'].forEach((v) {
//         productCategories!.add(ProductCategories.fromJson(v));
//       });
//     }
//     if (json['static_steps'] != null) {
//       staticSteps = <StaticSteps>[];
//       json['static_steps'].forEach((v) {
//         staticSteps!.add(StaticSteps.fromJson(v));
//       });
//     }
//     if (json['testimony'] != null) {
//       testimony = <Testimony>[];
//       json['testimony'].forEach((v) {
//         testimony!.add(Testimony.fromJson(v));
//       });
//     }
//     user = json['user'] != null ? User.fromJson(json['user']) : null;
//     membershipOffer = json['membership_offer'] != null
//         ? MembershipOffer.fromJson(json['membership_offer'])
//         : null;
//     if (json['cheapest_products'] != null) {
//       cheapestProducts = <CheapestProduct>[];
//       json['cheapest_products'].forEach((v) {
//         cheapestProducts!.add(CheapestProduct.fromJson(v));
//       });
//     }
//     if (json['cheapest_herbs'] != null) {
//       cheapestHerbs = <CheapestProduct>[];
//       json['cheapest_herbs'].forEach((v) {
//         cheapestHerbs!.add(CheapestProduct.fromJson(v));
//       });
//     }
//     showRenewBanner = json['show_renew_banner'];
//     renewBannerText = json['renew_banner_text'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['allowed_daily_order'] = this.allowedDailyOrder;
//     data['cart_badge'] = this.cartBadge;
//     if (this.dailyBanner != null) {
//       data['daily_banner'] = this.dailyBanner!.toJson();
//     }
//     if (this.deal != null) {
//       data['deal'] = this.deal!.toJson();
//     }
//     if (this.membership != null) {
//       data['membership'] = this.membership!.toJson(this.membership!);
//     }
//     if (this.onboardingBanner != null) {
//       data['onboarding_banner'] =
//           this.onboardingBanner!.map((v) => v.toJson()).toList();
//     }
//     if (this.orderFeedback != null) {
//       data['order_feedback'] = this.orderFeedback!.toJson();
//     }
//     if (this.productCategories != null) {
//       data['product_categories'] =
//           this.productCategories!.map((v) => v.toJson()).toList();
//     }
//     if (this.staticSteps != null) {
//       data['static_steps'] = this.staticSteps!.map((v) => v.toJson()).toList();
//     }
//     if (this.testimony != null) {
//       data['testimony'] = this.testimony!.map((v) => v.toJson()).toList();
//     }
//     if (this.user != null) {
//       data['user'] = this.user!.toJson(this.user!);
//     }
//     if (cheapestProducts != null) {
//       data['cheapest_products'] = cheapestProducts!.map((v) => v.toJson()).toList();
//     }
//     if (cheapestHerbs != null) {
//       data['cheapest_herbs'] = cheapestHerbs!.map((v) => v.toJson()).toList();
//     }
//     data['show_renew_banner'] = this.showRenewBanner;
//     data['renew_banner_text'] = this.renewBannerText;
//     return data;
//   }
// }
//
// class DailyBanner {
//   String? action;
//   String? colorCode;
//   String? text;
//   int? state;
//   String? subtext1;
//   String? subtext2;
//
//   DailyBanner(
//       {this.action,
//         this.colorCode,
//         this.text,
//         this.state,
//         this.subtext1,
//         this.subtext2});
//
//   DailyBanner.fromJson(Map<String, dynamic> json) {
//     action = json['action'];
//     colorCode = json['color_code'];
//     text = json['text'];
//     state = json['state'];
//     subtext1 = json['subtext1'];
//     subtext2 = json['subtext2'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['action'] = this.action;
//     data['color_code'] = this.colorCode;
//     data['text'] = this.text;
//     data['state'] = this.state;
//     data['subtext1'] = this.subtext1;
//     data['subtext2'] = this.subtext2;
//     return data;
//   }
// }
//
// class Deal {
//   bool? active;
//   String? image;
//   double? marketPrice;
//   String? name;
//   String? offer;
//   double? price;
//   String? productId;
//   String? subText;
//   int? expiry;
//   int? piece;
//   double? maxWeight;
//   String? maxWeightUnit;
//   double? minWeight;
//   String? minWeightUnit;
//   double? priceWithCoin;
//
//   Deal(
//       {this.active,
//         this.image,
//         this.marketPrice,
//         this.name,
//         this.offer,
//         this.price,
//         this.productId,
//         this.subText,
//         this.piece,
//         this.expiry,
//         this.maxWeight,
//         this.maxWeightUnit,
//         this.minWeight,
//         this.minWeightUnit,
//         this.priceWithCoin,
//       });
//
//   Deal.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     image = json['image'];
//     marketPrice = json['market_price'].toDouble();
//     name = json['name'];
//     piece = json['piece'];
//     offer = json['offer'];
//     price = json['price'].toDouble();
//     productId = json['product_id'];
//     subText = json['sub_text'];
//     expiry = json['expiry'];
//     maxWeight = json['max_weight'].toDouble();
//     maxWeightUnit = json['max_weight_unit'];
//     minWeight = json['min_weight'].toDouble();
//     minWeightUnit = json['min_weight_unit'];
//     priceWithCoin = json['price_with_coin'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['image'] = this.image;
//     data['market_price'] = this.marketPrice;
//     data['name'] = this.name;
//     data['offer'] = this.offer;
//     data['price'] = this.price;
//     data['product_id'] = this.productId;
//     data['sub_text'] = this.subText;
//     data['expiry'] = this.expiry;
//     data['piece'] = this.piece;
//     data['max_weight'] = this.maxWeight;
//     data['max_weight_unit'] = this.maxWeightUnit;
//     data['min_weight'] = this.minWeight;
//     data['min_weight_unit'] = this.minWeightUnit;
//     data['price_with_coin'] = this.priceWithCoin;
//     return data;
//   }
// }
//
// class Membership {
//   int? expiresAt;
//   String? id;
//   MembershipPlan? membershipPlan;
//   String? status;
//
//   Membership({this.expiresAt, this.id, this.membershipPlan, this.status});
//
//   Membership.fromJson(Map<String, dynamic> json) {
//     expiresAt = json['expires_at'];
//     id = json['id'];
//     membershipPlan = json['membership_plan'] != null
//         ? new MembershipPlan.fromJson(json['membership_plan'])
//         : null;
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson(Membership membership) {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['expires_at'] = membership.expiresAt;
//     data['id'] = membership.id;
//     if (membership.membershipPlan != null) {
//       data['membership_plan'] = membership.membershipPlan!.toJson();
//     }
//     data['status'] = membership.status;
//     return data;
//   }
// }
//
// class MembershipPlan {
//   double? amount;
//   String? id;
//   double? saved;
//   String? title;
//   int? validity;
//   Points? points;
//   String? displayTitle;
//
//   MembershipPlan({this.amount, this.id, this.saved, this.title, this.validity, this.points, this.displayTitle});
//
//   MembershipPlan.fromJson(Map<String, dynamic> json) {
//     amount = json['amount'];
//     id = json['id'];
//     saved = json['saved'];
//     title = json['title'];
//     validity = json['validity'];
//     points = Points.fromJson(json['points']);
//     displayTitle = json['display_title'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['amount'] = this.amount;
//     data['id'] = this.id;
//     data['saved'] = this.saved;
//     data['title'] = this.title;
//     data['validity'] = this.validity;
//     data['points'] = this.points?.toJson();
//     data['display_title'] = this.displayTitle;
//     return data;
//   }
// }
//
// class OnboardingBanner {
//   String? action;
//   String? imageUrl;
//
//   OnboardingBanner({this.action, this.imageUrl});
//
//   OnboardingBanner.fromJson(Map<String, dynamic> json) {
//     action = json['action'];
//     imageUrl = json['image_url'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['action'] = this.action;
//     data['image_url'] = this.imageUrl;
//     return data;
//   }
// }
//
// class ProductCategories {
//   String? image;
//   String? title;
//   String? message;
//
//   ProductCategories({this.image, this.title, this.message});
//
//   ProductCategories.fromJson(Map<String, dynamic> json) {
//     image = json['image'];
//     title = json['title'];
//     message = json['message'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['image'] = this.image;
//     data['title'] = this.title;
//     data['message'] = this.message;
//     return data;
//   }
// }
//
// class StaticSteps {
//   String? body;
//   int? step;
//   String? title;
//
//   StaticSteps({this.body, this.step, this.title});
//
//   StaticSteps.fromJson(Map<String, dynamic> json) {
//     body = json['body'];
//     step = json['step'];
//     title = json['title'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['body'] = this.body;
//     data['step'] = this.step;
//     data['title'] = this.title;
//     return data;
//   }
// }
//
// class Testimony {
//   String? image;
//
//   Testimony({this.image});
//
//   Testimony.fromJson(Map<String, dynamic> json) {
//     image = json['image'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['image'] = this.image;
//     return data;
//   }
// }
//
//
// class User {
//   AddressHome? address;
//   String? countryCode;
//   String? id;
//   String? mobileNumber;
//   String? name;
//   String? referralCode;
//   String? referredBy;
//   bool? testUser;
//   Wallet? wallet;
//   RewardCoins? rewardCoins;
//
//   User(
//       {this.address,
//         this.countryCode,
//         this.id,
//         this.mobileNumber,
//         this.name,
//         this.referralCode,
//         this.referredBy,
//         this.testUser,
//         this.wallet,
//         this.rewardCoins,
//       });
//
//   User.fromJson(Map<String, dynamic> json) {
//     address = json['address'] != null ? new AddressHome.fromJson(json['address']) : null;
//     countryCode = json['country_code'];
//     id = json['id'];
//     mobileNumber = json['mobile_number'];
//     name = json['name'];
//     referralCode = json['referral_code'];
//     referredBy = json['referred_by'];
//     testUser = json['test_user'];
//     wallet = json['wallet'] != null ? new Wallet.fromJson(json['wallet']) : null;
//     rewardCoins = json['reward_coins'] != null ? new RewardCoins.fromJson(json['reward_coins']) : null;
//   }
//
//   Map<String, dynamic> toJson(User user) {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (user.address != null) {
//       data['address'] = user.address!.toJson();
//     }
//     data['country_code'] = user.countryCode;
//     data['id'] = user.id;
//     data['mobile_number'] = user.mobileNumber;
//     data['name'] = user.name;
//     data['referral_code'] = user.referralCode;
//     data['referred_by'] = user.referredBy;
//     data['test_user'] = user.testUser;
//     if (user.wallet != null) {
//       data['wallet'] = user.wallet!.toJson();
//     }
//     if (user.rewardCoins != null) {
//       data['reward_coins'] = user.rewardCoins!.toJson();
//     }
//     return data;
//   }
// }
//
// class AddressHome {
//   String? block;
//   Building? building;
//   String? flatNumber;
//   String? landmark;
//   String? address;
//   String? type;
//
//   AddressHome({this.block, this.building, this.flatNumber});
//
//   AddressHome.fromJson(Map<String, dynamic> json) {
//     block = json['block'];
//     address = json['address'];
//     type = json['type'];
//     landmark = json['landmark'];
//     building = json['building'] != null
//         ? new Building.fromJson(json['building'])
//         : null;
//     flatNumber = json['flat_number'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['block'] = this.block;
//     data['address'] = this.address;
//     data['type'] = this.type;
//     data['landmark'] = this.landmark;
//     if (this.building != null) {
//       data['building'] = this.building!.toJson();
//     }
//     data['flat_number'] = this.flatNumber;
//     return data;
//   }
// }
//
// class Building {
//   String? address;
//   String? city;
//   String? id;
//   String? name;
//
//   Building({this.address, this.city, this.id, this.name});
//
//   Building.fromJson(Map<String, dynamic> json) {
//     address = json['address'];
//     city = json['city'];
//     id = json['id'];
//     name = json['name'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['address'] = this.address;
//     data['city'] = this.city;
//     data['id'] = this.id;
//     data['name'] = this.name;
//     return data;
//   }
// }
//
// class Wallet {
//   double? balance;
//   String? id;
//
//   Wallet({this.balance, this.id});
//
//   Wallet.fromJson(Map<String, dynamic> json) {
//     balance = json['balance'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['balance'] = this.balance;
//     data['id'] = this.id;
//     return data;
//   }
// }
//
//
// class RewardCoins {
//   double? balance;
//   String? id;
//
//   RewardCoins({this.balance, this.id});
//
//   RewardCoins.fromJson(Map<String, dynamic> json) {
//     balance = json['balance'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['balance'] = this.balance;
//     data['id'] = this.id;
//     return data;
//   }
// }
//
// class OrderFeedback {
//   String? displayOrderId;
//   Null? happy;
//   String? orderId;
//   List<SadReason>? sad;
//
//   OrderFeedback({this.displayOrderId, this.happy, this.orderId, this.sad});
//
//   OrderFeedback.fromJson(Map<String, dynamic> json) {
//     displayOrderId = json['display_order_id'];
//     happy = json['happy'];
//     orderId = json['order_id'];
//     sad = json['sad'].cast<SadReason>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['display_order_id'] = this.displayOrderId;
//     data['happy'] = this.happy;
//     data['order_id'] = this.orderId;
//     data['sad'] = this.sad;
//     return data;
//   }
// }
//
// class MembershipOffer {
//   int? current;
//   String? title;
//   String? footerText;
//   String? headerText;
//   List<Milestone>? milestone;
//   Saving? saving;
//
//   MembershipOffer({this.current, this.title, this.footerText, this.headerText, this.milestone, this.saving});
//
//   MembershipOffer.fromJson(Map<String, dynamic> json) {
//     current = json['current'];
//     title = json['title'];
//     footerText = json['footer_text'];
//     headerText = json['header_text'];
//     if (json['milestone'] != null) {
//       milestone = <Milestone>[];
//       json['milestone'].forEach((v) {
//         milestone!.add(Milestone.fromJson(v));
//       });
//     }
//     saving = json['saving'] != null ? Saving.fromJson(json['saving']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['current'] = this.current;
//     data['title'] = this.title;
//     data['footer_text'] = this.footerText;
//     data['header_text'] = this.headerText;
//     if (this.milestone != null) {
//       data['milestone'] = this.milestone!.map((v) => v.toJson()).toList();
//     }
//     if (this.saving != null) {
//       data['saving'] = this.saving!.toJson();
//     }
//     return data;
//   }
// }
//
// class Milestone {
//   bool? active;
//   String? offer;
//   String? text;
//   String? value;
//
//   Milestone({this.active, this.offer, this.text, this.value});
//
//   Milestone.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     offer = json['offer'];
//     text = json['text'];
//     value = json['value'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['offer'] = this.offer;
//     data['text'] = this.text;
//     data['value'] = this.value;
//     return data;
//   }
// }
//
// class Saving {
//   bool? active;
//   String? text;
//   String? value;
//
//   Saving({this.active, this.text, this.value});
//
//   Saving.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     text = json['text'];
//     value = json['value'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['text'] = this.text;
//     data['value'] = this.value;
//     return data;
//   }
// }
//
// class CheapestProduct {
//   final bool active;
//   final String image;
//   final double marketPrice;
//   final double maxWeight;
//   final String maxWeightUnit;
//   final double minWeight;
//   final String name;
//   final String offer;
//   final double price;
//   final dynamic piece;
//   final String productId;
//   final String subText;
//   final String updatedAt;
//   final double? priceWithCoin;
//
//   CheapestProduct({
//     required this.active,
//     required this.image,
//     required this.piece,
//     required this.marketPrice,
//     required this.maxWeight,
//     required this.maxWeightUnit,
//     required this.minWeight,
//     required this.name,
//     required this.offer,
//     required this.price,
//     required this.productId,
//     required this.subText,
//     required this.updatedAt,
//     required this.priceWithCoin,
//   });
//
//   factory CheapestProduct.fromJson(Map<String, dynamic> json) {
//     return CheapestProduct(
//       active: json['active'] ?? false,
//       image: json['image'] ?? '',
//       marketPrice: json['market_price'].toDouble(),
//       maxWeight: json['max_weight'].toDouble(),
//       maxWeightUnit: json['max_weight_unit'],
//       piece: json['piece'],
//       minWeight: json['min_weight'].toDouble(),
//       name: json['name'] ?? '',
//       offer: json['offer'] ?? '',
//       price: json['price'].toDouble(),
//       productId: json['product_id'] ?? '',
//       subText: json['sub_text'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       priceWithCoin: json['price_with_coin'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'active': active,
//       'image': image,
//       'market_price': marketPrice,
//       'max_weight': maxWeight,
//       'min_weight': minWeight,
//       'name': name,
//       'piece': piece,
//       'offer': offer,
//       'price': price,
//       'product_id': productId,
//       'sub_text': subText,
//       'updated_at': updatedAt,
//       'price_with_coin': priceWithCoin,
//     };
//   }
// }
//

// import 'package:bakulfresh/model/packages/new_package_response.dart';
// import 'package:bakulfresh/ui/pastOrders/my_orders_card.dart';
// import 'package:json_annotation/json_annotation.dart';
//
// @JsonSerializable()
// class HomeResponse {
//   HomeData? data;
//
//   HomeResponse({this.data});
//
//   HomeResponse.fromJson(Map<String, dynamic> json) {
//     data = json['data'] != null ? new HomeData.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class HomeData {
//   bool? allowedDailyOrder;
//   int? cartBadge;
//   DailyBanner? dailyBanner;
//   Deal? deal;
//   Membership? membership;
//   List<OnboardingBanner>? onboardingBanner;
//   List<ProductCategories>? productCategories;
//   List<StaticSteps>? staticSteps;
//   OrderFeedback? orderFeedback;
//   List<Testimony>? testimony;
//   User? user;
//   MembershipOffer? membershipOffer;
//   List<CheapestProduct>? cheapestProducts;
//   List<CheapestProduct>? cheapestHerbs;
//   bool? showRenewBanner;
//   String? renewBannerText;
//   List<MiddleBanner>? middleBanner;
//   List<ProductSections>? productSections;
//   List<RecipeOfTheDay>? recipeOfTheDay;
//
//   HomeData(
//       {
//         this.allowedDailyOrder,
//         this.cartBadge,
//         this.dailyBanner,
//         this.deal,
//         this.membership,
//         this.user,
//         this.onboardingBanner,
//         this.productCategories,
//         this.staticSteps,
//         this.orderFeedback,
//         this.testimony,
//         this.membershipOffer,
//         this.cheapestProducts,
//         this.cheapestHerbs,
//         this.showRenewBanner,
//         this.renewBannerText,
//         this.middleBanner,
//         this.productSections,
//         this.recipeOfTheDay});
//
//   HomeData.fromJson(Map<String, dynamic> json) {
//     allowedDailyOrder = json['allowed_daily_order'];
//     cartBadge = json['cart_badge'];
//     dailyBanner = json['daily_banner'] != null
//         ? new DailyBanner.fromJson(json['daily_banner'])
//         : null;
//     deal = json['deal'] != null ? new Deal.fromJson(json['deal']) : null;
//     membership = json['membership'] != null
//         ? Membership.fromJson(json['membership'])
//         : null;
//     if (json['onboarding_banner'] != null) {
//       onboardingBanner = <OnboardingBanner>[];
//       json['onboarding_banner'].forEach((v) {
//         onboardingBanner!.add(OnboardingBanner.fromJson(v));
//       });
//     }
//     orderFeedback = json['order_feedback'] != null
//         ? OrderFeedback.fromJson(json['order_feedback'])
//         : null;
//     if (json['product_categories'] != null) {
//       productCategories = <ProductCategories>[];
//       json['product_categories'].forEach((v) {
//         productCategories!.add(ProductCategories.fromJson(v));
//       });
//     }
//     if (json['static_steps'] != null) {
//       staticSteps = <StaticSteps>[];
//       json['static_steps'].forEach((v) {
//         staticSteps!.add(StaticSteps.fromJson(v));
//       });
//     }
//     if (json['testimony'] != null) {
//       testimony = <Testimony>[];
//       json['testimony'].forEach((v) {
//         testimony!.add(Testimony.fromJson(v));
//       });
//     }
//     user = json['user'] != null ? new User.fromJson(json['user']) : null;
//     membershipOffer = json['membership_offer'] != null
//         ? MembershipOffer.fromJson(json['membership_offer'])
//         : null;
//     if (json['cheapest_products'] != null) {
//       cheapestProducts = <CheapestProduct>[];
//       json['cheapest_products'].forEach((v) {
//         cheapestProducts!.add(CheapestProduct.fromJson(v));
//       });
//     }
//     if (json['cheapest_herbs'] != null) {
//       cheapestHerbs = <CheapestProduct>[];
//       json['cheapest_herbs'].forEach((v) {
//         cheapestHerbs!.add(CheapestProduct.fromJson(v));
//       });
//     }
//     showRenewBanner = json['show_renew_banner'];
//     renewBannerText = json['renew_banner_text'];
//
//     if (json['middle_banner'] != null) {
//       middleBanner = <MiddleBanner>[];
//       json['middle_banner'].forEach((v) {
//         middleBanner!.add(new MiddleBanner.fromJson(v));
//       });
//     }
//     if (json['product_sections'] != null) {
//       productSections = <ProductSections>[];
//       json['product_sections'].forEach((v) {
//         productSections!.add(new ProductSections.fromJson(v));
//       });
//     }
//     if (json['recipe_of_the_day'] != null) {
//       recipeOfTheDay = <RecipeOfTheDay>[];
//       json['recipe_of_the_day'].forEach((v) {
//         recipeOfTheDay!.add(new RecipeOfTheDay.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['allowed_daily_order'] = this.allowedDailyOrder;
//     data['cart_badge'] = this.cartBadge;
//     if (this.dailyBanner != null) {
//       data['daily_banner'] = this.dailyBanner!.toJson();
//     }
//     if (this.deal != null) {
//       data['deal'] = this.deal!.toJson();
//     }
//     if (this.membership != null) {
//       data['membership'] = this.membership!.toJson(this.membership!);
//     }
//     if (this.onboardingBanner != null) {
//       data['onboarding_banner'] =
//           this.onboardingBanner!.map((v) => v.toJson()).toList();
//     }
//     if (this.orderFeedback != null) {
//       data['order_feedback'] = this.orderFeedback!.toJson();
//     }
//     if (this.productCategories != null) {
//       data['product_categories'] =
//           this.productCategories!.map((v) => v.toJson()).toList();
//     }
//     if (this.staticSteps != null) {
//       data['static_steps'] = this.staticSteps!.map((v) => v.toJson()).toList();
//     }
//     if (this.testimony != null) {
//       data['testimony'] = this.testimony!.map((v) => v.toJson()).toList();
//     }
//     if (this.user != null) {
//       data['user'] = this.user!.toJson();
//     }
//     if (cheapestProducts != null) {
//       data['cheapest_products'] = cheapestProducts!.map((v) => v.toJson()).toList();
//     }
//     if (cheapestHerbs != null) {
//       data['cheapest_herbs'] = cheapestHerbs!.map((v) => v.toJson()).toList();
//     }
//     data['show_renew_banner'] = this.showRenewBanner;
//     data['renew_banner_text'] = this.renewBannerText;
//     if (this.middleBanner != null) {
//       data['middle_banner'] =
//           this.middleBanner!.map((v) => v.toJson()).toList();
//     }
//     if (this.productSections != null) {
//       data['product_sections'] =
//           this.productSections!.map((v) => v.toJson()).toList();
//     }
//     if (this.recipeOfTheDay != null) {
//       data['recipe_of_the_day'] =
//           this.recipeOfTheDay!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class User {
//   String? id;
//   String? name;
//   Address? address;
//   String? mobileNumber;
//   bool? testUser;
//   Wallet? wallet;
//   String? referralCode;
//   String? referredBy;
//   String? countryCode;
//
//   User(
//       {this.id,
//         this.name,
//         this.address,
//         this.mobileNumber,
//         this.testUser,
//         this.wallet,
//         this.referralCode,
//         this.referredBy,
//         this.countryCode});
//
//   User.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     address =
//     json['address'] != null ? new Address.fromJson(json['address']) : null;
//     mobileNumber = json['mobile_number'];
//     testUser = json['test_user'];
//     wallet =
//     json['wallet'] != null ? new Wallet.fromJson(json['wallet']) : null;
//     referralCode = json['referral_code'];
//     referredBy = json['referred_by'];
//     countryCode = json['country_code'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     if (this.address != null) {
//       data['address'] = this.address!.toJson();
//     }
//     data['mobile_number'] = this.mobileNumber;
//     data['test_user'] = this.testUser;
//     if (this.wallet != null) {
//       data['wallet'] = this.wallet!.toJson();
//     }
//     data['referral_code'] = this.referralCode;
//     data['referred_by'] = this.referredBy;
//     data['country_code'] = this.countryCode;
//     return data;
//   }
// }
//
// class Address {
//   String? block;
//   String? type;
//   String? address;
//   String? flatNumber;
//   Building? building;
//   String? landmark;
//
//   Address(
//       {this.block,
//         this.type,
//         this.address,
//         this.flatNumber,
//         this.building,
//         this.landmark});
//
//   Address.fromJson(Map<String, dynamic> json) {
//     block = json['block'];
//     type = json['type'];
//     address = json['address'];
//     flatNumber = json['flat_number'];
//     building = json['building'] != null
//         ? new Building.fromJson(json['building'])
//         : null;
//     landmark = json['landmark'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['block'] = this.block;
//     data['type'] = this.type;
//     data['address'] = this.address;
//     data['flat_number'] = this.flatNumber;
//     if (this.building != null) {
//       data['building'] = this.building!.toJson();
//     }
//     data['landmark'] = this.landmark;
//     return data;
//   }
// }
//
// class Building {
//   String? id;
//   String? name;
//
//   Building({this.id, this.name});
//
//   Building.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     return data;
//   }
// }
//
// class Wallet {
//   String? id;
//   int? balance;
//
//   Wallet({this.id, this.balance});
//
//   Wallet.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     balance = json['balance'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['balance'] = this.balance;
//     return data;
//   }
// }
//
// class Deal {
//   bool? active;
//   String? name;
//   String? image;
//   String? productId;
//   double? maxWeight;
//   double? minWeight;
//   double? price;
//   double? piece;
//   double? marketPrice;
//   int? expiry;
//   String? offer;
//   String? maxWeightUnit;
//   String? minWeightUnit;
//   String? subText;
//   double? priceWithCoin;
//
//   Deal(
//       {this.active,
//         this.name,
//         this.image,
//         this.productId,
//         this.maxWeight,
//         this.minWeight,
//         this.price,
//         this.piece,
//         this.marketPrice,
//         this.expiry,
//         this.offer,
//         this.maxWeightUnit,
//         this.minWeightUnit,
//         this.subText,
//         this.priceWithCoin});
//
//   Deal.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     name = json['name'];
//     image = json['image'];
//     productId = json['product_id'];
//     maxWeight = json['max_weight'];
//     minWeight = json['min_weight'];
//     price = json['price'];
//     piece = json['piece'];
//     marketPrice = json['market_price'];
//     expiry = json['expiry'];
//     offer = json['offer'];
//     maxWeightUnit = json['max_weight_unit'];
//     minWeightUnit = json['min_weight_unit'];
//     subText = json['sub_text'];
//     priceWithCoin = json['price_with_coin'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['name'] = this.name;
//     data['image'] = this.image;
//     data['product_id'] = this.productId;
//     data['max_weight'] = this.maxWeight;
//     data['min_weight'] = this.minWeight;
//     data['price'] = this.price;
//     data['piece'] = this.piece;
//     data['market_price'] = this.marketPrice;
//     data['expiry'] = this.expiry;
//     data['offer'] = this.offer;
//     data['max_weight_unit'] = this.maxWeightUnit;
//     data['min_weight_unit'] = this.minWeightUnit;
//     data['sub_text'] = this.subText;
//     data['price_with_coin'] = this.priceWithCoin;
//     return data;
//   }
// }
//
// class Membership {
//   int? expiresAt;
//   String? id;
//   MembershipPlan? membershipPlan;
//   String? status;
//
//   Membership({this.expiresAt, this.id, this.membershipPlan, this.status});
//
//   Membership.fromJson(Map<String, dynamic> json) {
//     expiresAt = json['expires_at'];
//     id = json['id'];
//     membershipPlan = json['membership_plan'] != null
//         ? new MembershipPlan.fromJson(json['membership_plan'])
//         : null;
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson(Membership membership) {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['expires_at'] = membership.expiresAt;
//     data['id'] = membership.id;
//     if (membership.membershipPlan != null) {
//       data['membership_plan'] = membership.membershipPlan!.toJson();
//     }
//     data['status'] = membership.status;
//     return data;
//   }
// }
//
// class MembershipPlan {
//   double? amount;
//   String? id;
//   double? saved;
//   String? title;
//   int? validity;
//   Points? points;
//   String? displayTitle;
//
//   MembershipPlan({this.amount, this.id, this.saved, this.title, this.validity, this.points, this.displayTitle});
//
//   MembershipPlan.fromJson(Map<String, dynamic> json) {
//     amount = json['amount'];
//     id = json['id'];
//     saved = json['saved'];
//     title = json['title'];
//     validity = json['validity'];
//     points = Points.fromJson(json['points']);
//     displayTitle = json['display_title'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['amount'] = this.amount;
//     data['id'] = this.id;
//     data['saved'] = this.saved;
//     data['title'] = this.title;
//     data['validity'] = this.validity;
//     data['points'] = this.points?.toJson();
//     data['display_title'] = this.displayTitle;
//     return data;
//   }
// }
//
// class OrderFeedback {
//   String? displayOrderId;
//   Null? happy;
//   String? orderId;
//   List<SadReason>? sad;
//
//   OrderFeedback({this.displayOrderId, this.happy, this.orderId, this.sad});
//
//   OrderFeedback.fromJson(Map<String, dynamic> json) {
//     displayOrderId = json['display_order_id'];
//     happy = json['happy'];
//     orderId = json['order_id'];
//     sad = json['sad'].cast<SadReason>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['display_order_id'] = this.displayOrderId;
//     data['happy'] = this.happy;
//     data['order_id'] = this.orderId;
//     data['sad'] = this.sad;
//     return data;
//   }
// }
//
// class MembershipOffer {
//   int? current;
//   String? title;
//   String? footerText;
//   String? headerText;
//   List<Milestone>? milestone;
//   Saving? saving;
//
//   MembershipOffer({this.current, this.title, this.footerText, this.headerText, this.milestone, this.saving});
//
//   MembershipOffer.fromJson(Map<String, dynamic> json) {
//     current = json['current'];
//     title = json['title'];
//     footerText = json['footer_text'];
//     headerText = json['header_text'];
//     if (json['milestone'] != null) {
//       milestone = <Milestone>[];
//       json['milestone'].forEach((v) {
//         milestone!.add(Milestone.fromJson(v));
//       });
//     }
//     saving = json['saving'] != null ? Saving.fromJson(json['saving']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['current'] = this.current;
//     data['title'] = this.title;
//     data['footer_text'] = this.footerText;
//     data['header_text'] = this.headerText;
//     if (this.milestone != null) {
//       data['milestone'] = this.milestone!.map((v) => v.toJson()).toList();
//     }
//     if (this.saving != null) {
//       data['saving'] = this.saving!.toJson();
//     }
//     return data;
//   }
// }
//
// class Milestone {
//   bool? active;
//   String? offer;
//   String? text;
//   String? value;
//
//   Milestone({this.active, this.offer, this.text, this.value});
//
//   Milestone.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     offer = json['offer'];
//     text = json['text'];
//     value = json['value'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['offer'] = this.offer;
//     data['text'] = this.text;
//     data['value'] = this.value;
//     return data;
//   }
// }
//
// class Saving {
//   bool? active;
//   String? text;
//   String? value;
//
//   Saving({this.active, this.text, this.value});
//
//   Saving.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     text = json['text'];
//     value = json['value'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['text'] = this.text;
//     data['value'] = this.value;
//     return data;
//   }
// }
//
// class CheapestProduct {
//   final bool active;
//   final String image;
//   final double marketPrice;
//   final double maxWeight;
//   final String maxWeightUnit;
//   final double minWeight;
//   final String name;
//   final String offer;
//   final double price;
//   final dynamic piece;
//   final String productId;
//   final String subText;
//   final String updatedAt;
//   final double? priceWithCoin;
//
//   CheapestProduct({
//     required this.active,
//     required this.image,
//     required this.piece,
//     required this.marketPrice,
//     required this.maxWeight,
//     required this.maxWeightUnit,
//     required this.minWeight,
//     required this.name,
//     required this.offer,
//     required this.price,
//     required this.productId,
//     required this.subText,
//     required this.updatedAt,
//     required this.priceWithCoin,
//   });
//
//   factory CheapestProduct.fromJson(Map<String, dynamic> json) {
//     return CheapestProduct(
//       active: json['active'] ?? false,
//       image: json['image'] ?? '',
//       marketPrice: json['market_price'].toDouble(),
//       maxWeight: json['max_weight'].toDouble(),
//       maxWeightUnit: json['max_weight_unit'],
//       piece: json['piece'],
//       minWeight: json['min_weight'].toDouble(),
//       name: json['name'] ?? '',
//       offer: json['offer'] ?? '',
//       price: json['price'].toDouble(),
//       productId: json['product_id'] ?? '',
//       subText: json['sub_text'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       priceWithCoin: json['price_with_coin'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'active': active,
//       'image': image,
//       'market_price': marketPrice,
//       'max_weight': maxWeight,
//       'min_weight': minWeight,
//       'name': name,
//       'piece': piece,
//       'offer': offer,
//       'price': price,
//       'product_id': productId,
//       'sub_text': subText,
//       'updated_at': updatedAt,
//       'price_with_coin': priceWithCoin,
//     };
//   }
// }
//
// class DailyBanner {
//   int? state;
//   String? text;
//   String? action;
//   String? colorCode;
//   String? subtext1;
//
//   DailyBanner(
//       {this.state, this.text, this.action, this.colorCode, this.subtext1});
//
//   DailyBanner.fromJson(Map<String, dynamic> json) {
//     state = json['state'];
//     text = json['text'];
//     action = json['action'];
//     colorCode = json['color_code'];
//     subtext1 = json['subtext1'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['state'] = this.state;
//     data['text'] = this.text;
//     data['action'] = this.action;
//     data['color_code'] = this.colorCode;
//     data['subtext1'] = this.subtext1;
//     return data;
//   }
// }
//
// class OnboardingBanner {
//   String? action;
//   String? imageUrl;
//
//   OnboardingBanner({this.action, this.imageUrl});
//
//   OnboardingBanner.fromJson(Map<String, dynamic> json) {
//     action = json['action'];
//     imageUrl = json['image_url'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['action'] = this.action;
//     data['image_url'] = this.imageUrl;
//     return data;
//   }
// }
//
// class ProductCategories {
//   String? message;
//   String? title;
//   String? image;
//
//   ProductCategories({this.message, this.title, this.image});
//
//   ProductCategories.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     title = json['title'];
//     image = json['image'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['title'] = this.title;
//     data['image'] = this.image;
//     return data;
//   }
// }
//
// class StaticSteps {
//   String? body;
//   int? step;
//   String? title;
//
//   StaticSteps({this.body, this.step, this.title});
//
//   StaticSteps.fromJson(Map<String, dynamic> json) {
//     body = json['body'];
//     step = json['step'];
//     title = json['title'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['body'] = this.body;
//     data['step'] = this.step;
//     data['title'] = this.title;
//     return data;
//   }
// }
//
// class Testimony {
//   String? image;
//
//   Testimony({this.image});
//
//   Testimony.fromJson(Map<String, dynamic> json) {
//     image = json['image'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['image'] = this.image;
//     return data;
//   }
// }
//
// class ProductSections {
//   String? title;
//   List<Products>? products;
//   String? orientation;
//   String? subTitle;
//
//   ProductSections({this.title, this.products, this.orientation, this.subTitle});
//
//   ProductSections.fromJson(Map<String, dynamic> json) {
//     title = json['title'];
//     if (json['products'] != null) {
//       products = <Products>[];
//       json['products'].forEach((v) {
//         products!.add(new Products.fromJson(v));
//       });
//     }
//     orientation = json['orientation'];
//     subTitle = json['sub_title'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['title'] = this.title;
//     if (this.products != null) {
//       data['products'] = this.products!.map((v) => v.toJson()).toList();
//     }
//     data['orientation'] = this.orientation;
//     data['sub_title'] = this.subTitle;
//     return data;
//   }
// }
//
// class Products {
//   bool? active;
//   String? name;
//   String? image;
//   String? updatedAt;
//   String? productId;
//   double? maxWeight;
//   double? minWeight;
//   double? price;
//   int? piece;
//   double? marketPrice;
//   String? offer;
//   String? maxWeightUnit;
//   String? minWeightUnit;
//   String? subText;
//   double? priceWithCoin;
//
//   Products(
//       {this.active,
//         this.name,
//         this.image,
//         this.updatedAt,
//         this.productId,
//         this.maxWeight,
//         this.minWeight,
//         this.price,
//         this.piece,
//         this.marketPrice,
//         this.offer,
//         this.maxWeightUnit,
//         this.minWeightUnit,
//         this.subText,
//         this.priceWithCoin});
//
//   Products.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     name = json['name'];
//     image = json['image'];
//     updatedAt = json['updated_at'];
//     productId = json['product_id'];
//     maxWeight = json['max_weight'];
//     minWeight = json['min_weight'];
//     price = json['price'];
//     piece = json['piece'];
//     marketPrice = json['market_price'];
//     offer = json['offer'];
//     maxWeightUnit = json['max_weight_unit'];
//     minWeightUnit = json['min_weight_unit'];
//     subText = json['sub_text'];
//     priceWithCoin = json['price_with_coin'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['name'] = this.name;
//     data['image'] = this.image;
//     data['updated_at'] = this.updatedAt;
//     data['product_id'] = this.productId;
//     data['max_weight'] = this.maxWeight;
//     data['min_weight'] = this.minWeight;
//     data['price'] = this.price;
//     data['piece'] = this.piece;
//     data['market_price'] = this.marketPrice;
//     data['offer'] = this.offer;
//     data['max_weight_unit'] = this.maxWeightUnit;
//     data['min_weight_unit'] = this.minWeightUnit;
//     data['sub_text'] = this.subText;
//     data['price_with_coin'] = this.priceWithCoin;
//     return data;
//   }
// }
//
// class MiddleBanner {
//   String? action;
//   String? imageUrl;
//
//   MiddleBanner({this.action, this.imageUrl});
//
//   MiddleBanner.fromJson(Map<String, dynamic> json) {
//     action = json['action'];
//     imageUrl = json['image_url'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['action'] = this.action;
//     data['image_url'] = this.imageUrl;
//     return data;
//   }
// }
//
// class RecipeOfTheDay {
//   String? action;
//   String? videoUrl;
//
//   RecipeOfTheDay({this.action, this.videoUrl});
//
//   RecipeOfTheDay.fromJson(Map<String, dynamic> json) {
//     action = json['action'];
//     videoUrl = json['video_url'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['action'] = this.action;
//     data['video_url'] = this.videoUrl;
//     return data;
//   }
// }

import 'package:bakulfresh/model/packages/new_package_response.dart';
import 'package:bakulfresh/ui/pastOrders/my_orders_card.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class HomeResponse {
  HomeData? data;

  HomeResponse({this.data});

  HomeResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new HomeData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class HomeData {
  bool? allowedDailyOrder;
  int? cartBadge;
  DailyBanner? dailyBanner;
  Deal? deal;
  Membership? membership;
  List<OnboardingBanner>? onboardingBanner;
  List<ProductCategories>? productCategories;
  List<StaticSteps>? staticSteps;
  OrderFeedback? orderFeedback;
  List<Testimony>? testimony;
  User? user;
  MembershipOffer? membershipOffer;
  List<CheapestProduct>? cheapestProducts;
  List<CheapestProduct>? cheapestHerbs;
  bool? showRenewBanner;
  String? renewBannerText;
  List<MiddleBanner>? middleBanner;
  List<ProductSections>? productSections;
  List<RecipeOfTheDay>? recipeOfTheDay;

  HomeData(
      {
        this.allowedDailyOrder,
        this.cartBadge,
        this.dailyBanner,
        this.deal,
        this.membership,
        this.user,
        this.onboardingBanner,
        this.productCategories,
        this.staticSteps,
        this.orderFeedback,
        this.testimony,
        this.membershipOffer,
        this.cheapestProducts,
        this.cheapestHerbs,
        this.showRenewBanner,
        this.renewBannerText,
        this.middleBanner,
        this.productSections,
        this.recipeOfTheDay});

  HomeData.fromJson(Map<String, dynamic> json) {
    allowedDailyOrder = json['allowed_daily_order'];
    cartBadge = json['cart_badge'];
    dailyBanner = json['daily_banner'] != null
        ? new DailyBanner.fromJson(json['daily_banner'])
        : null;
    deal = json['deal'] != null ? new Deal.fromJson(json['deal']) : null;
    membership = json['membership'] != null
        ? Membership.fromJson(json['membership'])
        : null;
    if (json['onboarding_banner'] != null) {
      onboardingBanner = <OnboardingBanner>[];
      json['onboarding_banner'].forEach((v) {
        onboardingBanner!.add(OnboardingBanner.fromJson(v));
      });
    }
    orderFeedback = json['order_feedback'] != null
        ? OrderFeedback.fromJson(json['order_feedback'])
        : null;
    if (json['product_categories'] != null) {
      productCategories = <ProductCategories>[];
      json['product_categories'].forEach((v) {
        productCategories!.add(ProductCategories.fromJson(v));
      });
    }
    if (json['static_steps'] != null) {
      staticSteps = <StaticSteps>[];
      json['static_steps'].forEach((v) {
        staticSteps!.add(StaticSteps.fromJson(v));
      });
    }
    if (json['testimony'] != null) {
      testimony = <Testimony>[];
      json['testimony'].forEach((v) {
        testimony!.add(Testimony.fromJson(v));
      });
    }
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    membershipOffer = json['membership_offer'] != null
        ? MembershipOffer.fromJson(json['membership_offer'])
        : null;
    if (json['cheapest_products'] != null) {
      cheapestProducts = <CheapestProduct>[];
      json['cheapest_products'].forEach((v) {
        cheapestProducts!.add(CheapestProduct.fromJson(v));
      });
    }
    if (json['cheapest_herbs'] != null) {
      cheapestHerbs = <CheapestProduct>[];
      json['cheapest_herbs'].forEach((v) {
        cheapestHerbs!.add(CheapestProduct.fromJson(v));
      });
    }
    showRenewBanner = json['show_renew_banner'];
    renewBannerText = json['renew_banner_text'];

    if (json['middle_banner'] != null) {
      middleBanner = <MiddleBanner>[];
      json['middle_banner'].forEach((v) {
        middleBanner!.add(new MiddleBanner.fromJson(v));
      });
    }
    if (json['product_sections'] != null) {
      productSections = <ProductSections>[];
      json['product_sections'].forEach((v) {
        productSections!.add(new ProductSections.fromJson(v));
      });
    }
    if (json['recipe_of_the_day'] != null) {
      recipeOfTheDay = <RecipeOfTheDay>[];
      json['recipe_of_the_day'].forEach((v) {
        recipeOfTheDay!.add(new RecipeOfTheDay.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['allowed_daily_order'] = this.allowedDailyOrder;
    data['cart_badge'] = this.cartBadge;
    if (this.dailyBanner != null) {
      data['daily_banner'] = this.dailyBanner!.toJson();
    }
    if (this.deal != null) {
      data['deal'] = this.deal!.toJson();
    }
    if (this.membership != null) {
      data['membership'] = this.membership!.toJson(this.membership!);
    }
    if (this.onboardingBanner != null) {
      data['onboarding_banner'] =
          this.onboardingBanner!.map((v) => v.toJson()).toList();
    }
    if (this.orderFeedback != null) {
      data['order_feedback'] = this.orderFeedback!.toJson();
    }
    if (this.productCategories != null) {
      data['product_categories'] =
          this.productCategories!.map((v) => v.toJson()).toList();
    }
    if (this.staticSteps != null) {
      data['static_steps'] = this.staticSteps!.map((v) => v.toJson()).toList();
    }
    if (this.testimony != null) {
      data['testimony'] = this.testimony!.map((v) => v.toJson()).toList();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (cheapestProducts != null) {
      data['cheapest_products'] = cheapestProducts!.map((v) => v.toJson()).toList();
    }
    if (cheapestHerbs != null) {
      data['cheapest_herbs'] = cheapestHerbs!.map((v) => v.toJson()).toList();
    }
    data['show_renew_banner'] = this.showRenewBanner;
    data['renew_banner_text'] = this.renewBannerText;
    if (this.middleBanner != null) {
      data['middle_banner'] =
          this.middleBanner!.map((v) => v.toJson()).toList();
    }
    if (this.productSections != null) {
      data['product_sections'] =
          this.productSections!.map((v) => v.toJson()).toList();
    }
    if (this.recipeOfTheDay != null) {
      data['recipe_of_the_day'] =
          this.recipeOfTheDay!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  String? id;
  String? name;
  Address? address;
  String? mobileNumber;
  bool? testUser;
  Wallet? wallet;
  String? referralCode;
  String? referredBy;
  String? countryCode;

  User(
      {this.id,
        this.name,
        this.address,
        this.mobileNumber,
        this.testUser,
        this.wallet,
        this.referralCode,
        this.referredBy,
        this.countryCode});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    mobileNumber = json['mobile_number'];
    testUser = json['test_user'];
    wallet =
    json['wallet'] != null ? new Wallet.fromJson(json['wallet']) : null;
    referralCode = json['referral_code'];
    referredBy = json['referred_by'];
    countryCode = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['mobile_number'] = this.mobileNumber;
    data['test_user'] = this.testUser;
    if (this.wallet != null) {
      data['wallet'] = this.wallet!.toJson();
    }
    data['referral_code'] = this.referralCode;
    data['referred_by'] = this.referredBy;
    data['country_code'] = this.countryCode;
    return data;
  }
}

class Address {
  String? block;
  String? type;
  String? address;
  String? flatNumber;
  Building? building;
  String? landmark;

  Address(
      {this.block,
        this.type,
        this.address,
        this.flatNumber,
        this.building,
        this.landmark});

  Address.fromJson(Map<String, dynamic> json) {
    block = json['block'];
    type = json['type'];
    address = json['address'];
    flatNumber = json['flat_number'];
    building = json['building'] != null
        ? new Building.fromJson(json['building'])
        : null;
    landmark = json['landmark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['block'] = this.block;
    data['type'] = this.type;
    data['address'] = this.address;
    data['flat_number'] = this.flatNumber;
    if (this.building != null) {
      data['building'] = this.building!.toJson();
    }
    data['landmark'] = this.landmark;
    return data;
  }
}

class Building {
  String? id;
  String? name;

  Building({this.id, this.name});

  Building.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
class Wallet {
  String? id;
  double? balance;

  Wallet({this.id, this.balance});

  Wallet.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    balance = json['balance']?.toDouble(); // Safe conversion
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['balance'] = this.balance;
    return data;
  }
}
// class Wallet {
//   String? id;
//   double? balance;
//
//   Wallet({this.id, this.balance});
//
//   Wallet.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     balance = json['balance'].toDouble();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['balance'] = this.balance;
//     return data;
//   }
// }
class Deal {
  bool? active;
  String? name;
  String? image;
  String? productId;
  double? maxWeight;
  double? minWeight;
  double? price;
  int? piece;
  double? marketPrice;
  int? expiry;
  String? offer;
  String? maxWeightUnit;
  String? minWeightUnit;
  String? subText;
  double? priceWithCoin;

  Deal({
    this.active,
    this.name,
    this.image,
    this.productId,
    this.maxWeight,
    this.minWeight,
    this.price,
    this.piece,
    this.marketPrice,
    this.expiry,
    this.offer,
    this.maxWeightUnit,
    this.minWeightUnit,
    this.subText,
    this.priceWithCoin,
  });

  Deal.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    name = json['name'];
    image = json['image'];
    productId = json['product_id'];
    maxWeight = json['max_weight']?.toDouble(); // Safe conversion
    minWeight = json['min_weight']?.toDouble(); // Safe conversion
    price = json['price']?.toDouble(); // Safe conversion
    piece = json['piece'];
    marketPrice = json['market_price']?.toDouble(); // Safe conversion
    expiry = json['expiry'];
    offer = json['offer'];
    maxWeightUnit = json['max_weight_unit'];
    minWeightUnit = json['min_weight_unit'];
    subText = json['sub_text'];
    priceWithCoin = json['price_with_coin']?.toDouble(); // Safe conversion
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['name'] = this.name;
    data['image'] = this.image;
    data['product_id'] = this.productId;
    data['max_weight'] = this.maxWeight;
    data['min_weight'] = this.minWeight;
    data['price'] = this.price;
    data['piece'] = this.piece;
    data['market_price'] = this.marketPrice;
    data['expiry'] = this.expiry;
    data['offer'] = this.offer;
    data['max_weight_unit'] = this.maxWeightUnit;
    data['min_weight_unit'] = this.minWeightUnit;
    data['sub_text'] = this.subText;
    data['price_with_coin'] = this.priceWithCoin;
    return data;
  }
}
// class Deal {
//   bool? active;
//   String? name;
//   String? image;
//   String? productId;
//   double? maxWeight;
//   double? minWeight;
//   double? price;
//   int? piece;
//   double? marketPrice;
//   int? expiry;
//   String? offer;
//   String? maxWeightUnit;
//   String? minWeightUnit;
//   String? subText;
//   double? priceWithCoin;
//
//   Deal(
//       {this.active,
//         this.name,
//         this.image,
//         this.productId,
//         this.maxWeight,
//         this.minWeight,
//         this.price,
//         this.piece,
//         this.marketPrice,
//         this.expiry,
//         this.offer,
//         this.maxWeightUnit,
//         this.minWeightUnit,
//         this.subText,
//         this.priceWithCoin});
//
//   Deal.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     name = json['name'];
//     image = json['image'];
//     productId = json['product_id'];
//     maxWeight = json['max_weight'];
//     minWeight = json['min_weight'];
//     price = json['price'];
//     piece = json['piece'];
//     marketPrice = json['market_price'];
//     expiry = json['expiry'];
//     offer = json['offer'];
//     maxWeightUnit = json['max_weight_unit'];
//     minWeightUnit = json['min_weight_unit'];
//     subText = json['sub_text'];
//     priceWithCoin = json['price_with_coin'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['name'] = this.name;
//     data['image'] = this.image;
//     data['product_id'] = this.productId;
//     data['max_weight'] = this.maxWeight;
//     data['min_weight'] = this.minWeight;
//     data['price'] = this.price;
//     data['piece'] = this.piece;
//     data['market_price'] = this.marketPrice;
//     data['expiry'] = this.expiry;
//     data['offer'] = this.offer;
//     data['max_weight_unit'] = this.maxWeightUnit;
//     data['min_weight_unit'] = this.minWeightUnit;
//     data['sub_text'] = this.subText;
//     data['price_with_coin'] = this.priceWithCoin;
//     return data;
//   }
// }

class Membership {
  int? expiresAt;
  String? id;
  MembershipPlan? membershipPlan;
  String? status;

  Membership({this.expiresAt, this.id, this.membershipPlan, this.status});

  Membership.fromJson(Map<String, dynamic> json) {
    expiresAt = json['expires_at'];
    id = json['id'];
    membershipPlan = json['membership_plan'] != null
        ? new MembershipPlan.fromJson(json['membership_plan'])
        : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson(Membership membership) {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expires_at'] = membership.expiresAt;
    data['id'] = membership.id;
    if (membership.membershipPlan != null) {
      data['membership_plan'] = membership.membershipPlan!.toJson();
    }
    data['status'] = membership.status;
    return data;
  }
}

class MembershipPlan {
  double? amount;
  String? id;
  double? saved;
  String? title;
  int? validity;
  Points? points;
  String? displayTitle;

  MembershipPlan({this.amount, this.id, this.saved, this.title, this.validity, this.points, this.displayTitle});

  MembershipPlan.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    id = json['id'];
    saved = json['saved'];
    title = json['title'];
    validity = json['validity'];
    points = Points.fromJson(json['points']);
    displayTitle = json['display_title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['id'] = this.id;
    data['saved'] = this.saved;
    data['title'] = this.title;
    data['validity'] = this.validity;
    data['points'] = this.points?.toJson();
    data['display_title'] = this.displayTitle;
    return data;
  }
}

class OrderFeedback {
  String? displayOrderId;
  Null? happy;
  String? orderId;
  List<SadReason>? sad;

  OrderFeedback({this.displayOrderId, this.happy, this.orderId, this.sad});

  OrderFeedback.fromJson(Map<String, dynamic> json) {
    displayOrderId = json['display_order_id'];
    happy = json['happy'];
    orderId = json['order_id'];
    sad = json['sad'].cast<SadReason>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['display_order_id'] = this.displayOrderId;
    data['happy'] = this.happy;
    data['order_id'] = this.orderId;
    data['sad'] = this.sad;
    return data;
  }
}

class MembershipOffer {
  int? current;
  String? title;
  String? footerText;
  String? headerText;
  List<Milestone>? milestone;
  Saving? saving;

  MembershipOffer({this.current, this.title, this.footerText, this.headerText, this.milestone, this.saving});

  MembershipOffer.fromJson(Map<String, dynamic> json) {
    current = json['current'];
    title = json['title'];
    footerText = json['footer_text'];
    headerText = json['header_text'];
    if (json['milestone'] != null) {
      milestone = <Milestone>[];
      json['milestone'].forEach((v) {
        milestone!.add(Milestone.fromJson(v));
      });
    }
    saving = json['saving'] != null ? Saving.fromJson(json['saving']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current'] = this.current;
    data['title'] = this.title;
    data['footer_text'] = this.footerText;
    data['header_text'] = this.headerText;
    if (this.milestone != null) {
      data['milestone'] = this.milestone!.map((v) => v.toJson()).toList();
    }
    if (this.saving != null) {
      data['saving'] = this.saving!.toJson();
    }
    return data;
  }
}

class Milestone {
  bool? active;
  String? offer;
  String? text;
  String? value;

  Milestone({this.active, this.offer, this.text, this.value});

  Milestone.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    offer = json['offer'];
    text = json['text'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['offer'] = this.offer;
    data['text'] = this.text;
    data['value'] = this.value;
    return data;
  }
}

class Saving {
  bool? active;
  String? text;
  String? value;

  Saving({this.active, this.text, this.value});

  Saving.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    text = json['text'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['text'] = this.text;
    data['value'] = this.value;
    return data;
  }
}

class CheapestProduct {
  final bool active;
  final String image;
  final double marketPrice;
  final double maxWeight;
  final String maxWeightUnit;
  final double minWeight;
  final String name;
  final String offer;
  final double price;
  final dynamic piece;
  final String productId;
  final String subText;
  final String updatedAt;
  final double? priceWithCoin;

  CheapestProduct({
    required this.active,
    required this.image,
    required this.piece,
    required this.marketPrice,
    required this.maxWeight,
    required this.maxWeightUnit,
    required this.minWeight,
    required this.name,
    required this.offer,
    required this.price,
    required this.productId,
    required this.subText,
    required this.updatedAt,
    required this.priceWithCoin,
  });

  factory CheapestProduct.fromJson(Map<String, dynamic> json) {
    return CheapestProduct(
      active: json['active'] ?? false,
      image: json['image'] ?? '',
      marketPrice: (json['market_price'] as num?)?.toDouble() ?? 0.0, // Safe conversion
      maxWeight: (json['max_weight'] as num?)?.toDouble() ?? 0.0, // Safe conversion
      maxWeightUnit: json['max_weight_unit'] ?? '',
      piece: json['piece'],
      minWeight: (json['min_weight'] as num?)?.toDouble() ?? 0.0, // Safe conversion
      name: json['name'] ?? '',
      offer: json['offer'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0, // Safe conversion
      productId: json['product_id'] ?? '',
      subText: json['sub_text'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      priceWithCoin: (json['price_with_coin'] as num?)?.toDouble(), // Safe conversion
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'active': active,
      'image': image,
      'market_price': marketPrice,
      'max_weight': maxWeight,
      'min_weight': minWeight,
      'name': name,
      'piece': piece,
      'offer': offer,
      'price': price,
      'product_id': productId,
      'sub_text': subText,
      'updated_at': updatedAt,
      'price_with_coin': priceWithCoin,
    };
  }
}

// class CheapestProduct {
//   final bool active;
//   final String image;
//   final double marketPrice;
//   final double maxWeight;
//   final String maxWeightUnit;
//   final double minWeight;
//   final String name;
//   final String offer;
//   final double price;
//   final dynamic piece;
//   final String productId;
//   final String subText;
//   final String updatedAt;
//   final double? priceWithCoin;
//
//   CheapestProduct({
//     required this.active,
//     required this.image,
//     required this.piece,
//     required this.marketPrice,
//     required this.maxWeight,
//     required this.maxWeightUnit,
//     required this.minWeight,
//     required this.name,
//     required this.offer,
//     required this.price,
//     required this.productId,
//     required this.subText,
//     required this.updatedAt,
//     required this.priceWithCoin,
//   });
//
//   factory CheapestProduct.fromJson(Map<String, dynamic> json) {
//     return CheapestProduct(
//       active: json['active'] ?? false,
//       image: json['image'] ?? '',
//       marketPrice: json['market_price'].toDouble(),
//       maxWeight: json['max_weight'].toDouble(),
//       maxWeightUnit: json['max_weight_unit'],
//       piece: json['piece'],
//       minWeight: json['min_weight'].toDouble(),
//       name: json['name'] ?? '',
//       offer: json['offer'] ?? '',
//       price: json['price'].toDouble(),
//       productId: json['product_id'] ?? '',
//       subText: json['sub_text'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       priceWithCoin: json['price_with_coin'] ?? '',
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'active': active,
//       'image': image,
//       'market_price': marketPrice,
//       'max_weight': maxWeight,
//       'min_weight': minWeight,
//       'name': name,
//       'piece': piece,
//       'offer': offer,
//       'price': price,
//       'product_id': productId,
//       'sub_text': subText,
//       'updated_at': updatedAt,
//       'price_with_coin': priceWithCoin,
//     };
//   }
// }

class DailyBanner {
  int? state;
  String? text;
  String? action;
  String? colorCode;
  String? subtext1;

  DailyBanner(
      {this.state, this.text, this.action, this.colorCode, this.subtext1});

  DailyBanner.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    text = json['text'];
    action = json['action'];
    colorCode = json['color_code'];
    subtext1 = json['subtext1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['text'] = this.text;
    data['action'] = this.action;
    data['color_code'] = this.colorCode;
    data['subtext1'] = this.subtext1;
    return data;
  }
}

class OnboardingBanner {
  String? action;
  String? imageUrl;

  OnboardingBanner({this.action, this.imageUrl});

  OnboardingBanner.fromJson(Map<String, dynamic> json) {
    action = json['action'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['action'] = this.action;
    data['image_url'] = this.imageUrl;
    return data;
  }
}

class ProductCategories {
  String? message;
  String? title;
  String? image;

  ProductCategories({this.message, this.title, this.image});

  ProductCategories.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    title = json['title'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['title'] = this.title;
    data['image'] = this.image;
    return data;
  }
}

class StaticSteps {
  String? body;
  int? step;
  String? title;

  StaticSteps({this.body, this.step, this.title});

  StaticSteps.fromJson(Map<String, dynamic> json) {
    body = json['body'];
    step = json['step'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['body'] = this.body;
    data['step'] = this.step;
    data['title'] = this.title;
    return data;
  }
}

class Testimony {
  String? image;

  Testimony({this.image});

  Testimony.fromJson(Map<String, dynamic> json) {
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['image'] = this.image;
    return data;
  }
}

class ProductSections {
  String? title;
  List<Products>? products;
  String? orientation;
  String? subTitle;

  ProductSections({this.title, this.products, this.orientation, this.subTitle});

  ProductSections.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
    orientation = json['orientation'];
    subTitle = json['sub_title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    data['orientation'] = this.orientation;
    data['sub_title'] = this.subTitle;
    return data;
  }
}
class Products {
  bool? active;
  String? name;
  String? image;
  String? updatedAt;
  String? productId;
  double? maxWeight;
  double? minWeight;
  double? price;
  int? piece;
  double? marketPrice;
  String? offer;
  String? maxWeightUnit;
  String? minWeightUnit;
  String? subText;
  double? priceWithCoin;

  Products({
    this.active,
    this.name,
    this.image,
    this.updatedAt,
    this.productId,
    this.maxWeight,
    this.minWeight,
    this.price,
    this.piece,
    this.marketPrice,
    this.offer,
    this.maxWeightUnit,
    this.minWeightUnit,
    this.subText,
    this.priceWithCoin,
  });

  Products.fromJson(Map<String, dynamic> json) {
    active = json['active'];
    name = json['name'];
    image = json['image'];
    updatedAt = json['updated_at'];
    productId = json['product_id'];
    maxWeight = (json['max_weight'] as num?)?.toDouble(); // Safe conversion
    minWeight = (json['min_weight'] as num?)?.toDouble(); // Safe conversion
    price = (json['price'] as num?)?.toDouble(); // Safe conversion
    piece = json['piece'];
    marketPrice = (json['market_price'] as num?)?.toDouble(); // Safe conversion
    offer = json['offer'];
    maxWeightUnit = json['max_weight_unit'];
    minWeightUnit = json['min_weight_unit'];
    subText = json['sub_text'];
    priceWithCoin = (json['price_with_coin'] as num?)?.toDouble(); // Safe conversion
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['active'] = this.active;
    data['name'] = this.name;
    data['image'] = this.image;
    data['updated_at'] = this.updatedAt;
    data['product_id'] = this.productId;
    data['max_weight'] = this.maxWeight;
    data['min_weight'] = this.minWeight;
    data['price'] = this.price;
    data['piece'] = this.piece;
    data['market_price'] = this.marketPrice;
    data['offer'] = this.offer;
    data['max_weight_unit'] = this.maxWeightUnit;
    data['min_weight_unit'] = this.minWeightUnit;
    data['sub_text'] = this.subText;
    data['price_with_coin'] = this.priceWithCoin;
    return data;
  }
}
// class Products {
//   bool? active;
//   String? name;
//   String? image;
//   String? updatedAt;
//   String? productId;
//   double? maxWeight;
//   double? minWeight;
//   double? price;
//   int? piece;
//   double? marketPrice;
//   String? offer;
//   String? maxWeightUnit;
//   String? minWeightUnit;
//   String? subText;
//   double? priceWithCoin;
//
//   Products(
//       {this.active,
//         this.name,
//         this.image,
//         this.updatedAt,
//         this.productId,
//         this.maxWeight,
//         this.minWeight,
//         this.price,
//         this.piece,
//         this.marketPrice,
//         this.offer,
//         this.maxWeightUnit,
//         this.minWeightUnit,
//         this.subText,
//         this.priceWithCoin});
//
//   Products.fromJson(Map<String, dynamic> json) {
//     active = json['active'];
//     name = json['name'];
//     image = json['image'];
//     updatedAt = json['updated_at'];
//     productId = json['product_id'];
//     maxWeight = json['max_weight'];
//     minWeight = json['min_weight'];
//     price = json['price'];
//     piece = json['piece'];
//     marketPrice = json['market_price'];
//     offer = json['offer'];
//     maxWeightUnit = json['max_weight_unit'];
//     minWeightUnit = json['min_weight_unit'];
//     subText = json['sub_text'];
//     priceWithCoin = json['price_with_coin'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['active'] = this.active;
//     data['name'] = this.name;
//     data['image'] = this.image;
//     data['updated_at'] = this.updatedAt;
//     data['product_id'] = this.productId;
//     data['max_weight'] = this.maxWeight;
//     data['min_weight'] = this.minWeight;
//     data['price'] = this.price;
//     data['piece'] = this.piece;
//     data['market_price'] = this.marketPrice;
//     data['offer'] = this.offer;
//     data['max_weight_unit'] = this.maxWeightUnit;
//     data['min_weight_unit'] = this.minWeightUnit;
//     data['sub_text'] = this.subText;
//     data['price_with_coin'] = this.priceWithCoin;
//     return data;
//   }
// }

class MiddleBanner {
  String? action;
  String? imageUrl;

  MiddleBanner({this.action, this.imageUrl});

  MiddleBanner.fromJson(Map<String, dynamic> json) {
    action = json['action'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['action'] = this.action;
    data['image_url'] = this.imageUrl;
    return data;
  }
}

class RecipeOfTheDay {
  String? action;
  String? videoUrl;

  RecipeOfTheDay({this.action, this.videoUrl});

  RecipeOfTheDay.fromJson(Map<String, dynamic> json) {
    action = json['action'];
    videoUrl = json['video_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['action'] = this.action;
    data['video_url'] = this.videoUrl;
    return data;
  }
}