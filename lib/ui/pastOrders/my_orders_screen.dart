
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:bakulfresh/ui/pastOrders/my_orders_card.dart';
import 'package:bakulfresh/ui/profile/active_membership_card.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vertical_tabs_flutter/vertical_tabs.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart';
import '../../model/pastOrder/my_order_response.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import 'my_order_cubit.dart';

class PastOrdersScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _PastOrdersScreen();
}

class _PastOrdersScreen extends State<PastOrdersScreen> {

  final bloc = getIt<MyOrderCubit>();
  Membership? membership;
  Object? somethingChanged;

  @override
  void initState() {
    super.initState();
    somethingChanged = null;
    setup();
    bloc.getMyOrder();
  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
        child: BlocProvider<MyOrderCubit>.value(
            value: getIt<MyOrderCubit>(),
            child: Scaffold(
              appBar: Common.getCommonAppBar(),
              body: BlocBuilder<MyOrderCubit, MyOrderState>(
                  builder: (context, state) {
                    if(state is InitialState){
                      bloc.getMyOrder();
                    } else if(state is SuccessMyOrder){
                      return Container(
                        color: AppColors.white,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20),
                            Row(children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back),
                                color: Colors.black,
                                onPressed: () {
                                  Navigator.pop(context, somethingChanged = true);
                                },
                              ),
                              const Text(Constants.myorders,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      fontSize: Fontsize.heading1,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.bold)),
                            ]),
                            Expanded(
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Visibility(
                                        visible: membership?.status == Constants.active,
                                        child: Container(
                                          child: activeMembershipCard(membership),
                                        ),
                                      ),
                                      getPastOrderList(state.myOrderResponse)
                                    ],
                                  ),
                                )
                            ),
                          ],
                        ),
                      );
                    } else if(state is SuccessCancelMyOrder){
                      somethingChanged = true;
                      bloc.emitInitial();
                    }
                    return Container();
                  }
              ),
            )
        ),
        onWillPop: () async {
          Navigator.pop(context, somethingChanged == true);
          return true;
        }
    );
  }


  getPastOrderList(MyOrderResponse? myOrderResponse) {
    var item = myOrderResponse?.data;
    if(item == null || item.isEmpty){
      //return const Center(child: Text("no items found in cart"),);
      return emptyScreen();
    } else {
      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: myOrderResponse?.data?.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              /*setState(() {
              selectedIndex = index;
            });*/
            },
            child: PastOrdersCard(
              orderData: myOrderResponse?.data?[index],
              cancelOrder: (OrderData? value) {
                if(value?.orderId!=null) {
                  bloc.cancelMyOrder(value!.orderId.toString());
                } else {
                  Common.showToast("order id not found");
                }
              }),
          );
        },
      );
    }
  }

  activeMembershipCard(Membership? membership){
    return ActiveMembershipCard(membership: membership);
  }

  setup() async {
    membership = await getMembership();
  }

  getMembership() async {
    var membership = await getIt<SharedPref>().getMembership();
    return membership;
  }


  emptyScreen(){
    return Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Align(
          alignment: Alignment.center,
          child:  Column(
            children: [
              SizedBox(height: 100,),
              Image.asset('assets/images/ic_past_order_empty.png', width: 70,),
              SizedBox(height: 20,),
              const Text(Constants.youHaveNotPlacedAny,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      color: AppColors.grey,
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.normal)),
              SizedBox(height: 20,),
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(40)),
                  color: AppColors.main,
                ),
                child: InkWell(
                  child: const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(Constants.orderNow,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColors.white,
                            fontSize: Fontsize.normal1,
                            fontFamily: 'Ubuntu',
                            fontWeight: FontWeight.normal)),
                  ),
                  onTap: (){
                    //Navigator.pop(context);
                    WidgetsBinding.instance.addPostFrameCallback((_) =>
                      Navigator.pushNamedAndRemoveUntil(context, Routes.mainScreen, (route) => false));
                  },
                ),
              )
            ],
          ),
        )
    );
  }



}
