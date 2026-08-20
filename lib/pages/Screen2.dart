import'package:flutter/material.dart';

class Screen2 extends StatefulWidget{
const Screen2({super.key});

@override
State<Screen2> createState()=>_Screen2State();

}
class _Screen2State extends State<Screen2>{
final PageController _pageController = PageController(viewportFraction: 0.85);
int _currentIndex=0;

void _onSkipPressed() {
  _pageController.animateToPage(
    _pages.length - 1,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

void _onNextPressed() {
  if (_currentIndex < _pages.length - 1) {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}

final List<Map<String,String>> _pages=[
  {
    'image':'assets/images/house image 1.jpg',
    'title':'Welcome to Luxeyline',
    'description':'Luxeyline is a leading provider of high-quality products and services, dedicated to enhancing your lifestyle and well-being.',
  },
  {
    'image':'assets/images/house image 2.jpg',
    'title':'Discover Our Products',
    'description':'Explore our wide range of products, carefully curated to meet your needs and preferences. From fashion to home essentials, we have it all.',
  },
  {
    'image':'assets/images/house image 3.jpg',
    'title':'Experience Exceptional Service',
    'description':'Our commitment to exceptional customer service ensures that your experience with Luxeyline is seamless and enjoyable. We value your satisfaction above all else.',
  },
];

@override
  Widget build(BuildContext context) {
    bool isLastPage = _currentIndex == _pages.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar: Skip Button
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Align(
                alignment: Alignment.topRight,
                child: SizedBox(
                  height: 36,
                  child: !isLastPage
                      ? TextButton(
                          onPressed: _onSkipPressed,
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF1E8E4D),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Image Slider (PageView)
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final item = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: AspectRatio(
                        aspectRatio: 1.0,
                        child: Image.network(
                          item['image']!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Indicator Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3.0),
                  height: 6,
                  width: _currentIndex == index ? 8 : 6,
                  decoration: BoxDecoration(
                    color: _currentIndex == index
                        ? const Color(0xFF1E8E4D)
                        : const Color(0xFFDCDCDC),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Title & Description Text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                children: [
                  Text(
                    _pages[_currentIndex]['title']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _pages[_currentIndex]['description']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Continue / Get Started Action Button
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _onNextPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E8E4D),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    isLastPage ? 'Get Started' : 'Continue',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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