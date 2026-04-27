import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice/Views/widgets/apptextfield.dart';
import 'package:getx_practice/constants/colors.dart';
import 'package:getx_practice/controllers/auth_controller.dart';
import 'package:getx_practice/controllers/homecontroller.dart';

class Homepae extends StatelessWidget {
  final TextEditingController namcontroller = TextEditingController();
  final TextEditingController rollcontroller = TextEditingController();

  final Homecontroller homecontroller = Get.put(Homecontroller());

  final AuthController authController = Get.put(AuthController());
  Homepae({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              AppTextField(
                controller: namcontroller,
                hintText: "Enter Your Email",
                labelText: "Email",
              ),
              SizedBox(height: 20),

              AppTextField(
                controller: rollcontroller,
                hintText: "Enter Your Password",
                labelText: "Password",
              ),
              SizedBox(height: 20),

              // ✅ ADD BUTTON
              ElevatedButton(
                onPressed: () {
                  authController.registerUser(
                    namcontroller.text,
                    rollcontroller.text,
                  );
                },
                // // onPressed: () {
                // //   homecontroller.addStudent(
                // //     namcontroller.text,
                // //     rollcontroller.text,
                // //   );

                // //   // clear fields
                // //   namcontroller.clear();
                // //   rollcontroller.clear();
                // },
                child: Text(
                  "Add Student",
                  style: TextStyle(color: AppColor.primaryColor),
                ),
              ),

              SizedBox(height: 20),

              // ✅ LIST VIEW WITH REACTIVE STATE
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: homecontroller.home.length,
                    itemBuilder: (context, index) {
                      final student = homecontroller.home[index];
                      return ListTile(
                        title: Text(student.name),
                        subtitle: Text(student.rollNumber),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
