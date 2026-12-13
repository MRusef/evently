import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/services/event_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventProvider extends ChangeNotifier {
  EventService eventService = EventService();
  int tabIndex = 0;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  AppCategory selectedCategory = categories.first;
  bool isLoading = false;

  void changeIndexTap(int index) {
    tabIndex = index;
    selectedCategory = categories[index];
    notifyListeners();
  }

  void changeDate(BuildContext context) {
    showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)))
        .then(
          (value) {
        if (value != null) selectedDate = value;
        notifyListeners();
      },
    );
  }

  void changeTime(BuildContext context) {
    showTimePicker(
        context: context, initialTime: selectedTime ?? TimeOfDay.now())
        .then(
          (value) {
        if (value != null) selectedTime = value;
        notifyListeners();
      },
    );
  }

  void setEvent(EventModel event) {
    titleController.text = event.title;
    descController.text = event.desc;

    int index = categories.indexWhere((e) => e.id == event.categoryId);
    tabIndex = index == -1 ? 0 : index;
    selectedCategory = categories[tabIndex];

    selectedDate = DateTime.tryParse(event.date);

    selectedTime = _parseTime(event.time);
  }

  TimeOfDay? _parseTime(String text) {
    try {
      final dt = DateFormat.jm().parse(text);
      return TimeOfDay(hour: dt.hour, minute: dt.minute);
    } catch (_) {
      try {
        final parts = text.split(":");
        return TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1].replaceAll(RegExp(r'[^0-9]'), '')));
      } catch (_) {
        return null;
      }
    }
  }

  Future<void> addEvent(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      await eventService.addEvent(EventModel(
          title: titleController.text,
          date: selectedDate.toString(),
          categoryId: selectedCategory.id,
          desc: descController.text,
          time: selectedTime!.format(context)));
      isLoading = false;
      notifyListeners();
      Navigator.pop(context);
    } catch (e) {
      Toast.show(context: context, title: e.toString());
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateEvent(BuildContext context, EventModel old) async {
    isLoading = true;
    notifyListeners();
    try {
      old.title = titleController.text;
      old.desc = descController.text;
      old.categoryId = selectedCategory.id;
      old.date = selectedDate.toString();
      old.time = selectedTime!.format(context);

      await eventService.updateEvent(old);

      isLoading = false;
      notifyListeners();
      Navigator.pop(context, true);
    } catch (e) {
      Toast.show(context: context, title: e.toString());
      isLoading = false;
      notifyListeners();
    }
  }
}