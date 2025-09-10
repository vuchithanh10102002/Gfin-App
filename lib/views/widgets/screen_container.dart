import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/widgets/button_primary.dart';

import '../../utils/colorApp.dart';

class ScreenContainer extends StatelessWidget {
  const ScreenContainer({
    this.title,
    this.action,
    required this.widget,
    this.button_title,
    this.button_color,
    this.event,
    this.padding = 15,
    this.bg_color = Colors.transparent,
    this.content_color = Colors.transparent,
    this.gradient = false
  });

  final String? title;
  final List<Widget>? action;
  final Widget widget;
  final String? button_title;
  final Color? button_color;
  final Color? bg_color;
  final Color? content_color;
  final void Function()? event;
  final double padding;
  final bool gradient;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: title != null ? const AssetImage('assets/images/background_2.png') : const AssetImage('assets/images/background.png'),
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomCenter
                ),
              ),
              child:
              title != null ?
              Scaffold(
                backgroundColor: bg_color,
                appBar: AppBar(
                  scrolledUnderElevation: 0,
                  centerTitle: true,
                  backgroundColor: Colors.transparent,
                  title: Text(
                    title ?? '',
                    style: const TextStyle(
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
                  actions: action,
                ),
                body:
                SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    decoration: BoxDecoration(
                      gradient: gradient ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFE7F4EF),
                          Color(0xFFDBDEF8),
                          Color(0xFFFBFBFC),
                        ],
                        stops: [0.12, 0.52, 0.97],
                      ) : null,
                      color: gradient ? null : content_color,
                    ),
                    child: widget,
                  ),
                ),
              )
                  :
              Scaffold(
                backgroundColor: bg_color,
                body: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      gradient: gradient ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFE7F4EF),
                          Color(0xFFDBDEF8),
                          Color(0xFFFBFBFC),
                        ],
                        stops: [0.12, 0.52, 0.97],
                      ) : null,
                      color: gradient ? null : content_color,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 64),
                        Center(
                          child: SvgPicture.asset(
                            'assets/icons/logo.svg',
                            width: 160,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 26),
                        widget
                      ],
                    ),
                  ),
                ),
              ),
            ),

            if(button_title != null)
              Positioned(
                  bottom: 0,
                  right: 15,
                  left: 15,
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 29),
                    child: ButtonPrimary(
                        title: button_title ?? '',
                        background: button_color ?? ColorApp.main,
                        event: event, radius: 12
                    ),
                  )
              )
          ],
        )
    );
  }
}