import 'package:flutter/material.dart';
import 'widgets/info_card.dart';
import 'widgets/sticker_deco.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background diganti dengan gradient
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFC0CB), // pink muda
              Color(0xFFFFFFFF), // putih
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            const StickerDecoration(),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        'assets/images/profil.jpg',
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Febiola Kristin Aruan",
                      style: const TextStyle(
                        fontFamily: 'EBGaramond',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(
                      "241712059 | B1",
                      style: TextStyle(
                        fontFamily: 'EBGaramond',
                        fontSize: 14,
                        color: Color.fromARGB(255, 66, 62, 62),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const InfoCard(
                      icon: Icons.school,
                      title: "Universitas Sumatera Utara",
                      subtitle: "Teknik Informatika",
                    ),
                    const InfoCard(
                      icon: Icons.email,
                      title: "Email",
                      subtitle: "aruanfebiola13@gmail.com",
                    ),
                    const InfoCard(
                      icon: Icons.phone,
                      title: "No. Telepon",
                      subtitle: "+62 812-3456-7890",
                    ),
                    const InfoCard(
                      icon: Icons.favorite,
                      title: "Hobi",
                      subtitle: "Menonton film dan mendengar musik",
                    ),
                    const SizedBox(height: 25),

                    // bagian deskripsi diri
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Text(
                        "Halo! Aku Febiola, mahasiswi Teknik Informatika yang senang "
                        "mengeksplor dunia teknologi dan desain serta suka belajar hal baru, "
                        "terutama yang berkaitan dengan pengembangan aplikasi dan UI/UX. ",
                
                        style: TextStyle(
                          fontFamily: 'EBGaramond',
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
