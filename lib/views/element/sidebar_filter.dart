import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/colorApp.dart';
import '../widgets/button_primary.dart';


class SidebarFilter extends StatefulWidget {
  const SidebarFilter({super.key});

  @override
  _SidebarFilterState createState() => _SidebarFilterState();
}

class _SidebarFilterState extends State<SidebarFilter> {
  bool isDropdownOpened = false;

  List<dynamic> filterStatus = [
    {
      'title': 'Đã chốt',
      'status': false
    },
    {
      'title': 'Điểm bán',
      'status': false
    },
    {
      'title': 'Điểm mua',
      'status': false
    },
    {
      'title': 'Điểm bán',
      'status': false
    },
  ];

  List<dynamic> filterFollower = [
    {
      'title': '0-100',
      'status': false
    },
    {
      'title': '100-200',
      'status': false
    },
    {
      'title': '200-300',
      'status': false
    },
    {
      'title': '>300',
      'status': false
    },
  ];

  List<dynamic> filterRate = [
    {
      'title': '5 sao',
      'status': false
    },
    {
      'title': '4 sao',
      'status': false
    },
    {
      'title': '3 sao',
      'status': false
    },
    {
      'title': '2 sao',
      'status': false
    },
    {
      'title': '1 sao',
      'status': false
    },
  ];

  List<dynamic> filterProfit = [
    {
      'title': 'Lãi',
      'status': false
    },
    {
      'title': 'Lỗ',
      'status': false
    }
  ];

  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;

  void toggleActiveStatus(int index) {
    setState(() {
      filterStatus[index]['status'] = !filterStatus[index]['status'];
    });
  }

  void toggleActiveFollower(int index) {
    setState(() {
      filterFollower[index]['status'] = !filterFollower[index]['status'];
    });
  }

  void toggleActiveRate(int index) {
    setState(() {
      filterRate[index]['status'] = !filterRate[index]['status'];
    });
  }

