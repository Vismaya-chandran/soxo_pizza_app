import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soxo_machine_task/core/app_images.dart';

import '../controller/detail_controller.dart';

class DetailPage extends StatelessWidget {
  DetailPage({super.key});
  final controller = Get.put(DetailController());
  @override
  Widget build(BuildContext context) {
    final kSize = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SizedBox(
          height: kSize.height,
          width: kSize.width,
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E3DA),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.elliptical(400, 150),
                        bottomRight: Radius.elliptical(400, 150),
                      ),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Material(
                                elevation: 1,
                                color: Colors.white,
                                type: MaterialType.circle,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(Icons.arrow_back),
                                ),
                              ),
                              Column(
                                children: [
                                  Text(
                                    "Pizzas",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    "Shrimptastic",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              Material(
                                elevation: 1,
                                color: Colors.white,
                                type: MaterialType.circle,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(Icons.favorite_border),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        SizedBox(
                          height: kSize.height * .45,
                          child: Obx(
                            () => PageView.builder(
                              itemCount: 3,
                              allowImplicitScrolling: false,
                              pageSnapping: true,
                              physics: NeverScrollableScrollPhysics(),
                              padEnds: true,
                              onPageChanged: (value) {
                                controller.currentIndex.value = value;
                              },
                              controller: controller.pageController,
                              itemBuilder: (context, index) => Obx(
                                () => GestureDetector(
                                  onTap: () {
                                    controller.pageController.animateToPage(
                                      index,
                                      duration: Duration(milliseconds: 500),
                                      curve: Curves.fastEaseInToSlowEaseOut,
                                    );
                                    controller.currentIndex.value = index;
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    child: AnimatedSize(
                                      duration: Duration(milliseconds: 500),
                                      curve: Curves.fastEaseInToSlowEaseOut,
                                      child: Image.asset(
                                        controller.images[index],
                                        height:
                                            controller.currentIndex.value ==
                                                index
                                            ? controller.height.value
                                            : 100,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 60,
                    bottom: -10,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        controller.changeHeight("S");
                        controller.changeSize("S");
                      },
                      child: Obx(
                        () => Material(
                          elevation: 1,
                          color: controller.currentSize.value == "S"
                              ? Colors.black
                              : Colors.white,
                          type: MaterialType.circle,
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Text(
                              "S",
                              style: TextStyle(
                                fontSize: 18,
                                color: controller.currentSize.value == "S"
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -30,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        controller.changeHeight("M");
                        controller.changeSize("M");
                      },
                      child: Obx(
                        () => Material(
                          elevation: 1,
                          color: Colors.white,
                          type: MaterialType.circle,
                          child: Padding(
                            padding: const EdgeInsets.all(1),
                            child: Material(
                              color: controller.currentSize.value == "M"
                                  ? Colors.black
                                  : Colors.white,
                              type: MaterialType.circle,
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Text(
                                  "M",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: controller.currentSize.value == "M"
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 60,
                    bottom: -10,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        controller.changeHeight("L");
                        controller.changeSize("L");
                      },
                      child: Obx(
                        () => Material(
                          elevation: 1,
                          color: controller.currentSize.value == "L"
                              ? Colors.black
                              : Colors.white,
                          type: MaterialType.circle,
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Text(
                              "L",
                              style: TextStyle(
                                fontSize: 18,
                                color: controller.currentSize.value == "L"
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Text(
                  "The pizza showcases the perfect combination of shrimp and cheese, with goovy melted cheeses complimenting the savory shrimp toppings for a truly indulegent experinece.",
                  style: TextStyle(height: 2, color: Colors.black),
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFF3E3DA),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Material(
                            elevation: 1,
                            color: Colors.white,
                            type: MaterialType.circle,
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(20),
                                color: Colors.black,
                                width: 10,
                                height: 1,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "1",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 10),
                          Material(
                            elevation: 1,
                            color: Colors.white,
                            type: MaterialType.circle,
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Icon(Icons.add),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$17.99",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    Material(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.blue.shade300,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 6,
                        ),
                        child: Text(
                          "Add",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
