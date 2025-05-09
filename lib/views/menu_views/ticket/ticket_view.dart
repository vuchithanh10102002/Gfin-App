import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/menu_views/ticket/ticket_tabs/kho_ticket.dart';
import 'package:gfin/views/menu_views/ticket/ticket_tabs/quaythuong.dart';
import 'dart:math' as math;

import '../../../../utils/colorApp.dart';


class TicketView extends StatefulWidget {
  const TicketView({super.key});

  @override
  _TicketViewState createState() => _TicketViewState();
}

class _TicketViewState extends State<TicketView> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Ticket',
          style: TextStyle(
            color: ColorApp.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: SvgPicture.asset('assets/icons/back.svg'),
          ),
        ),
        actions: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                '5',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.25
                )
              ),
              SizedBox(width: 4),
              SvgPicture.asset('assets/icons/ticket_2.svg'),
              SizedBox(width: 15),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            DefaultTabController(
              length: 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TabBar(
                    onTap: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    padding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.zero,
                    isScrollable: false,
                    indicatorColor: ColorApp.main,
                    labelColor: ColorApp.main,
                    dividerColor: ColorApp.colorBlue3,
                    unselectedLabelColor: ColorApp.textGrey2,
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabs: const [
                      Tab(
                        height: 44,
                        child: Text('Kho ticket',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                      ),
                      Tab(
                        height: 44,
                        child: Text('Quay thưởng',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            Container(
              width: double.infinity,
              height: 2,
              color: ColorApp.colorBlue3,
            ),
            Visibility(
                visible: _currentIndex == 0 ? true : false,
                child: KhoTicket()
            ),
            Visibility(
                visible: _currentIndex == 1 ? true : false,
                child: Quaythuong()
            )
          ],
        ),
      ),
    );
  }
}