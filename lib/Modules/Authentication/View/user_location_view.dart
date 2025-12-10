import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

class UserLocation extends StatelessWidget {
  const UserLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: commonAppBar('User Location Access'),
        body: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              // margin: const EdgeInsets.all(15),
              child: Container(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Determining your Location - The services deal with the location, so in order to work, the services need to know your location. Whenever you open and use/interact with our apps on your mobile device or go to one of our sites, we use the location information from your mobile device or browser (e.g. latitude and longitude) to tailor the services experience to your current location. Even the app is running in background',
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'This information is NOT shared with others. Also, the services use your mobile device\'s "background location" to provide the services, including sending you notifications. If you have "background location" turned on the OctaBees Lite app will, from time to time, tell us about your device\'s location even if you are not directly interacting with the application.',
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 30),
                    const IconWithText(
                      'A few permissions, which are requested after pressing the Continue button, are necessary for the application to function properly.',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                      textAlign: TextAlign.justify,
                      icon: Icons.star,
                      iconColor: Colors.amber,
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      child: commonButton(
                        autofocus: true,
                        icon: FontAwesome.circle_check,
                        label: 'Continue',
                        onPressed: () => goToLoginPage(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

goToLoginPage() async {
  checkAllThePermission();
  await Get.offAndToNamed(Routes.LOGIN);
}
