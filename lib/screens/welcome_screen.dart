import 'package:flutter/material.dart';
import 'package:shopping_app/screens/signin_screen.dart';
import 'package:shopping_app/screens/signup_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isHoveringLocalImage = false;
  bool isHoveringOnlineImage = false;
  bool isHoveringTitle = false;
  bool isHoveringSubtitle = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6B8CFF), Color(0xFF8B7FCC)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40),
                MouseRegion(
                  onEnter: (_) => setState(() => isHoveringTitle = true),
                  onExit: (_) => setState(() => isHoveringTitle = false),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    transform: Matrix4.identity()
                      ..translate(0.0, isHoveringTitle ? -5.0 : 0.0),
                    child: Text(
                      'ShopCraft',
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Suwannaphum',
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                MouseRegion(
                  onEnter: (_) => setState(() => isHoveringSubtitle = true),
                  onExit: (_) => setState(() => isHoveringSubtitle = false),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    transform: Matrix4.identity()
                      ..translate(0.0, isHoveringSubtitle ? -3.0 : 0.0),
                    child: Text(
                      'Your Premium Shopping Experience',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white.withOpacity(0.9),
                        fontFamily: 'Suwannaphum',
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 60),
                Container(
                  height: 220,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: BouncingScrollPhysics(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(width: 20),
                        MouseRegion(
                          onEnter: (_) =>
                              setState(() => isHoveringLocalImage = true),
                          onExit: (_) =>
                              setState(() => isHoveringLocalImage = false),
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeOutCubic,
                            transform: Matrix4.identity()
                              ..translate(
                                0.0,
                                isHoveringLocalImage ? -10.0 : 0.0,
                              )
                              ..scale(isHoveringLocalImage ? 1.05 : 1.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                    isHoveringLocalImage ? 0.4 : 0.2,
                                  ),
                                  blurRadius: isHoveringLocalImage ? 25 : 15,
                                  offset: Offset(
                                    0,
                                    isHoveringLocalImage ? 10 : 5,
                                  ),
                                  spreadRadius: isHoveringLocalImage ? 3 : 0,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                'assets/images/product5.png',
                                width: 260,
                                height: 180,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 260,
                                    height: 180,
                                    color: Color(0xFF4A6B6B),
                                    child: Icon(
                                      Icons.shopping_bag,
                                      size: 80,
                                      color: Colors.white.withOpacity(0.7),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 30),
                        MouseRegion(
                          onEnter: (_) =>
                              setState(() => isHoveringOnlineImage = true),
                          onExit: (_) =>
                              setState(() => isHoveringOnlineImage = false),
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeOutCubic,
                            transform: Matrix4.identity()
                              ..translate(
                                0.0,
                                isHoveringOnlineImage ? -10.0 : 0.0,
                              )
                              ..scale(isHoveringOnlineImage ? 1.05 : 1.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                    isHoveringOnlineImage ? 0.4 : 0.2,
                                  ),
                                  blurRadius: isHoveringOnlineImage ? 25 : 15,
                                  offset: Offset(
                                    0,
                                    isHoveringOnlineImage ? 10 : 5,
                                  ),
                                  spreadRadius: isHoveringOnlineImage ? 3 : 0,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=500&h=350&fit=crop',
                                width: 260,
                                height: 180,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        width: 260,
                                        height: 180,
                                        color: Color(0xFF1a1a2e),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 260,
                                    height: 180,
                                    color: Color(0xFF1a1a2e),
                                    child: Icon(
                                      Icons.code,
                                      size: 80,
                                      color: Colors.white.withOpacity(0.7),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUpScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0xFF7B68EE),
                        padding: EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Suwannaphum',
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignInScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0xFF7B68EE),
                        padding: EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Suwannaphum',
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
