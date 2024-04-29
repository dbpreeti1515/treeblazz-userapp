import 'package:flutter/cupertino.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

class ExpandableTextWidget extends StatefulWidget {
  final String text;

  const ExpandableTextWidget({
    super.key,
    required this.text,
  });

  @override
  State<ExpandableTextWidget> createState() => _ExpandedDescriptionState();
}

class _ExpandedDescriptionState extends State<ExpandableTextWidget> {
  // Text half according to lenght
  late String firstHalf;
  late String secondHalf;

  bool hiddenText = true;

  // Default height of text
  double textHeight = 120;

  @override
  void initState() {
    super.initState();
    // If text is more than 200 it will slip in two sections
    if (widget.text.length > textHeight) {
      firstHalf = widget.text.substring(0, textHeight.toInt());
      secondHalf =
          widget.text.substring(textHeight.toInt(), widget.text.length);
    } else {
      firstHalf = widget.text;
      secondHalf = "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      child: secondHalf.isEmpty
          ? Align(
              alignment: Alignment.topLeft,
              child: MyTextPoppines(
                text: widget.text,
                color: AppColor.greyColor,
                height: 1.4,
                fontSize: width * 0.032,
                maxLines: 10,
                textAlign: TextAlign.start,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextPoppines(
                  text: hiddenText
                      ? ("$firstHalf . . . .")
                      : (firstHalf + secondHalf),
                  color: AppColor.greyColor,
                  height: 2.0,
                  fontSize: width * 0.032,
                  maxLines: 100,
                ),
                const SizedBox(height: 5),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      hiddenText = !hiddenText;
                    });
                  },
                  child: Row(
                    children: [
                      MyTextPoppines(
                        text: hiddenText ? "Show more" : "Show Less",
                        color: AppColor.black,
                        fontSize: width * 0.034,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        hiddenText
                            ? CupertinoIcons.chevron_down
                            : CupertinoIcons.chevron_up,
                        color: AppColor.black,
                        size: width * 0.034,
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
