import 'package:bookshop/components/my_card.dart';
import 'package:bookshop/components/my_horizon.dart';
import 'package:bookshop/pages/page_three.dart';
import 'package:flutter/material.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan.shade400,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  children: [
                    MyHorizon(color: Colors.yellow),
                    MyHorizon(color: Colors.grey),
                    MyHorizon(color: Colors.grey),
                    MyHorizon(color: Colors.grey),
                    MyHorizon(color: Colors.grey),
                  ],
                ),
              ),
              SizedBox(height: 48),
              Align(
                alignment: AlignmentGeometry.topLeft,
                child: Text(
                  "Choose Your language",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              Text(
                "Please select your preferred language to enhance your reading experience",
                style: TextStyle(color: Colors.white),
              ),

              SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  children: [
                    SizedBox(height: 15),
                    MyCard(text: "English"),
                    SizedBox(height: 25),
                    MyCard(text: "Somali"),
                    SizedBox(height: 25),
                    MyCard(text: "Arabic"),
                    SizedBox(height: 25),
                    MyCard(text: "Oromo"),
                    SizedBox(height: 25),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 300.0, bottom: 25),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PageThree()),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.cyanAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 100,
                      vertical: 15,
                    ),
                    child: Text(
                      "Let's Get Started",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
