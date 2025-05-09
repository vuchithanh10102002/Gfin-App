import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';


class PopupCategory extends StatefulWidget {
  final List<Widget> initialItems;
  final Function(List<Widget>) onSave;

  const PopupCategory({super.key, required this.initialItems, required this.onSave});

  @override
  State<PopupCategory> createState() => _PopupCategoryState();
}

class _PopupCategoryState extends State<PopupCategory> {
  late List<Widget> items;

  @override
  void initState() {
    super.initState();
    items = List.from(widget.initialItems);
  }

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
          maxHeight: 520,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ghim danh mục theo dõi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: SvgPicture.asset(
                        'assets/icons/icon-x.svg',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    // Phần ghim
                    Container(
                      decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(width: 1, color: Color.fromRGBO(0, 0, 0, 0.1))
                          )
                      ),
                      child: ReorderableListView(
                        buildDefaultDragHandles: true,
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          for (int index = 0; index < items.length; index++)
                            Container(
                              key: ValueKey(items[index]),
                              child: items[index],
                            )
                        ],
                        onReorder: (oldIndex, newIndex) {
                          setState(() {
                            if (newIndex > oldIndex) newIndex -= 1;
                            final item = items.removeAt(oldIndex);
                            items.insert(newIndex, item);
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Phần chưa ghim
                    ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return items[index];
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ButtonPrimary(title: 'Xong', event: () {},)
            ],
          ),
        ),
      ),
    );
  }
}