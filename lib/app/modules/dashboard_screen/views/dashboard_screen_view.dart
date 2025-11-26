// ignore_for_file: deprecated_member_use, depend_on_referenced_packages

import 'package:customer/app/modules/dashboard_screen/controllers/dashboard_screen_controller.dart';
import 'package:customer/constant_widgets/login_dialog.dart';
import 'package:customer/themes/app_fonts.dart';
import 'package:customer/themes/app_theme_data.dart';
import 'package:customer/utils/dark_theme_provider.dart';
import 'package:customer/utils/fire_store_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class DashboardScreenView extends GetView<DashboardScreenController> {
  const DashboardScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeChange = Provider.of<DarkThemeProvider>(context);
    return GetBuilder<DashboardScreenController>(
      init: DashboardScreenController(),
      builder: (controller) {
        return Scaffold(
            body: Obx(() => controller.pageList[controller.selectedIndex.value]),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: Obx(
              () => BottomNavigationBar(
                  elevation: 0,
                  type: BottomNavigationBarType.fixed,
                  currentIndex: controller.selectedIndex.value,
                  onTap: (int index) {
                    if ((index == 1 || index == 2) && FireStoreUtils.getCurrentUid() == null) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            child: LoginDialog(),
                          );
                        },
                      );
                    } else {
                      controller.selectedIndex.value = index;
                    }
                  },
                  backgroundColor: const Color(0xFFCAF0F8), // Light blue background
                  selectedItemColor: const Color(0xFF088FBF), // Active/Selected blue
                  selectedIconTheme: const IconThemeData(color: Color(0xFF088FBF)),
                  selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  showSelectedLabels: true,
                  showUnselectedLabels: true,
                  unselectedIconTheme: const IconThemeData(color: Color(0xFF000000)), // Inactive black
                  unselectedItemColor: const Color(0xFF000000), // Inactive black
                  unselectedLabelStyle: const TextStyle(fontSize: 12, fontFamily: FontFamily.regular),
                  items: [
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        "assets/icons/ic_home2.svg",
                        color: controller.selectedIndex.value == 0 ? const Color(0xFF088FBF) : const Color(0xFF000000),
                        height: 20,
                        width: 20,
                      ),
                      label: "Home".tr,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        "assets/icons/ic_order.svg",
                        color: controller.selectedIndex.value == 1 ? const Color(0xFF088FBF) : const Color(0xFF000000),
                        height: 20,
                        width: 20,
                      ),
                      label: "Orders".tr,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        "assets/icons/ic_wallet2.svg",
                        color: controller.selectedIndex.value == 2 ? const Color(0xFF088FBF) : const Color(0xFF000000),
                        height: 20,
                        width: 20,
                      ),
                      label: "Wallet".tr,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        "assets/icons/ic_profile.svg",
                        color: controller.selectedIndex.value == 3 ? const Color(0xFF088FBF) : const Color(0xFF000000),
                        height: 20,
                        width: 20,
                      ),
                      label: "Profile".tr,
                    )
                  ]),
            ));
      },
    );
  }
}
