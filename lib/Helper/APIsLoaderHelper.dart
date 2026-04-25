import 'package:flutter/material.dart';
import 'package:get/get.dart';

class APIsLoaderHelper {
  static bool isShown = false;


  static void showApisLoader({
    BuildContext? context,
    required bool barrierDismissible,
    String? message,
  }) {
    if (isShown == false) {
      showDialog(
          context: Get.context!,
          barrierDismissible: barrierDismissible,
          barrierColor: Colors.black38,
          builder: (context) {
            return ApisLoaderWidget(
              message: message??'',
            );
          });

      isShown = true;
    }
  }

  static void hideApisLoader({BuildContext? context}) {
    if (isShown) {
      // Navigator.pop(Get.context!, true);
      Get.back();
      isShown = false;
    }
  }
}

class ApisLoaderWidget extends StatelessWidget {
  final String message;

  const ApisLoaderWidget({
    Key? key,
    required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        content: Center(
          child: SizedBox(
            height: 350,
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Center(
                  child: CircularProgressIndicator()
                ),
                const SizedBox(
                  height: 20,
                ),
                Center(
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}