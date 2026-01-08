import 'package:bookshop/components/my_box.dart';
import 'package:bookshop/components/my_horizon.dart';
import 'package:bookshop/pages/page_two.dart';
import 'package:flutter/material.dart';

class PageThree extends StatelessWidget {
  const PageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan.shade400,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Center(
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
                    "What types of books are you interested in?",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                SizedBox(height: 100),

                Row(
                  children: [
                    MyBox(height: 150, width: 100),
                    SizedBox(width: 5),
                    MyBox(width: 150, height: 230),
                    SizedBox(width: 5),
                    MyBox(height: 150, width: 100),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 300.0, bottom: 25),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PageTwo()),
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
      ),
    );
  }
}
