import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:bakulfresh/enums/base_url_enum.dart';
import 'package:bakulfresh/env/enviroment.dart';
import 'package:bakulfresh/model/upload_image_response.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/ui/feedback/feedback_viewmodel.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/generic_button_white.dart';
import 'package:bakulfresh/utils/kommunicateHelper.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:http_parser/http_parser.dart';

import '../../model/apis/api_response.dart';
import '../../model/pastOrder/my_order_response.dart';
import '../../utils/common.dart';
import '../../utils/font_size.dart';
import '../../utils/shared_pref.dart';
import '../pastOrders/my_orders_card.dart';
import 'feedback_state.dart';

class FeedbackScreen extends StatefulWidget {
  OrderData? orderData;
  OrderFeedback? orderFeedback;
  String? status;
  static String init = "init";
  String done = "done";
  static String showReason = "showReason";
  static String showOptions = "showOptions";
  String happy = "happy";
  String sad = "sad";
  String clicked = "";

  FeedbackScreen(
      {required this.orderFeedback,
      required this.status,
      required this.orderData});

  @override
  State<StatefulWidget> createState() => _FeedbackScreen();
}

class _FeedbackScreen extends State<FeedbackScreen> {
  SadReason? reason;
  String? displayOrderId;
  String? uploadedFileUrl;
  String? productName;

