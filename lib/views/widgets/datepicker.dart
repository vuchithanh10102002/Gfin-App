import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:intl/intl.dart';

// Widget sử dụng calendar_date_picker2
class CalendarDateRangePickerWidget extends StatefulWidget {
  final Function(DateTime?, DateTime?)? onDateRangeSelected;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;

  const CalendarDateRangePickerWidget({
    Key? key,
    this.onDateRangeSelected,
    this.initialStartDate,
    this.initialEndDate,
  }) : super(key: key);

  @override
  State<CalendarDateRangePickerWidget> createState() => _CalendarDateRangePickerWidgetState();
}

class _CalendarDateRangePickerWidgetState extends State<CalendarDateRangePickerWidget> {
  List<DateTime?> selectedDates = [];

  @override
  void initState() {
    super.initState();
    // Thiết lập mặc định 1 tuần trước đến hiện tại
    DateTime now = DateTime.now();
    DateTime oneWeekAgo = now.subtract(const Duration(days: 7));

    if (widget.initialStartDate != null && widget.initialEndDate != null) {
      selectedDates = [widget.initialStartDate, widget.initialEndDate];
    } else {
      selectedDates = [oneWeekAgo, now];
      // Gọi callback ngay sau khi thiết lập giá trị mặc định
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onDateRangeSelected?.call(oneWeekAgo, now);
      });
    }
  }

  Future<void> _showCalendarDatePicker() async {
    var results = await showCalendarDatePicker2Dialog(
      context: context,
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.range,
        selectedDayHighlightColor: const Color(0xFF24B54D), // ColorApp.main
        selectedRangeHighlightColor: const Color(0xFF24B54D).withOpacity(0.1),
        selectedDayTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        dayTextStyle: const TextStyle(
          color: Color(0xFF1D1D1B),
          fontWeight: FontWeight.w500,
        ),
        selectedRangeDayTextStyle: const TextStyle(
          color: Color(0xFF24B54D),
          fontWeight: FontWeight.w600,
        ),
        weekdayLabelTextStyle: const TextStyle(
          color: Color(0xFF9E9E9E),
          fontWeight: FontWeight.w500,
        ),
        controlsTextStyle: const TextStyle(
          color: Color(0xFF1D1D1B),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        okButtonTextStyle: const TextStyle(
          color: Color(0xFF24B54D),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        cancelButtonTextStyle: const TextStyle(
          color: Color(0xFF9E9E9E),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        firstDate: DateTime(2020),
        lastDate: DateTime.now(),
        currentDate: DateTime.now(),
        // borderRadius: BorderRadius.circular(15),
        // useRootNavigator: false,
        // Custom button text
        okButton: const Text('Xong'),
        cancelButton: const Text('Hủy'),
        dayBorderRadius: BorderRadius.circular(8),
      ),
      dialogSize: const Size(325, 400),
      borderRadius: BorderRadius.circular(15),
      value: selectedDates,
      dialogBackgroundColor: Colors.white,
    );

    if (results != null && results.isNotEmpty) {
      setState(() {
        selectedDates = results;
      });

      DateTime? startDate = results.isNotEmpty ? results[0] : null;
      DateTime? endDate = results.length > 1 ? results[1] : null;

      widget.onDateRangeSelected?.call(startDate, endDate);
    }
  }

  String _getDisplayText() {
    // Nếu không có ngày nào được chọn, hiển thị mặc định 1 tuần trước
    if (selectedDates.isEmpty || selectedDates.length < 2 ||
        selectedDates[0] == null || selectedDates[1] == null) {
      DateTime now = DateTime.now();
      DateTime oneWeekAgo = now.subtract(const Duration(days: 7));

      String formatter = 'd/M/yyyy';
      String startDate = DateFormat(formatter).format(oneWeekAgo);
      String endDate = DateFormat(formatter).format(now);

      return '$startDate - $endDate';
    }

    final startDateStr = DateFormat('d/M/yyyy').format(selectedDates[0]!);
    final endDateStr = DateFormat('d/M/yyyy').format(selectedDates[1]!);

    return '$startDateStr - $endDateStr';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showCalendarDatePicker,
      child: Container(
        height: 23,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _getDisplayText(),
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1D1D1B), // ColorApp.textPrimary
                fontWeight: FontWeight.w600,
                height: 1,
                letterSpacing: -0.28,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 6),
              child: SvgPicture.asset('assets/icons/arrow-down-3.svg'),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget với inline calendar (hiển thị calendar trực tiếp)
class InlineCalendarDateRangePicker extends StatefulWidget {
  final Function(DateTime?, DateTime?)? onDateRangeSelected;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;

  const InlineCalendarDateRangePicker({
    Key? key,
    this.onDateRangeSelected,
    this.initialStartDate,
    this.initialEndDate,
  }) : super(key: key);

  @override
  State<InlineCalendarDateRangePicker> createState() => _InlineCalendarDateRangePickerState();
}

class _InlineCalendarDateRangePickerState extends State<InlineCalendarDateRangePicker> {
  List<DateTime?> selectedDates = [];

  @override
  void initState() {
    super.initState();
    // Thiết lập mặc định 1 tuần trước đến hiện tại
    DateTime now = DateTime.now();
    DateTime oneWeekAgo = now.subtract(const Duration(days: 7));

    if (widget.initialStartDate != null && widget.initialEndDate != null) {
      selectedDates = [widget.initialStartDate, widget.initialEndDate];
    } else {
      selectedDates = [oneWeekAgo, now];
      // Gọi callback ngay sau khi thiết lập giá trị mặc định
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onDateRangeSelected?.call(oneWeekAgo, now);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CalendarDatePicker2(
        config: CalendarDatePicker2Config(
          calendarType: CalendarDatePicker2Type.range,
          selectedDayHighlightColor: const Color(0xFF24B54D),
          selectedRangeHighlightColor: const Color(0xFF24B54D).withOpacity(0.1),
          selectedDayTextStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          dayTextStyle: const TextStyle(
            color: Color(0xFF1D1D1B),
            fontWeight: FontWeight.w500,
          ),
          selectedRangeDayTextStyle: const TextStyle(
            color: Color(0xFF24B54D),
            fontWeight: FontWeight.w600,
          ),
          weekdayLabelTextStyle: const TextStyle(
            color: Color(0xFF9E9E9E),
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
          controlsTextStyle: const TextStyle(
            color: Color(0xFF1D1D1B),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
          currentDate: DateTime.now(),
          dayBorderRadius: BorderRadius.circular(8),
          // rangeBorderRadius: BorderRadius.circular(8),
        ),
        value: selectedDates,
        onValueChanged: (dates) {
          setState(() {
            selectedDates = dates;
          });

          DateTime? startDate = dates.isNotEmpty ? dates[0] : null;
          DateTime? endDate = dates.length > 1 ? dates[1] : null;

          widget.onDateRangeSelected?.call(startDate, endDate);
        },
      ),
    );
  }
}