  void toggleActiveProfit(int index) {
    setState(() {
      filterProfit[index]['status'] = !filterProfit[index]['status'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      clipBehavior: Clip.none,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.fromLTRB(0, 85, 0, 70),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Trạng thái',
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.43,
                              color: ColorApp.textGrey4
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                          children: List.generate((filterStatus.length / 2).ceil(), (rowIndex) {
                              return Row(
                                children: List.generate(2, (colIndex) {
                                  int boxIndex = rowIndex * 2 + colIndex;
                                  if (boxIndex == filterRate.length) return Expanded(flex: 1, child: SizedBox());
                                  return Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                        child: Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () => toggleActiveStatus(boxIndex),
                                              child: Container(
                                                padding: EdgeInsets.all(8),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: filterStatus[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: filterStatus[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                    )
                                                ),
                                                child: Text(
                                                  filterStatus[boxIndex]['title'],
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.3,
                                                      color: filterStatus[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (filterStatus[boxIndex]['status'])
                                              Positioned(
                                                top: 0,
                                                left: 2,
                                                child: SvgPicture.asset('assets/icons/check.svg'),
                                              ),
                                          ],
                                        ),
                                      )

                                  );
                                }),
                              );
                            })
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Người theo dõi',
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.43,
                              color: ColorApp.textGrey4
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                child: TextField(
                                  style: const TextStyle(
                                      fontSize: 14,
                                      height: 1.43
                                  ),
                                  decoration: InputDecoration(
                                      labelText: 'Tối đa',
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(4),
                                          borderSide: const BorderSide(color: ColorApp.borderColor7, width: 1)
                                      ),
                                      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                      focusedBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(color: ColorApp.main, width: 1)
                                      )
                                  ),
                                )
                            ),
                            SizedBox(width: 8),
                            Container(
                              width: 8,
                              height: 2,
                              color: ColorApp.borderColor7,
                            ),
                            SizedBox(width: 8),
                            Expanded(
                                child: TextField(
                                  style: const TextStyle(
                                      fontSize: 14,
                                      height: 1.43
                                  ),
                                  decoration: InputDecoration(
                                      labelText: 'Tối thiểu',
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(4),
                                          borderSide: const BorderSide(color: ColorApp.borderColor7, width: 1)
                                      ),
                                      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                      focusedBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(color: ColorApp.main, width: 1)
                                      )
                                  ),
                                )
                            )
                          ],
                        ),
                        SizedBox(height: 8),
                        Column(
                            children: List.generate((filterFollower.length / 2).ceil(), (rowIndex) {
                              return Row(
                                children: List.generate(2, (colIndex) {
                                  int boxIndex = rowIndex * 2 + colIndex;
                                  if (boxIndex == filterRate.length) return Expanded(flex: 1, child: SizedBox());
                                  return Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                        child: Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () => toggleActiveFollower(boxIndex),
                                              child: Container(
                                                padding: EdgeInsets.all(8),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: filterFollower[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: filterFollower[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                    )
                                                ),
                                                child: Text(
                                                  filterFollower[boxIndex]['title'],
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.3,
                                                      color: filterFollower[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (filterFollower[boxIndex]['status'])
                                              Positioned(
                                                top: 0,
                                                left: 2,
                                                child: SvgPicture.asset('assets/icons/check.svg'),
                                              ),
                                          ],
                                        ),
                                      )

                                  );
                                }),
                              );
                            })
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Đánh giá',
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.43,
                              color: ColorApp.textGrey4
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                            children: List.generate((filterRate.length / 2).ceil(), (rowIndex) {
                              return Row(
                                children: List.generate(2, (colIndex) {
                                  int boxIndex = rowIndex * 2 + colIndex;
                                  if (boxIndex == filterRate.length) return Expanded(flex: 1, child: SizedBox());
                                  return Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                        child: Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () => toggleActiveRate(boxIndex),
                                              child: Container(
                                                padding: EdgeInsets.all(8),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: filterRate[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: filterRate[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                    )
                                                ),
                                                child: Text(
                                                  filterRate[boxIndex]['title'],
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.3,
                                                      color: filterRate[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (filterRate[boxIndex]['status'])
                                              Positioned(
                                                top: 0,
                                                left: 2,
                                                child: SvgPicture.asset('assets/icons/check.svg'),
                                              ),
                                          ],
                                        ),
                                      )

                                  );
                                }),
                              );
                            })
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Lợi nhuận',
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.43,
                              color: ColorApp.textGrey4
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                            children: List.generate((filterProfit.length / 2).ceil(), (rowIndex) {
                              return Row(
                                children: List.generate(2, (colIndex) {
                                  int boxIndex = rowIndex * 2 + colIndex;
                                  if (boxIndex == filterProfit.length) return Expanded(flex: 1, child: SizedBox());
                                  return Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                        child: Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () => toggleActiveProfit(boxIndex),
                                              child: Container(
                                                padding: EdgeInsets.all(8),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: filterProfit[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: filterProfit[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                    )
                                                ),
                                                child: Text(
                                                  filterProfit[boxIndex]['title'],
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.3,
                                                      color: filterProfit[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (filterProfit[boxIndex]['status'])
                                              Positioned(
                                                top: 0,
                                                left: 2,
                                                child: SvgPicture.asset('assets/icons/check.svg'),
                                              ),
                                          ],
                                        ),
                                      )

                                  );
                                }),
                              );
                            })
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Chủ danh mục',
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.43,
                              color: ColorApp.textGrey4
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButton2<String>(
                          isExpanded: true,
                          hint: const Text('Chọn---', style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                          underline: SizedBox(),
                          items: itemsSelect.map((item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          value: selectedValue,
                          customButton: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            height: 44,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: ColorApp.borderColor7),
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  selectedValue ?? 'Chọn --',
                                  style: const TextStyle(fontSize: 16, color: Color(0xFF333333)),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset('assets/icons/select-up.svg', color: isDropdownOpened ? ColorApp.iconColor3 : ColorApp.iconColor2,),
                                    SizedBox(height: 2),
                                    SvgPicture.asset('assets/icons/select-down.svg', color: isDropdownOpened ? ColorApp.iconColor2 : ColorApp.iconColor3),
                                  ],
                                )
                              ],
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              selectedValue = value;
                              isDropdownOpened = false;
                            });
                          },
                          onMenuStateChange: (isOpen) {
                            setState(() {
                              isDropdownOpened = isOpen;
                            });
                          },
                          dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(16, 48, 16, 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                )
              ),
              child: const Text(
                'Bộ lọc danh mục',
                style: TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600),
              )
            )
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(
                          top: BorderSide(width: 1, color: ColorApp.borderColor6)
                      )
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 1,
                          child: TextButton(
                              onPressed: () {
                              },
                              child: Text('Đặt lại',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    height: 1,
                                    letterSpacing: -0.28
                                ),
                              ),
                          )
                      ),
                      SizedBox(width: 16),
                      Expanded(
                          flex: 1,
                          child: ButtonPrimary(
                            event: () {},
                            title: 'Áp dụng',
                            height: 40,
                          )
                      )
                    ],
                  )
              )
          )
        ],
      )
    );
  }

}