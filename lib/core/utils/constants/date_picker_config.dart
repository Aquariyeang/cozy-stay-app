import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';

final config = CalendarDatePicker2WithActionButtonsConfig(
  calendarType: CalendarDatePicker2Type.range,
  centerAlignModePicker: true,
  selectableDayPredicate: (day) {
    return day.isAfter(DateTime.now().subtract(Duration(days: 1)));
  },
  weekdayLabels: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'],
  daySplashColor: MyColor.primary.withOpacity(0.03),
  selectedDayHighlightColor: MyColor.primary,
  firstDate: DateTime.now(),
  allowSameValueSelection: false,
);
