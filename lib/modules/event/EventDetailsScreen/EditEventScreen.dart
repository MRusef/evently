import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/provider/event_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  final EventModel event;
  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return ChangeNotifierProvider(

      create: (context) => EventProvider()..setEvent(widget.event),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Edit Event"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Consumer<EventProvider>(
              builder: (context, provider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Image.asset(
                          provider.selectedCategory.image,
                          height: 193.h,
                          width: 343.w,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    DefaultTabController(
                      length: categories.length,
                      initialIndex: provider.tabIndex,
                      child: TabBar(
                        isScrollable: true,
                        tabAlignment: TabAlignment.start,
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        labelPadding: const EdgeInsets.all(4),
                        onTap: provider.changeIndexTap,
                        tabs: categories.map(
                              (e) {
                            int index = categories.indexOf(e);
                            return Tab(
                              child: Container(
                                padding: EdgeInsets.only(
                                    top: 8.h,
                                    right: 16.w,
                                    left: 16.w,
                                    bottom: 8.h),
                                decoration: BoxDecoration(
                                  color: provider.tabIndex == index
                                      ? theme.primaryColor
                                      : theme.primaryColorDark,
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      e.icon,
                                      color: provider.tabIndex == index
                                          ? Colors.white
                                          : theme.primaryColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      e.name,
                                      style: TextStyle(
                                        color: provider.tabIndex == index
                                            ? Colors.white
                                            : theme.primaryColor,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ).toList(),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Title",
                      style:
                      theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    TextFormField(
                      controller: provider.titleController,
                      decoration:
                      const InputDecoration(hintText: "Event title"),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Description",
                      style:
                      theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    SizedBox(
                      height: 168.h,
                      child: TextFormField(
                        controller: provider.descController,
                        minLines: null,
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                        decoration: const InputDecoration(
                            hintText: "Event Description"),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Icon(Icons.date_range, color: theme.primaryColor),
                        SizedBox(width: 8.w),
                        Text(
                          "Event Date",
                          style: theme.textTheme.titleLarge!
                              .copyWith(fontSize: 16.sp),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            provider.changeDate(context);
                          },
                          child: Text(
                            provider.selectedDate == null
                                ? "Choose Date"
                                : DateFormat("dd / MM / yyyy")
                                .format(provider.selectedDate!),
                            style: theme.textTheme.titleMedium!.copyWith(
                                fontSize: 16.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.primaryColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(Icons.timer, color: theme.primaryColor),
                        SizedBox(width: 8.w),
                        Text(
                          "Event Time",
                          style: theme.textTheme.titleLarge!
                              .copyWith(fontSize: 16.sp),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            provider.changeTime(context);
                          },
                          child: Text(
                            provider.selectedTime == null
                                ? "Choose Time"
                                : provider.selectedTime!.format(context),
                            style: theme.textTheme.titleMedium!.copyWith(
                                fontSize: 16.sp,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.primaryColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    ElevatedButton(
                      onPressed: provider.isLoading
                          ? null
                          : () {
                        provider.updateEvent(context, widget.event);
                      },
                      child: Center(
                        child: provider.isLoading
                            ? const CircularProgressIndicator()
                            : const Text("Update Event"),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}