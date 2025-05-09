import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import '../../app/routes.dart';
import '../../utils/colorApp.dart';
import 'package:get/get.dart';


class CreateCategory extends StatefulWidget {
  @override
  _CreateCategoryState createState() => _CreateCategoryState();
}

class _CreateCategoryState extends State<CreateCategory> {
  final bool active = true;
  bool isChecked = false;
  bool showMemories = false;

  final GlobalKey _memoriesButtonKey = GlobalKey();
  Offset? _buttonPosition;

  final List<String> items = [
    "Top 1", "Cao nhất", "RSI",
    "RSI", "KLGD bình quân", "Lợi nhuận năm",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFBFDFF),
      child: SafeArea(
        child: Scaffold(
            extendBody: true,
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child:
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                alignment: Alignment.centerLeft,
                                child: IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {
                                      Get.back();
                                    },
                                    icon: SvgPicture.asset(
                                      'assets/icons/back.svg',
                                    )
                                ),
                              )
                            ),
                            SizedBox(
                              height: 34,
                              child: ElevatedButton(
                                  key: _memoriesButtonKey,
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    backgroundColor: ColorApp.textPrimary,
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                  ),
                                  onPressed: () {
                                    final RenderBox renderBox = _memoriesButtonKey.currentContext!.findRenderObject() as RenderBox;
                                    final Offset position = renderBox.localToGlobal(Offset.zero);
                                    setState(() {
                                      _buttonPosition = position;
                                      showMemories = true;
                                    });
                                  },
                                  child: const Text(
                                    'Memories update',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        height: 1.71,
                                        color: Colors.white
                                    ),
                                  )
                              ),
                            ),
                            Expanded(
                              child: Container(
                                  alignment: Alignment.centerRight,
                                  child: SizedBox(
                                    height: 32,
                                    child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          elevation: 0,
                                          shadowColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          backgroundColor: ColorApp.main,
                                          padding: const EdgeInsets.symmetric(horizontal: 16),
                                        ),
                                        onPressed: () {
                                          Get.toNamed(Routes.previewCategory);
                                        },
                                        child: const Text(
                                          'Tiếp theo',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              height: 1.71,
                                              color: Colors.white,
                                              letterSpacing: -0.2
                                          ),
                                        )
                                    ),
                                  ),
                                )
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(top: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Visibility(
                                visible: false,
                                child: Column(
                                  children: [
                                    Image.asset('assets/images/bot.png'),
                                    SizedBox(height: 15.75),
                                    Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Text(
                                          'Chào bạn Chu Quang Anh',
                                          style: TextStyle(
                                              fontSize: 20,
                                              height: 1.6,
                                              color: ColorApp.textGrey2,
                                              fontWeight: FontWeight.w600
                                          ),
                                        ),
                                        Positioned(
                                            top: -8,
                                            right: -15,
                                            child: SvgPicture.asset(
                                              'assets/icons/star-4.svg',
                                            )
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    const Text('Tôi đã sẵn sàng giúp bạn',
                                      style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600,
                                          height: 1.33,
                                          color: ColorApp.main
                                      ),
                                    ),
                                    SizedBox(height: 27),
                                    Image.asset('assets/images/chat_bg.png'),
                                  ],
                                )
                            ),
                            Visibility(
                                visible: true,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.only(bottom: 16),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 40,
                                              height: 40,
                                              padding: EdgeInsets.all(13),
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(30),
                                                  border: Border.all(width: 1, color: ColorApp.borderColor12)
                                              ),
                                              child: SvgPicture.asset(
                                                'assets/icons/user.svg',
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Expanded(
                                                child: Column(
                                                  children: [
                                                    Container(
                                                      padding: EdgeInsets.all(12),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(12),
                                                          border: Border.all(width: 1, color: ColorApp.borderColor12)
                                                      ),
                                                      child: Row(
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                          const Expanded(
                                                            child: Text('Tạo 1 danh mục chứa các mã cổ phiếu top 1 về',
                                                              style: TextStyle(
                                                                  fontSize: 14,
                                                                  fontWeight: FontWeight.w500,
                                                                  height: 1.4
                                                              ),
                                                            ),
                                                          ),
                                                          GestureDetector(
                                                            child: Container(
                                                              child: SvgPicture.asset(
                                                                'assets/icons/edit-3.svg',
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(height: 8),
                                                    Row(
                                                      children: [
                                                        Container(
                                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(8),
                                                              border: Border.all(width: 1, color: ColorApp.borderColor12)
                                                          ),
                                                          child: const Text('Top 1',
                                                            style: TextStyle(
                                                                fontSize: 14,
                                                                letterSpacing: -0.2,
                                                                fontWeight: FontWeight.w600,
                                                                height: 1.71,
                                                                color: ColorApp.textBlue2
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(width: 8),
                                                        Container(
                                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(8),
                                                              border: Border.all(width: 1, color: ColorApp.borderColor12)
                                                          ),
                                                          child: const Text('Cao nhất',
                                                            style: TextStyle(
                                                                fontSize: 14,
                                                                letterSpacing: -0.2,
                                                                fontWeight: FontWeight.w600,
                                                                height: 1.71,
                                                                color: ColorApp.textBlue2
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                )
                                            )
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.only(bottom: 16),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: 40,
                                              height: 40,
                                              padding: EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(30),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Color.fromRGBO(96, 60, 255, 0.48),
                                                    offset: Offset(0, 21),
                                                    blurRadius: 27,
                                                    spreadRadius: -10,
                                                  ),
                                                ],
                                                gradient: const LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    Color(0xFF4A25E1), // #4A25E1
                                                    Color(0xFF7B5AFF), // #7B5AFF
                                                  ],
                                                  stops: [0.263, 0.864],
                                                  transform: GradientRotation(15.46 * (3.14159265359 / 180)),
                                                ),
                                              ),
                                              child: SvgPicture.asset(
                                                'assets/icons/star-5.svg',
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Expanded(
                                              child: Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Column(
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(12),
                                                        decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(14),
                                                            border: Border.all(width: 1, color: ColorApp.borderColor12)
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text('Danh sách gợi ý cho bạn:',
                                                              style: TextStyle(
                                                                  fontSize: 14,
                                                                  fontWeight: FontWeight.w500,
                                                                  height: 1.71
                                                              ),
                                                            ),
                                                            SizedBox(height: 10),
                                                            GestureDetector(
                                                              onTap: () {
                                                                setState(() {
                                                                  isChecked = !isChecked;
                                                                });
                                                              },
                                                              child: Row(
                                                                children: [
                                                                  Image.asset('assets/images/OCB.png', width: 32),
                                                                  SizedBox(width: 12),
                                                                  const Expanded(child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      Text('VCB',
                                                                        style: TextStyle(
                                                                            fontSize: 14,
                                                                            fontWeight: FontWeight.w600,
                                                                            letterSpacing: -0.28
                                                                        ),
                                                                      ),
                                                                      Text('Ngân hàng TMCP Ngoại Thương Việt Nam',
                                                                        style: TextStyle(
                                                                            fontSize: 14,
                                                                            letterSpacing: -0.28,
                                                                            color: ColorApp.textGrey2
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  )),
                                                                  SizedBox(width: 12),
                                                                  Container(
                                                                    width: 16,
                                                                    height: 16,
                                                                    padding: EdgeInsets.all(3),
                                                                    decoration: BoxDecoration(
                                                                        color: isChecked ? ColorApp.colorBlue : ColorApp.backgroundGrey12,
                                                                        borderRadius: BorderRadius.circular(4),
                                                                        border: isChecked ? null : Border.all(width: 1, color: ColorApp.borderColor11)
                                                                    ),
                                                                    child: isChecked ? SvgPicture.asset(
                                                                      'assets/icons/check-1.svg',
                                                                    ) : null,
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(height: 16),
                                                            GestureDetector(
                                                              onTap: () {
                                                                setState(() {
                                                                  isChecked = !isChecked;
                                                                });
                                                              },
                                                              child: Row(
                                                                children: [
                                                                  Image.asset('assets/images/OCB.png', width: 32),
                                                                  SizedBox(width: 12),
                                                                  const Expanded(child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      Text('VCB',
                                                                        style: TextStyle(
                                                                            fontSize: 14,
                                                                            fontWeight: FontWeight.w600,
                                                                            letterSpacing: -0.28
                                                                        ),
                                                                      ),
                                                                      Text('Ngân hàng TMCP Ngoại Thương Việt Nam',
                                                                        style: TextStyle(
                                                                            fontSize: 14,
                                                                            letterSpacing: -0.28,
                                                                            color: ColorApp.textGrey2
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  )),
                                                                  SizedBox(width: 12),
                                                                  Container(
                                                                    width: 16,
                                                                    height: 16,
                                                                    padding: EdgeInsets.all(3),
                                                                    decoration: BoxDecoration(
                                                                        color: isChecked ? ColorApp.colorBlue : ColorApp.backgroundGrey12,
                                                                        borderRadius: BorderRadius.circular(4),
                                                                        border: isChecked ? null : Border.all(width: 1, color: ColorApp.borderColor11)
                                                                    ),
                                                                    child: isChecked ? SvgPicture.asset(
                                                                      'assets/icons/check-1.svg',
                                                                    ) : null,
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(height: 16),
                                                            GestureDetector(
                                                              onTap: () {
                                                                setState(() {
                                                                  isChecked = !isChecked;
                                                                });
                                                              },
                                                              child: Row(
                                                                children: [
                                                                  Image.asset('assets/images/OCB.png', width: 32),
                                                                  SizedBox(width: 12),
                                                                  const Expanded(child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      Text('VCB',
                                                                        style: TextStyle(
                                                                            fontSize: 14,
                                                                            fontWeight: FontWeight.w600,
                                                                            letterSpacing: -0.28
                                                                        ),
                                                                      ),
                                                                      Text('Ngân hàng TMCP Ngoại Thương Việt Nam',
                                                                        style: TextStyle(
                                                                            fontSize: 14,
                                                                            letterSpacing: -0.28,
                                                                            color: ColorApp.textGrey2
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  )),
                                                                  SizedBox(width: 12),
                                                                  Container(
                                                                    width: 16,
                                                                    height: 16,
                                                                    padding: EdgeInsets.all(3),
                                                                    decoration: BoxDecoration(
                                                                        color: isChecked ? ColorApp.colorBlue : ColorApp.backgroundGrey12,
                                                                        borderRadius: BorderRadius.circular(4),
                                                                        border: isChecked ? null : Border.all(width: 1, color: ColorApp.borderColor11)
                                                                    ),
                                                                    child: isChecked ? SvgPicture.asset(
                                                                      'assets/icons/check-1.svg',
                                                                    ) : null,
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(height: 16),
                                                            ButtonPrimary(title: 'Thêm tất cả vào danh mục', event: () {}, background: ColorApp.backgroundPurple, color: ColorApp.main)
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(height: 8),
                                                      Row(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {},
                                                            child: SvgPicture.asset(
                                                              'assets/icons/like.svg',
                                                            ),
                                                          ),
                                                          SizedBox(width: 16),
                                                          GestureDetector(
                                                            onTap: () {},
                                                            child: SvgPicture.asset(
                                                              'assets/icons/dislike.svg',
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  Positioned(
                                                    top: -30,
                                                    right: -10,
                                                    child: Image.asset('assets/images/bot.png', width: 85)
                                                  )
                                                ],
                                              )

                                            )
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 200)
                                    ],
                                  ),
                                )
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  Visibility(
                      visible: showMemories ? true : false,
                      child: Positioned(
                        top: _buttonPosition?.dy != null ? _buttonPosition!.dy + 10 : 0,
                        right: _buttonPosition?.dx ?? 0,
                        child: Container(
                          width: 243,
                          padding: EdgeInsets.fromLTRB(12, 12, 12, 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromRGBO(112, 144, 176, 0.2),
                                offset: Offset(14, 27),
                                blurRadius: 45,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Memories update:',
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.71,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: IconButton(
                                      icon: SvgPicture.asset('assets/icons/icon-x.svg'),
                                      onPressed: () {
                                        setState(() {
                                          showMemories = false;
                                        });
                                      },
                                      padding: EdgeInsets.zero,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: items.map((item) {
                                  return Container(
                                    height: 26,
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    // margin: EdgeInsets.fromLTRB(0, 0, 8, 8),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(width: 1.5, color: ColorApp.borderColor8)
                                    ),
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                          fontSize: 14,
                                          height: 1.71,
                                          fontWeight: FontWeight.w600,
                                          color: ColorApp.textBlue2
                                      ),
                                    ),
                                  );
                                }).toList(),
                              )
                            ],
                          ),
                        )
                      )
                  )
                ],
              )
            ),
            bottomNavigationBar:
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Visibility(
                      visible: false,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        margin: EdgeInsets.only(bottom: 12),
                        height: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: ColorApp.colorRed
                        ),
                        child: const Text(
                          'Không quá 20 mã cố phiếu cho danh mục',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            height: 0.66
                          ),
                        ),
                      )
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(133, 112, 176, 0.08),
                            offset: Offset(14, -17),
                            blurRadius: 40,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.all(16),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xFF0015D3), // #0015D3
                              Color(0xFF8B4CFC), // #8B4CFC
                              Color(0xFF7B0975), // #7B0975
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.all(1),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          padding: EdgeInsets.all(15),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 40,
                                padding: EdgeInsets.only(bottom: 12),
                                decoration: const BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(width: 1, color: ColorApp.borderColor5)
                                    )
                                ),
                                child: const TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Nhập các từ khóa về danh mục của bạn',
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                                  ),
                                  style: TextStyle(fontSize: 14, letterSpacing: -0.2),
                                  textAlignVertical: TextAlignVertical.top,
                                ),
                              ),
                              SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 32,
                                    height: 32,
                                    child: IconButton(
                                        onPressed: () {
                                          showModalBottomSheet(
                                            context: context,
                                            shape: const RoundedRectangleBorder(
                                              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                                            ),
                                            backgroundColor: Colors.white,
                                            builder: (context) {
                                              return Padding(
                                                padding: const EdgeInsets.all(24),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        const Text(
                                                          'Câu lệnh gợi ý',
                                                          style: TextStyle(
                                                            fontSize: 16,
                                                            height: 1.5,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: 24,
                                                          height: 24,
                                                          child: IconButton(
                                                            icon: SvgPicture.asset('assets/icons/icon-x.svg'),
                                                            onPressed: () => Navigator.pop(context),
                                                            padding: EdgeInsets.zero,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 16),
                                                    Expanded(
                                                      child: SingleChildScrollView(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            ListView.builder(
                                                              itemCount: 6,
                                                              shrinkWrap: true,
                                                              physics: NeverScrollableScrollPhysics(),
                                                              itemBuilder: (context, index) {
                                                                return Container(
                                                                  decoration: BoxDecoration(
                                                                    color: ColorApp.backgroundPurple,
                                                                    borderRadius: BorderRadius.circular(8),
                                                                    border: Border.all(
                                                                      width: 1,
                                                                      color: Color.fromRGBO(118, 118, 128, 0.12),
                                                                    ),
                                                                  ),
                                                                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                                                  margin: EdgeInsets.only(bottom: 16),
                                                                  child: const Text(
                                                                    'Tìm các cổ phiếu có tỷ lệ P/E thấp và tỷ suất cổ tức cao trong ngành tiêu dùng.',
                                                                    style: TextStyle(
                                                                      fontSize: 14,
                                                                      letterSpacing: -0.14,
                                                                      height: 1.4,
                                                                      color: ColorApp.main,
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),

                                                    SizedBox(height: 16),
                                                    ButtonPrimary(title: 'Đóng', event: () {},)
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        },
                                        icon: SvgPicture.asset(
                                          'assets/icons/lightbulb-on.svg',
                                        )
                                    ),
                                  ),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color.fromRGBO(96, 60, 255, 0.48),
                                          offset: Offset(0, 21),
                                          blurRadius: 27,
                                          spreadRadius: -10,
                                        ),
                                      ],
                                      color: active ? null : ColorApp.backgroundGrey11,
                                      gradient: active ? const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF4A25E1), // #4A25E1
                                          Color(0xFF7B5AFF), // #7B5AFF
                                        ],
                                        stops: [0.263, 0.864],
                                        transform: GradientRotation(15.46 * (3.14159265359 / 180)),
                                      ) : null,
                                    ),
                                    child: IconButton(
                                        onPressed: () {},
                                        icon: SvgPicture.asset(
                                          active ? 'assets/icons/send-1.svg' : 'assets/icons/send.svg',
                                        )
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
          )
      ),
    );
  }
}
