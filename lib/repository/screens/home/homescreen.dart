import 'package:flutter/material.dart';

import '../../widgets/uihelper.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    var data = [
      {"img": "diya.png", "text": "Lights, Diyas & \n Candles"},
      {"img": "gift.png", "text": "Diwali Gifts"},
      {"img": "game.png", "text": "Appliances & \n Gadgets"},
      {"img": "tv.png", "text": "Home & \n Living"},
    ];
    var maal = [
      {"img": "lamp.png", "text": "Golden Glass \n Wooden Lid Candle (Oudh)"},
      {"img": "mitha.png", "text": "Royal Gulab Jamun \n By Bikano"},
      {"img": "ladki.png", "text": "Bikaji Bhujia "},
    ];
    var grocerykitchen = [
      {"img": "veg.png", "text": "Vegetables & \nFruits"},
      {"img": "rice and ataa.png", "text": "Ataa, Dal & \nRice"},
      {"img": "oil,ghee.png", "text": "Oil, Ghee & \nMasala"},
      {"img": "dairy.png", "text": "Dairy, Bread & \nMilk"},
      {"img": "bakery.png", "text": "Biscuits & \nBakery"},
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
                color: Color(0XFFEC0505),
                child: Column(
                  children: [
                    SizedBox(height: 30),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Uihelper.CustomText(
                          text: "Blinkit in",
                          color: Colors.white,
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
                          color: Colors.white,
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
                          color: Colors.white,
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                        ),
                        Uihelper.CustomText(
                          text: "- 722 G, Omega City, Kharar",
                          color: Colors.white,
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
          Container(
            height: 1,
            width: double.infinity,
            color: Colors.white,
          ), // container create krne ke liye hai
          Container(
            height: 196,
            width: double.infinity, // width infinty tk jyege
            color: Color(0XFFEC0505),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // center mai align krne ke liye
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment
                      .spaceEvenly, //even space dene ke liye hai yeh
                  children: [
                    Uihelper.CustomImage(img: "c1.png"),
                    Uihelper.CustomImage(img: "c2.png"),
                    Uihelper.CustomText(
                      text: "Mega Diwali Sale",
                      color: Colors.white,
                      fontweight: FontWeight.bold,
                      fontsize: 20,
                      fontfamily: "bold",
                    ),
                    Uihelper.CustomImage(img: "c2.png"),
                    Uihelper.CustomImage(img: "c1.png"),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 10,
                            top: 1,
                            bottom: 1,
                          ),
                          child: Container(
                            height: 108,
                            width: 86,
                            decoration: BoxDecoration(
                              color: Color(0XFFEAD3D3),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Uihelper.CustomText(
                                  text: data[index]["text"].toString(),
                                  color: Colors.black,
                                  fontweight: FontWeight.bold,
                                  fontsize: 10,
                                ),
                                Uihelper.CustomImage(
                                  img: data[index]["img"].toString(),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      itemCount: data.length,
                      scrollDirection: Axis.horizontal,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          clipBehavior: Clip.antiAlias,
                          height: 108,
                          width: 93,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Uihelper.CustomImage(
                            img: maal[index]["img"].toString(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Uihelper.CustomText(
                          text: maal[index]["text"].toString(),
                          color: Colors.black,
                          fontweight: FontWeight.bold,
                          fontsize: 8,
                        ),
                      ),
                      SizedBox(height: 5,),
                      Padding(
                        padding: const EdgeInsets.only(right: 40),
                        child: Row(children: [
                          Uihelper.CustomImage(img: "time.png"),
                          Uihelper.CustomText(text: "16 MINS", color: Color(0XFF9C9C9C), fontweight: FontWeight.normal, fontsize: 10),
                        ],),
                      ),
                      SizedBox(height: 5,),
                      Padding(
                        padding: const EdgeInsets.only(right: 50),
                        child: Row(children: [
                          Uihelper.CustomImage(img: "rs.png"),
                          Uihelper.CustomText(text: "79", color: Colors.black, fontweight: FontWeight.bold, fontsize: 15,fontfamily: "bold"),
                        ],),
                      )
                    ],
                  );
                },
                itemCount: maal.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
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
          ),          SizedBox(height: 10),

          Expanded(
            flex: 1,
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
        ],
      ),
    );
  }
}
