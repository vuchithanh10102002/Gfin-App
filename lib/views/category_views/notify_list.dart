import 'package:flutter/material.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import '../element/notify_item.dart';


class NotifyList extends StatefulWidget {
  const NotifyList({super.key});

  @override
  _NotifyListState createState() => _NotifyListState();
}

class _NotifyListState extends State<NotifyList> {

  List<bool> statusList = [true, false, true, false, true];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return ScreenContainer(
        padding: 15,
        title: 'Thông báo',
        widget: Container(
          color: Colors.white,
          height: height,
          child: Column(
            children: [
              Expanded(child: ListView.builder(
                itemCount: statusList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: index == statusList.length - 1 ? 180 : 12),
                    child: NotifyItem(status: statusList[index]),
                  );
                },
              )),
            ],
          ),
        )
    );
  }


}