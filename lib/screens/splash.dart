import 'package:flutter/material.dart';
import 'package:smart_laundry/screens/login.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF5FE),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Image.asset('lib/assets/logo.png', width: 42, height: 42),
                      // const Text(
                      //   'Welcome Screen',
                      //   style: TextStyle(
                      //     fontSize: 24,

                      //     fontWeight: FontWeight.w900,
                      //     color: Color(0xFF093A9F),
                      //   ),
                      // ),
                      const SizedBox(height: 30),
                      Image.asset('lib/assets/laundry.png', width: 240),
                      const SizedBox(height: 30),
                      const Text(
                        'Kelola laundry lebih mudah',
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 24,

                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Transaksi cepat, operasional tertata',

                        style: TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        ),
                        
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF093A9F),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),

                          padding: const EdgeInsets.symmetric(
                            horizontal: 100,
                            vertical: 15,
                          ),
                        ),

                        child: const Text(
                          'Masuk',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Untuk Owner dan Staff',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