  var _imgFile;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ApiResponse apiResponse = Provider.of<FeedbackViewModel>(context).response;
    switch (apiResponse.data.runtimeType) {
      case FeedbackSuccessState:
        if (widget.clicked == widget.happy) {
          Navigator.pop(context);
        } else {
          setState(() {
            widget.status = widget.done;
          });
          Common.getCustomMessage(
                  getSadTitle(reason) ?? "", displayOrderId.toString())
              .then((value) {
            Common.openWhatsApp(message: value);
            Navigator.pop(context);
          });
          startTimerToClose();
        }
    }
    return Wrap(
      children: [
        Container(
          color: AppColors.transparent1,
          child: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                color: AppColors.greyLight,
              ),
              child: Center(
                  child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    const Text(Constants.welcomeToHelpDesk,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: Fontsize.heading,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.w500)),
                    dynamicview(widget.status)
                  ],
                ),
              )),
            ),
          ),
        )
      ],
    );
  }

  dynamicview(String? status) {
    displayOrderId = widget.orderFeedback?.displayOrderId.toString() ?? "-";
    final sad = widget.orderFeedback?.sad;

    if (status == FeedbackScreen.init) {
      return Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Text(
              "Share your feedback for Order ID : $displayOrderId, which was delivered today ",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.normal)),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                child: Container(
                    padding: EdgeInsets.all(5),
                    child: Image.asset(
                      'assets/images/ic_feedback_up.png',
                      width: 100,
                      height: 100,
                    )),
                onTap: () {
                  //List<String> x = ["34501e50-c5b9-4cd3-8aee-b9aa5dda1bba"];
                  var orderId = widget.orderFeedback?.orderId;
                  if (orderId != null) {
                    widget.clicked = widget.happy;
                    myViewModel?.giveFeedback("happy", [orderId]);
                  } else {
                    Common.showToast("Order id not found");
                  }
                },
              ),
              SizedBox(
                width: 40,
              ),
              InkWell(
                child: Container(
                    padding: EdgeInsets.all(5),
                    child: Image.asset(
                      'assets/images/ic_feedback_down.png',
                      width: 100,
                      height: 100,
                    )),
                onTap: () {
                  var sad = widget.orderFeedback?.sad;
                  if (sad != null) {
                    setState(() {
                      widget.status = FeedbackScreen.showReason;
                    });
                  } else {
                    Common.showToast("Reasons not found");
                  }
                },
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          GenericButtonWhite(
            text: Constants.close,
            onPressed: () {
              Navigator.pop(context);
            },
            width: null,
          ),
        ],
      );
    }
    // - ⁠click of flower category is opening leafy vegetable
    else if (status == FeedbackScreen.showReason) {
      return Column(
        children: [
          SizedBox(
            height: 10,
          ),
          const Text(Constants.sorryForTheInconvenience,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: AppColors.F707986,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.normal)),
          Text("Order ID : $displayOrderId",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: AppColors.grey,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.w500)),
          SizedBox(
            height: 20,
          ),
          Visibility(
              visible: widget.orderData?.status == "delivered" ||
                  widget.orderData?.status == "paid",
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: sad?.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    child: Center(
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.all(5),
                        decoration: Common.getBoxDecoration(
                            AppColors.main.withOpacity(.6),
                            20.0,
                            AppColors.main.withOpacity(.6)),
                        child: Text("${getSadTitle(sad?[index])}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: Fontsize.normal1,
                                fontFamily: 'Ubuntu',
                                color: AppColors.white,
                                fontWeight: FontWeight.w500)),
                      ),
                    ),
                    onTap: () {
                      var orderId = widget.orderFeedback?.orderId;
                      print("ORDER ID ${orderId}");
                      reason = sad?[index];
                      if (orderId != null && sad?[index] != null) {
                        widget.clicked = widget.sad;
                        setState(() {
                          widget.status = FeedbackScreen.showOptions;
                        });
                        //myViewModel?.giveFeedback(sad![index], orderId!);
                      } else {
                        Common.showToast("Order id or reason not found");
                      }
                    },
                  );
                },
              )),
          SizedBox(
            height: 20,
          ),
          Visibility(
            visible: true,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: Common.getBoxDecoration(
                  AppColors.main.withOpacity(.6),
                  32.0,
                  AppColors.main.withOpacity(.6)),
              child: InkWell(
                child: const Text(Constants.notReceivedMyOrderYet,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        // decoration: TextDecoration.underline,
                        // decorationColor: Colors.orange,
                        color: AppColors.white,
                        fontSize: Fontsize.normal1_1,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w600)),
                onTap: () async {
                  // debugPrint("CODE-COMMENTED-->KOMMUNICATE");
                  Common.openWhatsApp(
                      message:
                          "Order ID : ${widget.orderData!.id} Not recieved my order yet");
                  // reason = SadReason.NotDelivered;
                  //await _getCameraPermission(reason!, KommunicateData.create(widget.orderData, null, reason));
                },
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      );
    } else if (status == FeedbackScreen.showOptions) {
      return Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Text(
              "Please select the item in which you have faced the ${getSadTitle(reason)}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: AppColors.F707986,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.normal)),
          Text("Order ID : $displayOrderId",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: AppColors.grey,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.w500)),
          SizedBox(
            height: 20,
          ),
          Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height *
                  0.5, // 80% of screen height
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.orderData?.items?.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        child: Center(
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(10),
                            margin: EdgeInsets.all(5),
                            decoration: Common.getBoxDecoration(
                                AppColors.main.withOpacity(.6),
                                20.0,
                                AppColors.main.withOpacity(.6)),
                            child: Container(
                              child: Row(
                                children: [
                                  CachedNetworkImage(
                                    width: 40,
                                    imageUrl:
                                        widget.orderData?.items?[index].image ??
                                            "",
                                    height: 40,
                                    placeholder: (context, url) => const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.main,
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Image.asset(
                                      'assets/images/place_holder.png',
                                      width: 30,
                                      height: 30,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                    child: Text(
                                        "${widget.orderData?.items?[index].name}",
                                        textAlign: TextAlign.start,
                                        style: const TextStyle(
                                            fontSize: Fontsize.normal1,
                                            fontFamily: 'Ubuntu',
                                            color: AppColors.white,
                                            fontWeight: FontWeight.w500)),
                                  ),
                                  Text(
                                      widget.orderData?.items?[index].status ??
                                          "",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: Fontsize.normal2,
                                          fontFamily: 'Ubuntu',
                                          color: AppColors.white,
                                          // color: (
                                          //     widget.orderData?.items?[index].status == "replaced" ||
                                          //         widget.orderData?.items?[index].status == "returned" ||
                                          //         widget.orderData?.items?[index].status == "refunded" ||
                                          //         widget.orderData?.items?[index].status == "delivered")? AppColors.white:AppColors.main,
                                          fontWeight: FontWeight.w500))
                                ],
                              ),
                            ),
                          ),
                        ),
                        onTap: () async {
                          var orderId = widget.orderFeedback?.orderId;
                          var item = widget.orderData?.items?[index];
                          if (reason != null) {
                            if (item?.status == "paid" ||
                                item?.status == "delivered") {
                              var messagecontent = "";
                              uploadedFileUrl = null;
                              _imgFile = null;
                              setState(() {});
                              var status = await Permission.camera.status;
                              // showModalBottomSheet(
                              //   context: context,
                              //   builder: (context) {
                              //     return StatefulBuilder(
                              //       builder: (context, setState) {
                              //         print("HEIGHT ${MediaQuery.of(context)
                              //             .size
                              //             .height}");
                              //         return Container(
                              //           constraints: BoxConstraints(
                              //             maxHeight: MediaQuery.of(context)
                              //                     .size
                              //                     .height,
                              //             minHeight: MediaQuery.of(context)
                              //                     .size
                              //                     .height*.3,
                              //           ),
                              //           child: Padding(
                              //             padding: const EdgeInsets.all(8.0),
                              //             child: Wrap(
                              //               // crossAxisAlignment:
                              //               //     CrossAxisAlignment.start,
                              //               // mainAxisSize: MainAxisSize.min,
                              //               // mainAxisAlignment: MainAxisAlignment.start,
                              //               children: [
                              //                 const SizedBox(
                              //                   height: 20,
                              //                 ),
                              //                 const Center(
                              //                   child: Text("Last Step",
                              //                       style: TextStyle(
                              //                           fontSize:
                              //                               Fontsize.heading1,
                              //                           fontFamily: 'Ubuntu',
                              //                           fontWeight:
                              //                               FontWeight.w600)),
                              //                 ),
                              //                 const SizedBox(
                              //                   height: 20,
                              //                 ),
                              //                 const Padding(
                              //                   padding: EdgeInsets.symmetric(
                              //                       horizontal: 20),
                              //                   child: Text(
                              //                       Constants
                              //                           .sorryForTheInconvenienceCaused,
                              //                       textAlign:
                              //                           TextAlign.center,
                              //                       style: TextStyle(
                              //                           fontSize:
                              //                               Fontsize.normal1,
                              //                           fontFamily: 'Ubuntu',
                              //                           color: AppColors.grey,
                              //                           fontWeight: FontWeight
                              //                               .normal)),
                              //                 ),
                              //                 const SizedBox(
                              //                   height: 20,
                              //                 ),
                              //
                              //                 _imgFile == null
                              //                     ? const SizedBox.shrink()
                              //                     : Image.file(_imgFile,
                              //                     height: MediaQuery.of(context).size.height * 0.25,
                              //                     width: double.maxFinite),
                              //                 GestureDetector(
                              //                   onTap: () async {
                              //                     setState(() async {
                              //                       if (uploadedFileUrl !=
                              //                           null) {
                              //                         String message = "";
                              //                         message =
                              //                             "Subject: ${getSadTitle(reason)} Order ID: ${widget.orderData!.id}\nI have a ${getSadTitle(reason)} with ${widget.orderData?.items?[index].name} from my order.\nOrder ID: ${widget.orderData!.id}\nImage:  $uploadedFileUrl";
                              //                         //
                              //                         Common.openWhatsApp(
                              //                             message: message);
                              //                         Navigator.pop(context);
                              //                       } else {
                              //                         final ImagePicker
                              //                             picker =
                              //                             ImagePicker();
                              //                         final XFile? img =
                              //                             await picker
                              //                                 .pickImage(
                              //                           source: ImageSource
                              //                               .camera, // alternatively, use ImageSource.gallery
                              //                           maxWidth: 400,
                              //                         );
                              //                         if (img != null) {
                              //                           setState(() {
                              //                             _imgFile =
                              //                                 File(img.path);
                              //                           });
                              //                           await uploadFile();
                              //                           setState(
                              //                               () {}); // Ensure state is updated after upload
                              //                         }
                              //                       }
                              //                       print(
                              //                           'Upload successful! ${uploadedFileUrl}');
                              //                     });
                              //                   },
                              //                   child: Container(
                              //                     height: 50,
                              //                     width: double.infinity,
                              //                     margin:
                              //                         const EdgeInsets.only(left: 10,right: 10,bottom: 30),
                              //                     padding: const EdgeInsets
                              //                         .symmetric(
                              //                         vertical: 10),
                              //                     decoration:
                              //                         Common.getBoxDecoration(
                              //                             AppColors.main
                              //                                 .withOpacity(
                              //                                     .6),
                              //                             32.0,
                              //                             AppColors.main
                              //                                 .withOpacity(
                              //                                     .6)),
                              //                     child: Center(
                              //                       child: Text(
                              //                           uploadedFileUrl ==
                              //                                   null
                              //                               ? "Add Photo"
                              //                               : "Continue",
                              //                           style: const TextStyle(
                              //                               color: AppColors
                              //                                   .white,
                              //                               fontSize: Fontsize
                              //                                   .normal1_1,
                              //                               fontFamily:
                              //                                   'Ubuntu',
                              //                               fontWeight:
                              //                                   FontWeight
                              //                                       .w600)),
                              //                     ),
                              //                   ),
                              //                 ),
                              //                 const SizedBox(
                              //                   height: 60,
                              //                 )
                              //               ],
                              //             ),
                              //           ),
                              //         );
                              //       },
                              //     );
                              //   },
                              // );
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                constraints: BoxConstraints(
                                  maxHeight: MediaQuery.of(context).size.height*.8,
                                  minHeight: MediaQuery.of(context).size.height * 0.8,
                                ),
                                builder: (context) {
                                  return Container(
                                    height: MediaQuery.of(context).size.height,
                                    child: StatefulBuilder(
                                      builder: (context, setState) {
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            const SizedBox(
                                              height: 20,
                                            ),
                                            const Center(
                                              child: Text("Last Step",
                                                  style: TextStyle(
                                                      fontSize:
                                                          Fontsize.heading1,
                                                      fontFamily: 'Ubuntu',
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ),
                                            const SizedBox(
                                              height: 20,
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 20),
                                              child: Text(
                                                  Constants
                                                      .sorryForTheInconvenienceCaused,
                                                  textAlign:
                                                      TextAlign.center,
                                                  style: TextStyle(
                                                      fontSize:
                                                          Fontsize.normal1,
                                                      fontFamily: 'Ubuntu',
                                                      color: AppColors.grey,
                                                      fontWeight: FontWeight
                                                          .normal)),
                                            ),
                                            const SizedBox(
                                              height: 20,
                                            ),
                                            _imgFile == null
                                                ? const Spacer()
                                                : Image.file(_imgFile,
                                                   height: MediaQuery.of(context).size.height * 0.4,
                                                    width:
                                                        double.maxFinite),
                                            const Spacer(),
                                            GestureDetector(
                                              onTap: () async {
                                                setState(() async {
                                                  if (uploadedFileUrl !=
                                                      null) {
                                                    String message = "";
                                                    message =
                                                        "Subject: ${getSadTitle(reason)} Order ID: ${widget.orderData!.id}\nI have a ${getSadTitle(reason)} with ${widget.orderData?.items?[index].name} from my order.\nOrder ID: ${widget.orderData!.id}\nImage:  $uploadedFileUrl";
                                                    Common.openWhatsApp(
                                                        message: message);
                                                    Navigator.pop(context);
                                                  } else {
                                                    final ImagePicker
                                                        picker =
                                                        ImagePicker();
                                                    final XFile? img =
                                                        await picker
                                                            .pickImage(
                                                      source: ImageSource
                                                          .camera, // alternatively, use ImageSource.gallery
                                                      maxWidth: 400,
                                                    );
                                                    if (img != null) {
                                                      setState(() {
                                                        _imgFile =
                                                            File(img.path);
                                                      });
                                                      await uploadFile();
                                                      setState(
                                                          () {}); // Ensure state is updated after upload
                                                    }
                                                  }
                                                  print(
                                                      'Upload successful! ${uploadedFileUrl}');
                                                });
                                              },
                                              child: Container(
                                                height: 50,
                                                width: double.infinity,
                                                margin:
                                                    const EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 30),
                                                padding: const EdgeInsets
                                                    .symmetric(
                                                    vertical: 10),
                                                decoration:
                                                    Common.getBoxDecoration(
                                                        AppColors.main
                                                            .withOpacity(
                                                                .6),
                                                        32.0,
                                                        AppColors.main
                                                            .withOpacity(
                                                                .6)),
                                                child: Center(
                                                  child: Text(
                                                      uploadedFileUrl ==
                                                              null
                                                          ? "Add Photo"
                                                          : "Continue",
                                                      style: TextStyle(
                                                          color: AppColors
                                                              .white,
                                                          fontSize: Fontsize
                                                              .normal1_1,
                                                          fontFamily:
                                                              'Ubuntu',
                                                          fontWeight:
                                                              FontWeight
                                                                  .w600)),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 70,
                                            )
                                          ],
                                        );
                                      },
                                    ),
                                  );
                                },
                              );
                              if (status.isPermanentlyDenied) {}

                              //await _getCameraPermission(reason!, KommunicateData.create(widget.orderData, item, reason));
                            } else if (item?.status == "replaced") {
                              Common.showToast("Item already replaced");
                            } else if (item?.status == "returned") {
                              Common.showToast("Item already returned");
                            } else if (item?.status == "refunded") {
                              Common.showToast("Item already refunded");
                            }
                          } else {
                            Common.showToast("Reason not found");
                          }
                        },
                      );
                    },
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          GenericButtonWhite(
            text: Constants.close,
            onPressed: () {
              Navigator.pop(context);
            },
            width: null,
          ),
          SizedBox(
            height: 20,
          ),
        ],
      );
    } else if (status == widget.done) {
      return const Column(
        children: [
          SizedBox(
            height: 100,
          ),
          Text(Constants.thanksForYourFeedback,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: AppColors.grey,
                  fontSize: Fontsize.normal1,
                  fontFamily: 'Ubuntu',
                  fontWeight: FontWeight.normal)),
          SizedBox(
            height: 100,
          ),
        ],
      );
    }
  }

  FeedbackViewModel? myViewModel = null;
  @override
  void didChangeDependencies() {
    myViewModel = Provider.of<FeedbackViewModel>(context, listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    widget.clicked = "";
    myViewModel?.setInitial();

    super.dispose();
  }

  void startTimerToClose() {
    Timer(Duration(seconds: 1), () {
      Navigator.pop(context);
    });
  }

  uploadFile() async {
    String baseUrl = Environment().config.baseUrl;
    var uri = Uri.parse('${baseUrl}api/upload');

    // Open the file you want to upload
    final getIt = GetIt.instance;

    String token =
        getIt<SharedPref>().verifyOtpResponse?.data.accessToken ?? "";
    String bearerToken = "${Constants.Bearer} $token";
    // Prepare the multipart request
    var request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = bearerToken;
    String fileName =
        _imgFile.uri.pathSegments.last; // Extract filename from path

    // Attach the file to the request
    var fileBytes = await _imgFile.readAsBytes();
    var multipartFile = http.MultipartFile.fromBytes('file', fileBytes,
        filename: fileName, // Make sure to set the correct filename here
        contentType:
            MediaType('image', 'png') // Set correct content type for the file
        );

    request.files.add(multipartFile);

    // Send the request
    var response = await request.send();

    // Handle the response
    if (response.statusCode == 200) {
      var responseBody = await response.stream.bytesToString();
      UploadImageResponse uploadImageResponse =
          UploadImageResponse.fromJson(jsonDecode(responseBody));
      uploadedFileUrl = uploadImageResponse.file_url;
    } else {
      uploadedFileUrl = null;
      print('Upload failed: ${response.statusCode}');
    }
  }
  /* Future<void> _getCameraPermission(SadReason sadReason, KommunicateData k) async {
    if (Platform.isIOS) {
      launch(sadReason, k);
    } else {
      if (await Permission.camera.request().isGranted) {
        launch(sadReason, k);
      } else {
        Common.showToast("Camera permission required");
      }
    }
  }*/

  /*launch(SadReason sadReason, KommunicateData kommunicateData){
    KommunicateHelper().startChat(sadReason, kommunicateData);
    Navigator.pop(context);
    Navigator.pop(context);
  }*/

  getSadTitle(SadReason? sadReason) {
    switch (sadReason) {
      case SadReason.QualityIssue:
        return "Quality Issue";
      case SadReason.WeightIssue:
        return "Weight Issue";
      case SadReason.DifferentItem:
        return "Got Different Item";
      case SadReason.DeliveryLate:
        return "Got Delivery Late";
      case SadReason.ItemMissing:
        return "Item Missing";
      default:
        return null;
    }
  }
}
