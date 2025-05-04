import 'dart:convert';

import 'package:bakulfresh/ui/termsAndCondition/terms_condition_cubit.dart';
import 'package:bakulfresh/ui/termsAndCondition/terms_condition_state.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../di/di_module.dart';
import '../../model/terms/terms_cond_response.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/generic_button_white.dart';

class TermsAndConditionLayout extends StatefulWidget {
  final String title;
  const TermsAndConditionLayout({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _TermsAndCondition();
}

class _TermsAndCondition extends State<TermsAndConditionLayout> {
  final bloc = getIt<TermsConditionCubit>();

  @override
  void initState() {
    super.initState();
    if(widget.title == Constants.termsAndCondition) {
      bloc.getTerms();
    } else {
      bloc.getPrivacy();
    }
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          appBar: Common.getCommonAppBar(),
          body: Padding(
              padding: mediaQueryData.viewInsets,
              child: Container(
                  color: Colors.white,
                  constraints: const BoxConstraints(minHeight: double.infinity
                  ),
                  child: BlocProvider<TermsConditionCubit>.value(
                      value: getIt<TermsConditionCubit>(),
                      child: Container(
                          child: BlocBuilder<TermsConditionCubit, TermsConditionState>(
                              builder: (context, state) {
                                if (state is SuccessTerms) {
                                  if(widget.title == Constants.termsAndCondition) {
                                    return loadContainer(
                                        state.termsAndCondResponse);
                                  }
                                } else if(state is SuccessPrivacy) {
                                  if(widget.title == Constants.privacyPolicy) {
                                    return loadContainer(state.termsAndCondResponse);
                                  }
                                }
                                return Container();
                              }
                          )
                      )
                  )
              )
          ),
        ),
      ),
    );
  }

  loadContainer(TermsAndCondResponse termsAndCondResponse){
    return Container(
        padding: EdgeInsets.all(10.0),
        child: Column(
            children: [
              const SizedBox(height: 20),
              ListTile(
                title: Text(
                    widget.title,
                    style: const TextStyle(
                        fontSize: Fontsize.heading,
                        fontFamily: 'Ubuntu',
                        fontWeight: FontWeight.normal)),
              ),
              Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      const SizedBox( height: 20),
                      SizedBox(width: 10, height: 15),
                      SingleChildScrollView(
                        child: Container(
                            height: MediaQuery.of(context).size.height,
                            child: WebView(
                              javascriptMode: JavascriptMode.unrestricted,
                              initialUrl: Uri
                                  .dataFromString(
                                  termsAndCondResponse.data.toString(),
                                  mimeType: 'text/html',
                                  encoding: Encoding.getByName('utf-8')
                              ).toString(),
                              gestureRecognizers: Set()
                                ..add(Factory<VerticalDragGestureRecognizer>(() => VerticalDragGestureRecognizer())),
                            )
                        ),
                      ),
                    ],
                  )
              ),
              const SizedBox(height: 10),
              GenericButtonWhite(
                text: Constants.close,
                onPressed: () {
                  Navigator.pop(context);
                },
                width: null,
              ),
              const SizedBox( height: 10),
            ]
        )
    );
  }
}


class TermsAndConditionParams {
  final String title;

  TermsAndConditionParams({required this.title});
}