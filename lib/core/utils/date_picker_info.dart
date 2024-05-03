import 'package:flutter/material.dart';

import '../observers/logger.dart';

abstract class DatePickerInfo {
  Future<DateTime?> selectDate({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  });
  Future<TimeOfDay?> selectedTime({
    required BuildContext context,
    TimeOfDay? initialTime,
  });
}

class DatePickerInfoImpl implements DatePickerInfo {
  @override
  Future<DateTime?> selectDate({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
  }

  @override
  Future<TimeOfDay?> selectedTime({
    required BuildContext context,
    TimeOfDay? initialTime,
  }) async {
    Logger.info('selectedTime params: $initialTime');

    final result = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: true,
          ),
          child: child!,
        );
      },
    );
    Logger.info('selectedTime result: $result');

    return result;
  }
}
