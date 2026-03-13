import 'package:flutter/material.dart';

void main() {
  runApp(const TalingchanTrackerApp());
}

class TalingchanTrackerApp extends StatelessWidget {
  const TalingchanTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Talingchan Magic Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
      ),
      home: const TrackerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  bool _normalMagicUsed = false;
  bool _modMagicUsed = false;
  bool _landMagicUsed = false;
  bool _reactMagicUsed = false;

  void _resetTurn() {
    setState(() {
      _normalMagicUsed = false;
      _modMagicUsed = false;
      _landMagicUsed = false;
      _reactMagicUsed = false;
    });
  }

  // ปรับปรุงฟังก์ชันปุ่ม: ให้ปรับขนาดฟอนต์และระยะห่างอัตโนมัติตามพื้นที่
  Widget _buildMagicButton({
    required String title,
    required String imagePath,
    required bool isUsed,
    required VoidCallback onPressed,
    required Color activeColor,
  }) {
    Widget cardImage = Image.asset(
      imagePath,
      height: 50,
      width: 50,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Icon(
        Icons.image_not_supported,
        size: 40,
        color: Colors.white54,
      ),
    );

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isUsed ? const Color(0xFF3A3A3A) : activeColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
              side: BorderSide(
                color: isUsed ? Colors.transparent : Colors.white24,
                width: 2,
              ),
            ),
            elevation: isUsed ? 0 : 6,
          ),
          onPressed: isUsed ? null : onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isUsed
                  ? ColorFiltered(
                      colorFilter: const ColorFilter.matrix(<double>[
                        0.2126,
                        0.7152,
                        0.0722,
                        0,
                        0,
                        0.2126,
                        0.7152,
                        0.0722,
                        0,
                        0,
                        0.2126,
                        0.7152,
                        0.0722,
                        0,
                        0,
                        0,
                        0,
                        0,
                        1,
                        0,
                      ]),
                      child: Opacity(opacity: 0.5, child: cardImage),
                    )
                  : cardImage,
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  isUsed ? '$title\n(Used)' : title,
                  style: TextStyle(
                    fontSize: 20, // ปรับขนาดลงเล็กน้อยเพื่อให้พอดีกับแนวนอน
                    fontWeight: FontWeight.bold,
                    color: isUsed ? Colors.grey[500] : Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // วิดเจ็ตแยกสำหรับปุ่ม Reset เพื่อลดความซ้ำซ้อนของโค้ด
  Widget _buildResetButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange[800],
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
        ),
        onPressed: _resetTurn,
        icon: const Icon(Icons.refresh, color: Colors.white, size: 28),
        label: const Text(
          'RESET TURN',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Battle of Talingchan Magic Tracker',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.black87,
        centerTitle: true,
      ),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            // ระบบตรวจสอบเงื่อนไข: หากเป็นแนวตั้ง ให้ทำงานตามบล็อกนี้
            if (orientation == Orientation.portrait) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildMagicButton(
                    title: 'Normal Magic',
                    imagePath: 'assets/images/normal.png',
                    isUsed: _normalMagicUsed,
                    activeColor: const Color(0xFF2C5F2D),
                    onPressed: () => setState(() => _normalMagicUsed = true),
                  ),
                  _buildMagicButton(
                    title: 'React Magic',
                    imagePath: 'assets/images/react.png',
                    isUsed: _reactMagicUsed,
                    activeColor: const Color(0xFF1E3A8A),
                    onPressed: () => setState(() => _reactMagicUsed = true),
                  ),
                  _buildMagicButton(
                    title: 'Mod Magic',
                    imagePath: 'assets/images/mod.png',
                    isUsed: _modMagicUsed,
                    activeColor: const Color(0xFF971B1E),
                    onPressed: () => setState(() => _modMagicUsed = true),
                  ),
                  _buildMagicButton(
                    title: 'Land Magic',
                    imagePath: 'assets/images/land.png',
                    isUsed: _landMagicUsed,
                    activeColor: const Color(0xFFB08D57),
                    onPressed: () => setState(() => _landMagicUsed = true),
                  ),
                  _buildResetButton(),
                ],
              );
            }
            // ระบบตรวจสอบเงื่อนไข: หากเป็นแนวนอน ให้แบ่งเป็น 3 แถวตามที่คุณต้องการ
            else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // แถวที่ 1 (บนสุด)
                  Expanded(
                    child: Row(
                      children: [
                        _buildMagicButton(
                          title: 'Normal Magic',
                          imagePath: 'assets/images/normal.png',
                          isUsed: _normalMagicUsed,
                          activeColor: const Color(0xFF2C5F2D),
                          onPressed: () =>
                              setState(() => _normalMagicUsed = true),
                        ),
                        _buildMagicButton(
                          title: 'React Magic',
                          imagePath: 'assets/images/react.png',
                          isUsed: _reactMagicUsed,
                          activeColor: const Color(0xFF1E3A8A),
                          onPressed: () =>
                              setState(() => _reactMagicUsed = true),
                        ),
                      ],
                    ),
                  ),
                  // แถวที่ 2 (กลาง)
                  Expanded(
                    child: Row(
                      children: [
                        _buildMagicButton(
                          title: 'Mod Magic',
                          imagePath: 'assets/images/mod.png',
                          isUsed: _modMagicUsed,
                          activeColor: const Color(0xFF971B1E),
                          onPressed: () => setState(() => _modMagicUsed = true),
                        ),
                        _buildMagicButton(
                          title: 'Land Magic',
                          imagePath: 'assets/images/land.png',
                          isUsed: _landMagicUsed,
                          activeColor: const Color(0xFFB08D57),
                          onPressed: () =>
                              setState(() => _landMagicUsed = true),
                        ),
                      ],
                    ),
                  ),
                  // แถวที่ 3 (ล่างสุด) - ปุ่ม Reset แบบเต็มจอ
                  _buildResetButton(),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
