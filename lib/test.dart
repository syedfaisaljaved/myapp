import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_svg/svg.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:rakaat_tracker/util/color_const.dart';
import 'package:rakaat_tracker/util/common_utils.dart';
import 'package:rakaat_tracker/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'db/hiveprovider.dart';

class Test extends StatefulWidget {
  final List<Package> package;
  final ValueChanged<Package> onClickedPackage;

  const Test({Key? key, required this.package, required this.onClickedPackage})
      : super(key: key);

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            sizedActionWidget(
              child: NeumorphicButton(
                tooltip: translation(context).close_tr,
                padding: buttonPadding(),
                style: NeumorphicStyle(
                    color: baseColor(context),
                    depth: 5,
                    shape: NeumorphicShape.concave),
                onPressed: () async {
                  Navigator.pop(context);
                },
                provideHapticFeedback: HiveProvider.vibrationEnabled,
                child: Icon(
                  Icons.close,
                  color: blackWhite(context),
                ),
              ),
            ),
            Spacer(),
            ListView.builder(
              shrinkWrap: true,
              itemCount: widget.package.length,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Neumorphic(
                  style: NeumorphicStyle(
                      color: baseColor(context),
                      depth: 5,
                      shape: NeumorphicShape.concave
                  ),
                  child: ListTile(
                    onTap: () => widget.onClickedPackage(widget.package[index]),
                    title: Text(
                      widget.package[index].storeProduct.title,
                      textAlign: TextAlign.start,
                    ),
                    subtitle: Text(
                      widget.package[index].storeProduct.description,
                      textAlign: TextAlign.start,
                    ),
                    trailing: Text(
                      widget.package[index].storeProduct.priceString,
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }

  Widget _payITemTile() {
    return ListTile();
  }
}
