import 'dart:developer';

import 'package:bakulfresh/model/get_areas_response/get_areas_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/di_module.dart';
import '../../model/packages/packages_response.dart';
import '../../utils/app_colors.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/shared_pref.dart';
import 'address_cubit.dart';

class AreaListLayout extends StatefulWidget{
  final Plans? packagesData;
  final String? phoneNumber;
  final AddressState? addressState;
  final ValueChanged<AreaData>? areaData;
  const AreaListLayout({super.key, this.addressState, this.areaData, this.packagesData, this.phoneNumber});
  @override
  State<StatefulWidget> createState() => _AreaListLayout();
}

class _AreaListLayout extends State<AreaListLayout>{

  var bloc = getIt<AddressCubit>();
  //successAreasList? successAreasList;
  SuccessAreasList? successAreasList;

  final TextEditingController _controller = TextEditingController();
  @override
  void initState() {
    super.initState();
    bloc.getAreasList();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    bloc.getAreasList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQueryData = MediaQuery.of(context);

    return BlocProvider<AddressCubit>.value(
      value: getIt<AddressCubit>(),
      child: BlocBuilder<AddressCubit, AddressState>(
          builder: (context, state) {
            if(state is SuccessAreasList){
              successAreasList = state;
            }
            return Container(
              color: AppColors.transparent1,
              child: SafeArea(
                child: Padding(
                  padding: mediaQueryData.viewInsets,
                  child: SingleChildScrollView(
                    child: Container(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height * 0.45,
                        ),
                        padding: new EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(Constants.selectYourArea,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: Fontsize.normal,
                                    fontFamily: 'Ubuntu',
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(width: 10, height: 15),
                            //widget.addressState
                            listAreas(),
                            const SizedBox(width: 10, height: 25),
                            InkWell(
                              child: const Text(Constants.unableToFind,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: Fontsize.normal1_1,
                                      color: AppColors.main,
                                      fontFamily: 'Ubuntu',
                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.normal)),
                              onTap: () async {
                                Common.closeKeyboard();
                                MixpanelController().society_not_found(
                                    widget.packagesData?.title??"",
                                    widget.packagesData?.amount.toString()??"",
                                    widget.phoneNumber??""
                                );
                                var message = await getIt<SharedPref>().getHelpMessageBuildingNotFound();
                                Common.openWhatsApp(
                                    message: message
                                );
                              },
                            ),
                            const SizedBox(width: 10, height: 25),
                          ],
                        )
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }

  listAreas() {
    print("successAreasListsuccessAreasList ${successAreasList}");
    if(successAreasList!=null && successAreasList is SuccessAreasList) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.65,
        decoration: Common.getBoxDecoration(
            AppColors.white, 20.0, AppColors.greyLight2),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView.builder(
              itemCount: successAreasList?.getAreasResponse.data!.length,
              itemBuilder: (context, index) {
                AreaData? data = successAreasList?.getAreasResponse.data![index];
                return InkWell(
                  onTap: () {
                    Common.closeKeyboard();
                    MixpanelController().building_selected(data?.name??"");
                    setState(() {
                      Navigator.pop(context);
                      if (widget.areaData != null) {
                        widget.areaData!(
                            AreaData(
                                id: data!.id,
                                name: data.name
                            )
                        );
                      }
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Image.asset("assets/images/ic_building.png", width: 30,color: AppColors.green,),
                        SizedBox(width: 10,),
                        Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 10),
                                Text(
                                  data?.name ?? "-",
                                  style: const TextStyle(
                                      fontSize: Fontsize.normal,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.normal),
                                ),
                                Text(
                                  data?.name ?? "-",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: Fontsize.normal1_1,
                                      fontFamily: 'Ubuntu',
                                      color: AppColors.grey,
                                      fontWeight: FontWeight.normal),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  height: 1,
                                  color: AppColors.greyLight3,
                                )
                              ],
                            )
                        )
                      ],
                    ),
                  ),
                );
              }
          ),
        ),
      );
    }else{
      return Container();
    }
  }

}
