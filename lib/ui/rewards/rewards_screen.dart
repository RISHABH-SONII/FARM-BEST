import 'package:bakulfresh/model/membershipHistory/membership_history_response.dart';
import 'package:bakulfresh/ui/home/home_cubit.dart';
import 'package:bakulfresh/ui/home/home_state.dart';
import 'package:bakulfresh/ui/pastOrders/my_order_state.dart';
import 'package:bakulfresh/ui/pastOrders/my_orders_card.dart';
import 'package:bakulfresh/ui/profile/active_membership_card.dart';
import 'package:bakulfresh/ui/wallet/wallet_state.dart';
import 'package:bakulfresh/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vertical_tabs_flutter/vertical_tabs.dart';

import '../../di/di_module.dart';
import '../../model/home/home_response.dart';
import '../../model/home/rewards_response.dart';
import '../../model/pastOrder/my_order_response.dart';
import '../../utils/common.dart';
import '../../utils/constants.dart';
import '../../utils/font_size.dart';
import '../../utils/routes.dart';
import '../../utils/shared_pref.dart';
import '../pastOrders/my_order_cubit.dart';
import '../wallet/wallet_cubit.dart';
import 'rewards_card.dart';

class RewardsScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _RewardsScreen();
}

class _RewardsScreen extends State<RewardsScreen> {
  final bloc = getIt<WalletCubit>();
  Object? somethingChanged;

  @override
  void initState() {
    super.initState();
    bloc.getRewards();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WalletCubit>.value(
        value: getIt<WalletCubit>(),
        child: Scaffold(
          appBar: Common.getCommonAppBar(),
          body:
              BlocBuilder<WalletCubit, WalletState>(builder: (context, state) {
            if (state is SuccessReward) {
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
                          Navigator.pop(context);
                        },
                      ),
                      const Text(Constants.rewardCoins,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/ic_home_coins.png',
                                width: 30,
                                height: 30,
                                fit: BoxFit.cover,
                              ),
                              Text(
                                  "${state.rewardsResponse.data?.coin?.balance ?? 0}",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      fontSize: Fontsize.large,
                                      color: AppColors.main,
                                      fontFamily: 'Ubuntu',
                                      fontWeight: FontWeight.bold))
                            ],
                          ),
                          Text(Constants.availableBalance,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontSize: Fontsize.normal,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          Text(
                              "Valid till ${Common.getTimeFromTimestamp(state.rewardsResponse.data?.coin?.expiresAt)}",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontSize: Fontsize.normal1_1,
                                  color: AppColors.main,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.main,
                                  fontFamily: 'Ubuntu',
                                  fontWeight: FontWeight.normal)),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            child: Container(
                              width: double.infinity,
                              decoration: Common.getBoxDecoration(AppColors.greyLight, 10.0, AppColors.greyLight),
                              child: Common.getDottedBox(AppColors.main, 10.0, AppColors.main,
                                Padding(
                                  padding: const EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
                                  child: Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(Constants.usageTerms,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                fontSize: Fontsize.normal1,
                                                fontFamily: 'Ubuntu',
                                                fontWeight: FontWeight.bold)),
                                        terms(state.rewardsResponse.data?.coin?.usage)
                                    ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            /*SvgPicture.asset(
                                        'assets/images/iv_rewards_terms.svg')*/
                          ),
                          rewards(state.rewardsResponse.data?.transactions)
                        ],
                      ),
                    )),
                  ],
                ),
              );
            }
            return Container();
          }),
        ));
  }

  rewards(List<Transaction>? transactions) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: transactions?.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            /*setState(() {
              selectedIndex = index;
            });*/
          },
          child: RewardsCard(transactions?[index]),
        );
      },
    );
    //}
  }

  terms(List<String>? terms) {
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      scrollDirection: Axis.vertical,
      physics: NeverScrollableScrollPhysics(),
      itemCount: terms?.length,
      itemBuilder: (context, index) {
        return Text("${index+1}- ${terms?[index]}",
            style: const TextStyle(
                color: AppColors.black,
                fontSize: Fontsize.normal1_1,
                fontFamily: 'Ubuntu',
                fontWeight: FontWeight.normal)
        );
      },
    );
    //}
  }

  getMembership() async {
    var membership = await getIt<SharedPref>().getMembership();
    return membership;
  }

  emptyScreen() {
    return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Align(
          alignment: Alignment.center,
          child: Column(
            children: [
              SizedBox(
                height: 100,
              ),
              //Image.asset('assets/images/ic_past_order_empty.png', width: 70,),
              SizedBox(
                height: 20,
              ),
              const Text(Constants.noRewardCoins,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      color: AppColors.grey,
                      fontSize: Fontsize.normal1,
                      fontFamily: 'Ubuntu',
                      fontWeight: FontWeight.normal)),
              SizedBox(
                height: 20,
              ),
              /*Container(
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
              )*/
            ],
          ),
        ));
  }
}
