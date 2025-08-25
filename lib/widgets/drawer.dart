import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../screens/drawer/drawer_phim_moi.dart';
import '../screens/drawer/drawer_phim_hot.dart';
import '../screens/drawer/drawer_phim_nhat.dart';
import '../screens/drawer/drawer_phim_trung.dart';
import '../screens/drawer/drawer_phim_bo.dart';
import '../screens/drawer/drawer_phim_le.dart';

class CustomDrawer extends StatefulWidget {
  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  String selectedCategory = "";

  void _selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });

    // Đóng Drawer
    Navigator.pop(context);

    // Điều hướng dựa trên danh mục được chọn
    switch (category) {
      case "drawer-phim-moi":
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => TatCaPhimMoiWidget()));
        break;
      case "drawer-phim-hot":
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => TatCaPhimHotWidget()));
        break;
      case "drawer-phim-nhat":
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => TatCaPhimNhatWidget()));
        break;
      case "drawer-phim-trung":
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => TatCaPhimTrungWidget()));
        break;
      case "drawer-phim-bo":
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => TatCaPhimBoWidget()));
        break;
      case "drawer-phim-le":
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => TatCaPhimLeWidget()));
        break;
      default:
        print("Không có trang phù hợp!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header của Drawer
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blueGrey[900]),
            child: Center(
              child: Text(
                "drawer-title"
                    .tr(), // 🔹 Thêm key "drawer-title" vào file JSON nếu cần
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Danh sách các mục trong Drawer
          _buildDrawerItem(Icons.new_releases, "drawer-phim-moi"),
          _buildDrawerItem(Icons.local_fire_department, "drawer-phim-hot"),
          _buildDrawerItem(Icons.animation, "drawer-phim-nhat"),
          _buildDrawerItem(Icons.movie_creation, "drawer-phim-trung"),
          _buildDrawerItem(Icons.tv, "drawer-phim-bo"),
          _buildDrawerItem(Icons.movie, "drawer-phim-le"),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String key) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueGrey[900]),
      title: Text(key.tr(), style: TextStyle(fontSize: 16)),
      tileColor: selectedCategory == key ? Colors.blueGrey[100] : null,
      onTap: () => _selectCategory(key),
    );
  }
}
