
import 'package:bakulfresh/model/packages/packages_response.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:bakulfresh/utils/constants.dart';
import 'package:bakulfresh/utils/font_size.dart';
import 'package:bakulfresh/utils/generic_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/di_module.dart';
import '../../model/buildings/buildings_response.dart';
import '../../utils/mixpanel_controller.dart';
import '../../utils/shared_pref.dart';
import 'address_cubit.dart';

class BuildingListLayout extends StatefulWidget{
  final Plans? packagesData;
  final String? phoneNumber;
  final String? selectedArea;
  final AddressState? addressState;
  final ValueChanged<BuildingData>? buildingData;
  const BuildingListLayout({super.key, this.addressState,this.selectedArea, this.buildingData, this.packagesData, this.phoneNumber});
  @override
  State<StatefulWidget> createState() => _BuildingListLayout();
}

class _BuildingListLayout extends State<BuildingListLayout>{

  var bloc = getIt<AddressCubit>();
  //SuccessBuildingList? successBuildingList;
  SuccessBuildingList? successBuildingList;

  final TextEditingController _controller = TextEditingController();
  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
    bloc.getBuildingList(_controller.text);

  }

  void _onTextChanged() {
    bloc.getBuildingList(_controller.text);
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
          if(state is SuccessBuildingList){
            successBuildingList = state;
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
                          const Text(Constants.selectYourBuilding,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: Fontsize.normal,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(width: 10, height: 15),
                          //widget.addressState
                          listBuildings(),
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

  listBuildings() {
    print("successBuildingList   ${successBuildingList}");
    if(successBuildingList!=null &&  successBuildingList is SuccessBuildingList) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.65,
        decoration: Common.getBoxDecoration(
            AppColors.white, 20.0, AppColors.greyLight2),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView.builder(
              itemCount: successBuildingList?.buildingsResponse.data!.length,
              itemBuilder: (context, index) {
                BuildingData? data = successBuildingList?.buildingsResponse.data![index];
                return InkWell(
                  onTap: () {
                    Common.closeKeyboard();
                    MixpanelController().building_selected(data?.name??"");
                    setState(() {
                      Navigator.pop(context);
                      if (widget.buildingData != null) {
                        widget.buildingData!(
                            BuildingData(
                              id: data?.id,
                              name: data?.name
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
                                  data?.address ?? "-",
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
    }
    else{
      return Container();
    }
  }

}
