import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/assets.dart';

class AuthenticationRootWidget extends StatefulWidget {
  const AuthenticationRootWidget({Key? key}) : super(key: key);

  @override
  State<AuthenticationRootWidget> createState() =>
      _AuthenticationRootWidgetState();
}

class _AuthenticationRootWidgetState extends State<AuthenticationRootWidget> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  // Onboarding content
  final List<String> _title = [
    "Stress free event booking",
    "Fast payment and easy ticketing",
    "Find your favourite shows",
  ];

  final List<String> _texts = [
    "Your key to hassle-free ticket booking to the hottest events in town",
    "Quick payments, no queues, enjoy more shows with ease",
    "Discover concerts, movies, and events tailored for you",
  ];

  final List<String> images = [
    AssetResources.ONBOARDING_1,
    AssetResources.ONBOARDING_2,
    AssetResources.ONBOARDING_3,
  ];

  final List<Color> backgroundColors = [
    Colors.blue.shade100,
    Colors.green.shade100,
    Colors.orange.shade100,
  ];

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _title.length;
        _pageController.jumpToPage(_currentIndex);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final sh = MediaQuery.of(context).size.height;
    final sw = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SizedBox(
        height: sh,
        child: Stack(
          children: [
            // PageView with images
            Container(
              height: 0.6 * sh,
              width: double.infinity,
              child: PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                onPageChanged: (value) {
                  setState(() {
                    _currentIndex = value;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    height: 0.6 * sh,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          backgroundColors[index],
                          backgroundColors[index].withOpacity(0.7),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: Image.asset(
                        images[index],
                        width: sw * 0.7,
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Content card
            Positioned(
              top: 0.52 * sh,
              child: Container(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: 40,
                ),
                margin: EdgeInsets.symmetric(horizontal: 22),
                width: 0.9 * sw,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                      color: const Color(0xFF909090).withAlpha(51),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      _title[_currentIndex],
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      _texts[_currentIndex],
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_currentIndex == _title.length - 1) {
                            // Last slide → navigate to login
                            Navigator.pushReplacementNamed(context, '/login');
                          } else {
                            setState(() {
                              _currentIndex =
                                  (_currentIndex + 1) % _title.length;
                              _pageController.jumpToPage(_currentIndex);
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red[700],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          _currentIndex == _title.length - 1
                              ? 'Get Started'
                              : 'Next',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Logo at top
            Align(
              alignment: Alignment.topCenter,
              child: SafeArea(
                child: Container(
                  margin: EdgeInsets.only(top: Platform.isIOS ? 0 : 20),
                  height: 100,
                  width: 150,
                  child: Image.asset(AssetResources.LOGO),
                ),
              ),
            ),

            // Page indicators
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: 100),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _title.length,
                    (index) => Container(
                      margin: EdgeInsets.only(right: 4),
                      height: 6,
                      width: index == _currentIndex ? 40.0 : 20.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: index == _currentIndex
                            ? AppColors.red[700]
                            : AppColors.red[200],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
