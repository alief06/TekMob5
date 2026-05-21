import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Stack(
          children: [

            Positioned(
              left: -50,
              top: 100,
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  'ALIEF',
                  style: GoogleFonts.poppins(
                    fontSize: 100,
                    fontWeight: FontWeight.w900,
                    color: Colors.white.withValues(alpha: 0.9),
                    letterSpacing: 5,
                  ),
                ),
              ),
            ),
            

            Positioned(
              left: 20,
              top: 20,
              child: Row(
                children: [
                  const Icon(Icons.person_pin, color: AppColors.pastelYellow, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'M. Anang Alief Al Ikhsan Setiawan',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white.withValues(alpha: 0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            

            Positioned(
              top: 80,
              right: 20,
              width: MediaQuery.of(context).size.width * 0.5,
              child: Text(
                'Jurusan Sistem Informasi\n\nFlutter Developer Beginner.\nFocusing on UI/UX and mobile development.',
                textAlign: TextAlign.left,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
            ),


            Center(
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: AppColors.pastelYellow,
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, offset: Offset(4, 4)),
                    BoxShadow(color: Colors.black26, offset: Offset(8, 8)),
                  ],
                ),
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  'assets/images/profile.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.person, size: 80, color: Colors.black54),
                ),
              ),
            ),



            Positioned(
              bottom: 40,
              right: 30,
              child: _buildPixelatedButton(),
            ),
            

            Positioned(
              bottom: 120,
              left: 40,
              child: _buildPixelBlocks(),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildPixelatedButton() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [

          BoxShadow(color: Colors.black26, offset: Offset(3, 3)),
          BoxShadow(color: Colors.black26, offset: Offset(6, 6)),
        ]
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          Container(
            width: 10,
            height: 10,
            color: AppColors.deepPurple,
            margin: const EdgeInsets.only(right: 8),
          ),
          Text(
            'Start Now',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPixelBlocks() {
    return Row(
      children: List.generate(3, (index) => Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: Container(
          width: 15,
          height: 15,
          color: Colors.white.withValues(alpha: 0.2),
        ),
      )),
    );
  }
}
