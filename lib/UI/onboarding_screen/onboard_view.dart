import 'package:buildtrace/UI/onboarding_screen/onboard_view_model.dart';
import 'package:flutter/material.dart';

class Onboardscreen extends StatefulWidget {
  const Onboardscreen({super.key});

  @override
  State<Onboardscreen> createState() => _OnboardscreenState();
}

class _OnboardscreenState extends State<Onboardscreen> {
  final PageController _controller = PageController();
  int currentpage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF43cea2), // Aqua Green
              Color(0xFF185a9d), // Deep Blue-Green
              Color(0xFF2ecc71), // Fresh Green
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: onboardingdata.length,
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    currentpage = index;
                  });
                },

                itemBuilder: (context, index) {
                  final data = onboardingdata[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        "https://cdn.pixabay.com/photo/2016/10/18/05/52/android-logo-1749407_1280.png",
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 20),
                      Text(
                        data.title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        textAlign: TextAlign.center,
                        data.desc,
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ],
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(onboardingdata.length, (index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: currentpage == index ? 20 : 8,
                  decoration: BoxDecoration(
                    color: currentpage == index ? Colors.green : Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),

            SizedBox(height: 20),
            // Button
            currentpage == onboardingdata.length - 1
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 16,
                      ),
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 6, // thoda shadow
                      shadowColor: Colors.greenAccent.withOpacity(0.5),
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text(
                      "JOIN NOW",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  )
                : SizedBox(height: 50),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
