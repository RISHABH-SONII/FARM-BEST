
import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../utils/AudioPlayerService.dart';
import '../../../utils/common.dart';
import '../../../utils/constants.dart';
import '../../../utils/font_size.dart';
import '../../../utils/mixpanel_controller.dart';


class TimelineLayout extends StatefulWidget{
  final MembershipOffer? membershipOffer;
  final VoidCallback onTimelineClick;
  final VoidCallback onAudioClick;
  const TimelineLayout({super.key, required this.membershipOffer, required this.onTimelineClick, required this.onAudioClick});

  @override
  State<StatefulWidget> createState() => _TimelineLayout();
}

class _TimelineLayout extends State<TimelineLayout>{

  var show = false;

  @override
  Widget build(BuildContext context) {

    return InkWell(
      child: Container(
        child: SafeArea(
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        child: Center(
                          child: Image.asset(
                            'assets/images/ic_audio_icon.png',
                            width: 30,
                            height: 30,
                          ),
                        ),
                        onTap: (){
                          MixpanelController().timeline_speaker();
                          widget.onAudioClick();
                        },
                      ),
                      const SizedBox(width: 5,),
                      Expanded(
                          child: InkWell(
                            child: const Text( Constants.exclusiveBenefit,
                              style: TextStyle(
                                  color: AppColors.main,
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w800),
                            ),
                            onTap: (){
                              MixpanelController().timeline_speaker();
                              widget.onAudioClick();
                            },
                          )
                      ),
                      InkWell(
                        onTap: (){
                          setState(() {
                            MixpanelController().timeline_viewmore();
                            show = !show;
                          });
                        },
                        child: Row(
                          children: [
                            Text( show ? Constants.viewless : Constants.viewmore,
                              style: const TextStyle(
                                  color: AppColors.main,
                                  fontSize: Fontsize.normal1,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w500),
                            ),
                            SizedBox(width: 5,),
                            Center(
                              child: Image.asset(
                                'assets/images/ic_viewmore_forward.png',
                                width: 10,
                                height: 10,
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10,),
                  Row(
                    children: [
                      Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text( widget.membershipOffer?.headerText??"",
                                style: const TextStyle(
                                    color: AppColors.grey,
                                    fontSize: Fontsize.normal1_1,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 5,),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.orange, width: 1.0),
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                                child: LinearProgressIndicator(
                                  minHeight: 10,
                                  value: (widget.membershipOffer?.current??0)/100.toDouble(),
                                  backgroundColor: Colors.transparent,
                                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.green),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: percentage("0",
                                          Alignment.centerLeft)
                                  ),
                                  Expanded(
                                      child: percentage(
                                          widget.membershipOffer?.milestone?[0].offer.toString()??"",
                                          Alignment.center
                                      )
                                  ),
                                  Expanded(
                                      child: percentage(
                                          widget.membershipOffer?.milestone?[1].offer.toString()??"",
                                          Alignment.centerRight
                                      )
                                  )
                                ],
                              ),
                              Visibility(
                                  visible: show,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                              child: details(
                                                Alignment.topLeft,
                                                MainAxisAlignment.start,
                                                TextAlign.start,
                                                widget.membershipOffer?.saving?.active,
                                                widget.membershipOffer?.saving?.text.toString()??"",
                                                widget.membershipOffer?.saving?.value.toString()??"",
                                              )
                                          ),
                                          Expanded(
                                              child: details(
                                                Alignment.topCenter,
                                                MainAxisAlignment.center,
                                                TextAlign.center,
                                                widget.membershipOffer?.milestone?[0].active,
                                                widget.membershipOffer?.milestone?[0].text.toString()??"",
                                                widget.membershipOffer?.milestone?[0].value.toString()??"",
                                              )
                                          ),
                                          Expanded(
                                              child: details(
                                                Alignment.topRight,
                                                MainAxisAlignment.end,
                                                TextAlign.end,
                                                widget.membershipOffer?.milestone?[1].active,
                                                widget.membershipOffer?.milestone?[1].text.toString()??"",
                                                widget.membershipOffer?.milestone?[1].value.toString()??"",
                                              )
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Align(
                                        alignment: Alignment.center,
                                        child: Text( widget.membershipOffer?.footerText??"",
                                          style: const TextStyle(
                                              color: AppColors.main,
                                              fontSize: Fontsize.normal2,
                                              fontFamily: 'Ubuntu',
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                            ],
                          )
                      )
                    ],
                  ),
                ],
              ),
            )
        ),
      ),
      onTap: (){
        if(widget.membershipOffer?.milestone?[0].active == true
            || widget.membershipOffer?.milestone?[1].active == true){
          widget.onTimelineClick();
        }
      },
    );
  }

  percentage(String percentage, Alignment alignment){
    return Align(
      alignment: alignment,
      child: Text( percentage,
        style: const TextStyle(
            color: AppColors.grey,
            fontSize: Fontsize.normal1_1,
            fontFamily: 'Ubuntu',
            fontWeight: FontWeight.w500),
      ),
    );
  }

  details(
      Alignment alignment,
      MainAxisAlignment mainAxisAlignment,
      TextAlign textAlign,
      bool? active,
      String text,
      String value
      ){
    return Column(
      children: [
        const SizedBox(height: 20,),
        Align(
          alignment: alignment,
          child: Row(
            mainAxisAlignment: mainAxisAlignment,
            children: [
              Image.asset( active == true ? 'assets/images/ic_done_green.png': 'assets/images/ic_done_grey.png',
                width: 15,
                height: 15,
              ),
              const SizedBox(width: 5,),
              Flexible(
                  child: Text( value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: AppColors.grey,
                        fontSize: Fontsize.normal1_1,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.w500),
                  )
              )
            ],
          ),
        ),
        const SizedBox(height: 10,),
        Align(
          alignment: alignment,
          child: Text( text,
            textAlign: textAlign,
            style: const TextStyle(
                color: AppColors.grey,
                fontSize: Fontsize.normal2,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.w500),
          ),
        )
      ],
    );
  }

}
