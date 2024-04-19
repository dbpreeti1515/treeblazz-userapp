import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class PickerDateTimeRoute extends StatefulWidget {
  const PickerDateTimeRoute({super.key});

  @override
  PickerDateTimeRouteState createState() => PickerDateTimeRouteState();
}

class PickerDateTimeRouteState extends State<PickerDateTimeRoute> {
  late Future<DateTime?> selectedDate;
  String date = "-";

  late Future<TimeOfDay?> selectedTime;
  String time = "-";

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // CustomBorderButton(
        //   borderColor: AppColor.black.withOpacity(0.3),
        //   borderRadiuss: 0,
        //   text: "PICK DATE & TIME",
        //   fontColor: AppColor.black,
        //   fontSize: width * 0.036,
        //   fontWeight: FontWeight.w600,
        //   onTap: () {
        //     showDialogPicker(context);
        //   },
        // ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: () => showDialogPicker(context),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.012,
                  horizontal: width * 0.05,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.02),
                  border: Border.all(
                    color: Colors.black.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    MyTextPoppines(
                      text: date == "-" ? "Pick Date" : date,
                      //   text: "Sun, 12th Nov",
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                    ),
                    SizedBox(width: width * 0.04),
                    Icon(
                      Iconsax.calendar_copy,
                      color: AppColor.redColor,
                      size: width * 0.05,
                    )
                  ],
                ),
              ),
            ),
            SizedBox(width: width * 0.04),
            GestureDetector(
              onTap: () => showDialogTimePicker(context),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.012,
                  horizontal: width * 0.05,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.02),
                  border: Border.all(
                    color: Colors.black.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    MyTextPoppines(
                      text: time == "-" ? "Pick Time" : time,
                      // text: "06:30 PM",
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                    ),
                    SizedBox(width: width * 0.04),
                    Icon(
                      Iconsax.clock_copy,
                      color: AppColor.redColor,
                      size: width * 0.05,
                    )
                  ],
                ),
              ),
            )
          ],
        ),

        //SizedBox(height: height * 0.02),
        // date == "-"
        //     ? const SizedBox()
        //     : Container(
        //         padding: EdgeInsets.symmetric(
        //             vertical: height * 0.015, horizontal: width * 0.05),
        //         decoration: BoxDecoration(
        //           color: Colors.grey[200],
        //           borderRadius: BorderRadius.circular(width * 0.03),
        //           border: Border.all(color: AppColor.green, width: 2),
        //         ),
        //         child: Column(
        //           children: [
        //             MyTextPoppines(
        //               text: time,
        //               fontSize: width * 0.04,
        //               fontWeight: FontWeight.w600,
        //             ),
        //             MyTextPoppines(
        //               text: date,
        //               fontSize: width * 0.04,
        //               fontWeight: FontWeight.w600,
        //             ),
        //           ],
        //         ),
        //       ),
      ],
    );
  }

  void showDialogPicker(BuildContext context) {
    selectedDate = showDatePicker(
      context: context,
      // helpText: 'Your Date of Birth',
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColor.black,
              // primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            // dialogBackgroundColor: Colors.blue[900],
          ),
          child: child!,
        );
      },
    );
    selectedDate.then((value) {
      setState(() {
        if (value == null) return;
        date = Utils.getFormattedDateSimple(value.millisecondsSinceEpoch);
      });
      // showDialogTimePicker(context);
    }, onError: (error) {
      if (kDebugMode) {
        print(error);
      }
    });
  }

  void showDialogTimePicker(BuildContext context) {
    selectedTime = showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColor.black,
              // primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            //.dialogBackgroundColor:Colors.blue[900],
          ),
          child: child!,
        );
      },
    );
    selectedTime.then((value) {
      setState(() {
        if (value == null) return;
        time = value.format(context);
      });
    }, onError: (error) {
      if (kDebugMode) {
        print(error);
      }
    });
  }
}
