import 'package:flutter/material.dart';
import 'lich_su_xem.dart';
import 'package:easy_localization/easy_localization.dart';

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Menu', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 🖼 Phần tiêu đề: Avatar + tên + email
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/images/avatar.png'),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Xuân Lam",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text("email@gmail.com",
                        style: TextStyle(color: Colors.grey, fontSize: 14)),
                    SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      child: Text("menu-chinh-sua-ho-so".tr()),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10),

          // 📋 Danh mục chính với nền có viền ngăn cách
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Material(
              color: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    buildMenuItem(
                        Icons.favorite, "menu-phim-yeu-thich".tr(), () {}),
                    buildDivider(),
                    buildMenuItem(Icons.history, "menu-lich-su-xem".tr(), () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LichSuXemScreen()),
                      );
                    }),
                    buildDivider(),
                    buildMenuItem(Icons.download, "menu-tai-xuong".tr(), () {}),
                    buildDivider(),
                    buildMenuItem(
                        Icons.dark_mode, "menu-che-do-toi".tr(), () {}),
                    buildDivider(),
                    buildMenuItem(
                        Icons.support_agent, "menu-ht-lh".tr(), () {}),
                    buildDivider(),
                    buildMenuItem(Icons.logout, "menu-dang-xuat".tr(), () {},
                        isLogout: true),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🛠 Widget danh mục menu có hiệu ứng nhấn rõ ràng
  Widget buildMenuItem(IconData icon, String title, VoidCallback onTap,
      {bool isLogout = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap, // Gọi hàm điều hướng khi nhấn
        splashColor: Colors.blue.withOpacity(0.3), // Màu hiệu ứng nhấn
        highlightColor: Colors.white.withOpacity(0.1), // Hiệu ứng nổi bật
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            children: [
              Icon(icon, color: isLogout ? Colors.red : Colors.white),
              SizedBox(width: 10),
              Expanded(
                child: Text(title,
                    style:
                        TextStyle(color: isLogout ? Colors.red : Colors.white)),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  // 📌 Widget tạo viền ngăn cách giữa các mục
  Widget buildDivider() {
    return Divider(color: Colors.grey[700], height: 1, thickness: 0.5);
  }
}
