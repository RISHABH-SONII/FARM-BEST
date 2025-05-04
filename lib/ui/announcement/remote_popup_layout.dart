
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../model/supplyChain/cart_list_response.dart';
import '../../../model/supplyChain/promotion_request.dart';
import '../../../utils/common.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../utils/VideoPlayerService.dart';
import '../../utils/generic_button_white.dart';


class RemotePopup extends StatefulWidget{
  final String? heading;
  final String? image;
  final String? video;
  final String? message;
  const RemotePopup({
    super.key,
    required this.message, this.heading, this.image, this.video
  });

  @override
  State<StatefulWidget> createState() => _RemotePopup();
}

class _RemotePopup extends State<RemotePopup>{

  @override
  Widget build(BuildContext context) {

    return Wrap(
        children: [
          Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const SizedBox(height: 20,),
                    Text( widget.heading??"",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: Fontsize.heading1,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 15,),
                    Text( widget.message??"",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          decoration: TextDecoration.none,
                          color: AppColors.grey,
                          fontSize: Fontsize.normal,
                          fontFamily: 'Ubuntu',
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(height: 15,),
                    Visibility(
                      visible: widget.image?.isNotEmpty == true,
                        child: CachedNetworkImage(
                          width: double.infinity,
                          imageUrl: widget.image??"",
                          placeholder: (context, url) =>
                          const Center(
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
                    ),
                    Visibility(
                      visible: widget.video?.isNotEmpty == true,
                      child: Video(),
                    ),
                    const SizedBox(height: 15,),
                    GenericButtonWhite(
                      text: Constants.OkGotIt,
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      width: null,
                    ),
                    const SizedBox(height: 55,),
                  ],
                ),
              )
          ),
        ]
    );
  }

  Video(){
    return VideoPlayerService(widget.video);
        /*.getInstance()
        .play(widget.video);*/
  }

}
