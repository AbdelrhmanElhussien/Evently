
import 'package:evently_app/home_screen/home_screen.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class OnboardingScreen extends StatefulWidget {
  static const String Onboardingscreen = 'OnboardingScreen';
  const OnboardingScreen({Key? key}) : super(key: key);
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Find Events That Inspire You',
      subtitle:
          'Dive into a world of events crafted to fit your unique interests. \nWhether you re into live music, art workshops, professional networking, or simply discovering new experiences, \nwe have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.',
    ),
    OnboardingPage(
      title: 'Effortless Event Planning',
      subtitle:
          'Take the hassle out of organizing events with our all-in-one planning tools.\n From setting up invites and managing RSVPs to scheduling reminders and coordinating details,\n we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.',
    ),
    OnboardingPage(
      title: 'Connect with Friends & Share\n Moments',
      subtitle:
          'Make every event memorable by sharing the experience with others.\n Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together.\n Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:Theme.of(context).appBarTheme.backgroundColor ,
        title: Image.asset(appAsstes.eventlyAppBarlogo),
        centerTitle: true,
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius:BorderRadius.circular(8) ,
                  border:Border.all(color: Theme.of(context).dividerColor)
                ),
                child: TextButton(
                  onPressed: () {
                      _navigateToHome();
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Theme.of(context).canvasColor,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index], index);
                },
              ),
            ),
            // Page Indicator

            // Navigation Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).canvasColor,
                    padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.008,
                      horizontal: size.width * 0.3,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {
                    if (_currentPage < _pages.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {

                      _navigateToHome();
                    }
                  },
                  child: Text(
                    _currentPage < _pages.length - 1 ? 'Next' : 'Get Started',
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page, int index) {

    return Container(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        // spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildIllustration(index),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => _buildIndicator(index == _currentPage),
            ),
          ),
          SizedBox(height: 20),
          if (page.title.isNotEmpty)
            Text(
              page.title,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.left,
            ),

          // Subtitle
          if (page.subtitle.isNotEmpty)
            Text(
              page.subtitle,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.left,
            ),
          SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildIllustration(int index) {
    var themeProvider = Provider.of<appThemeProvider>(context);
    return Expanded(
      child: Image.asset(
        index == 0
            ? themeProvider.isDark()?appAsstes.onBordingOneDarkMode:appAsstes.onBordingOne
            : index == 1
            ? themeProvider.isDark()?appAsstes.onBordingTwoDarkMode:appAsstes.onBordingTwo
            : index == 2
            ? themeProvider.isDark()?appAsstes.onBordingThreeDarkMode:appAsstes.onBordingThree
            : appAsstes.birthdayImg,
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    var themeProvider = Provider.of<appThemeProvider>(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 8.0,
      width: isActive ? 25.0 : 8.0,
      decoration: BoxDecoration(
        color: isActive
            ? Theme.of(context).canvasColor
            : themeProvider.isDark()?appcolorLightMode.InputsColorLightMode:appcolorDrakeMode.DisableColorDrakeMode,
        borderRadius: BorderRadius.circular(4.0),
      ),
    );
  }


  void _navigateToHome() {
    // Navigate to your home screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final String title;
  final String subtitle;

  OnboardingPage({required this.title, required this.subtitle});
}


// // Next/Finish Button
// TextButton(
// onPressed: () {
// if (_currentPage < _pages.length - 1) {
// _pageController.nextPage(
// duration: const Duration(milliseconds: 300),
// curve: Curves.easeInOut,
// );
// } else {
// // Navigate to home screen
// _navigateToHome();
// }
// },
// child: Text(
// _currentPage < _pages.length - 1 ? 'Next' : 'Finish',
// style: const TextStyle(
// color: Color(0xffE2BE7F),
// fontSize: 16,
// fontWeight: FontWeight.bold,
// ),
// ),
// ),
