import 'package:flutter/material.dart';

import '../../widgets/uihelper.dart';

class Categoryscreen extends StatelessWidget {
  const Categoryscreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    var grocerykitchen = [
      {"img": "veg.png", "text": "Vegetables & \nFruits"},
      {"img": "rice and ataa.png", "text": "Ataa, Dal & \nRice"},
      {"img": "oil,ghee.png", "text": "Oil, Ghee & \nMasala"},
      {"img": "dairy.png", "text": "Dairy, Bread & \nMilk"},
      {"img": "bakery.png", "text": "Biscuits & \nBakery"},
    ];
    var secondgrocery = [
      {"img": "cornflask.png", "text": "Dry Fruits & \n cereals"},
      {"img": "kitchen.png", "text": "Kitchen & \n appliances"},
      {"img": "tea.png", "text": "tea & \n coffees"},
      {"img": "asscream.png", "text": "Ice cream & \n much more"},
      {"img": "maggie.png", "text": "Maggie & \n packets item"},
    ];
    var snacks = [
      {"img": "lays.png", "text": "Chips & \n namkeen"},
      {"img": "sweets.png", "text": "Sweets & \n chocolate"},
      {"img": "drink.png", "text": "Drinks & \n Juices"},
      {"img": "chatney.png", "text": "Sauces & \n Spreads"},
      {"img": "makeup.png", "text": "Beauty & \n Cosmetics"},
    ];
    var house = [
      {"img": "surf.png"},
      {"img": "soap.png"},
      {"img": "black.png"},
      {"img": "sofa.png"},
      {"img": "bottle.png"},
    ];
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40),
          Stack(
            children: [
              Container(
                height: 190,
                width: double.infinity,
                color: Color(0XFFF7CB45),
                child: Column(
                  children: [
                    SizedBox(height: 30),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Uihelper.CustomText(
                          text: "Blinkit in",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 15,
                          fontfamily: "bold",
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Uihelper.CustomText(
                          text: "16 minutes",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 20,
                          fontfamily: "bold",
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Uihelper.CustomText(
                          text: "HOME ",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                        ),
                        Uihelper.CustomText(
                          text: "- 722 G, Omega City, Kharar",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 20,
                bottom: 100,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.black, size: 20),
                ),
              ),
              Positioned(
                bottom: 30,
                left: 30,
                child: Uihelper.CustomTextField(controller: searchController),
              ),
            ],
          ),
          SizedBox(height: 30),
          Row(
            children: [
              SizedBox(width: 20),
              Uihelper.CustomText(
                text: "Grocery & Kitchen",
                color: Color(0XFF000000),
                fontweight: FontWeight.bold,
                fontsize: 14,
                fontfamily: "bold",
              ),
            ],
          ),
          SizedBox(height: 10),
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          height: 78,
                          width: 71,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color(0XFFD9EBEB),
                          ),
                          child: Uihelper.CustomImage(
                            img: grocerykitchen[index]["img"].toString(),
                          ),
                        ),
                      ),
                      Uihelper.CustomText(
                        text: grocerykitchen[index]["text"].toString(),
                        color: Color(0XFF000000),
                        fontweight: FontWeight.normal,
                        fontsize: 10,
                      ),
                    ],
                  );
                },
                itemCount: grocerykitchen.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          height: 78,
                          width: 71,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color(0XFFD9EBEB),
                          ),
                          child: Uihelper.CustomImage(
                            img: secondgrocery[index]["img"].toString(),
                          ),
                        ),
                      ),
                      Uihelper.CustomText(
                        text: secondgrocery[index]["text"].toString(),
                        color: Color(0XFF000000),
                        fontweight: FontWeight.normal,
                        fontsize: 10,
                      ),
                    ],
                  );
                },
                itemCount: secondgrocery.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          Row(
            children: [
              SizedBox(width: 20),
              Uihelper.CustomText(
                text: "Snacks & Drink",
                color: Color(0XFF000000),
                fontweight: FontWeight.bold,
                fontsize: 14,
                fontfamily: "bold",
              ),
            ],
          ),
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          height: 78,
                          width: 71,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color(0XFFD9EBEB),
                          ),
                          child: Uihelper.CustomImage(
                            img: snacks[index]["img"].toString(),
                          ),
                        ),
                      ),
                      Uihelper.CustomText(
                        text: snacks[index]["text"].toString(),
                        color: Color(0XFF000000),
                        fontweight: FontWeight.normal,
                        fontsize: 10,
                      ),
                    ],
                  );
                },
                itemCount: snacks.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          Row(
            children: [
              SizedBox(width: 20),
              Uihelper.CustomText(
                text: "Household Essentials",
                color: Color(0XFF000000),
                fontweight: FontWeight.bold,
                fontsize: 14,
                fontfamily: "bold",
              ),
            ],
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          height: 78,
                          width: 71,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color(0XFFD9EBEB),
                          ),
                          child: Uihelper.CustomImage(
                            img: house[index]["img"].toString(),
                          ),
                        ),
                      ),

                    ],
                  );
                },
                itemCount: house.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
