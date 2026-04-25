import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:mitali_bansode_assignment/Designation/Controller/AddDesignationController.dart';
import 'package:mitali_bansode_assignment/Extensions/Extensions.dart';

class AddDesignationScreen extends StatelessWidget {
  const AddDesignationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Designation", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: GetBuilder<AddDesignationController>(
        init: AddDesignationController(),
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.toHeight,

                  const Text(
                    "Add Designation",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  20.toHeight,

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Designation Name
                        const Text("Designation Name"),
                        const SizedBox(height: 6),

                        TextFormField(
                          controller: controller.nameController,
                          decoration: InputDecoration(
                            hintText: "Enter Department Name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please enter designation name";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        /// Notice Period
                        const Text("Notice Period"),
                        const SizedBox(height: 6),

                        TextFormField(
                          controller: controller.noticeController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: "Enter Notice Period",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please enter notice period";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        /// Button
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () {
                              if (controller.formKey.currentState!.validate()) {
                                controller.addNewDesignationData();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue, // ✅ blue button
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text("Add"),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}