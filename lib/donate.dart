import 'package:flutter/material.dart';

class DonateScreen extends StatelessWidget {
  const DonateScreen({super.key});

  // Warna utama yang digunakan dalam desain
  final Color _primaryColor = const Color(0xFF32C7B4);
  final Color _subTextColor = Colors.grey;
  
  // Placeholder untuk kartu Visa (menggunakan Icon karena tidak ada file)
  final Widget _visaCardPlaceholder = const Icon(Icons.credit_card, size: 80, color: Color(0xFF32C7B4));

  // Widget pembantu untuk indicator dot
  Widget _buildDotIndicator(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 8,
      width: 8,
      decoration: BoxDecoration(
        color: isActive ? _primaryColor : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar Custom
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
              color: _primaryColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // IconButton (back)
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context); // Kembali ke ExploreScreen
                    },
                  ),
                  // Text(DONATE)
                  const Text(
                    "DONATE",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  // IconButton (more)
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            
            // SingleChildScrollView
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    
                    // Bagian Atas (Header Donasi)
                    const Text(
                      "Make a donation to",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Detail Donasi
                    Column(
                      children: [
                        // Container → icon kamera
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: _primaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Text title donasi
                        const Text(
                          "Help Lorem ipsum 01",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Text deskripsi
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0),
                          child: Text(
                            "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: _subTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    // Garis putus-putus
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32.0),
                      child: Text(
                        " - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - ",
                        maxLines: 1,
                        style: TextStyle(
                          color: Colors.grey.shade300,
                          fontSize: 10,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                    
                    // Select Card (Pilih Metode Pembayaran)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        children: [
                          // Text("Select Card")
                          const Text(
                            "Select Card",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Container berisi Image.asset (kartu Visa - Placeholder)
                          Container(
                            height: 150,
                            width: 250,
                            decoration: BoxDecoration(
                              color: _primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.black12, width: 1),
                            ),
                            child: Center(child: _visaCardPlaceholder), // Placeholder
                          ),
                          const SizedBox(height: 8),
                          // Indicator
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildDotIndicator(true),
                              _buildDotIndicator(false),
                              _buildDotIndicator(false),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    // Select Amount (Input Nominal)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Select Amount",
                          hintStyle: TextStyle(
                            color: _primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 16.0),
                          // OutlineInputBorder dengan radius bulat
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: _primaryColor, width: 2),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                      ),
                    ),

                    // Tombol Confirm / Send Donation
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                      child: ElevatedButton(
                        onPressed: () {
                          // Aksi kirim donasi
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Send Donation",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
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