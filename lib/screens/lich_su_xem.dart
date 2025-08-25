import 'package:flutter/material.dart';
import '../widgets/danh_sach_lich_su_xem.dart';
import 'chi_tiet_phim.dart'; // Import màn hình chi tiết phim
import 'package:easy_localization/easy_localization.dart';

class LichSuXemScreen extends StatefulWidget {
  @override
  _LichSuXemScreenState createState() => _LichSuXemScreenState();
}

class _LichSuXemScreenState extends State<LichSuXemScreen> {
  List<Map<String, dynamic>> _lichSuXem =
      List.from(danhSachLichSuXem); // Sao chép danh sách để có thể chỉnh sửa

  // 🗑 Hàm xóa một phim khỏi lịch sử
  void _xoaPhimKhoiLichSu(int index) {
    setState(() {
      _lichSuXem.removeAt(index);
    });
  }

  // 🗑 Hàm xóa toàn bộ lịch sử xem
  void _xoaTatCaLichSu() {
    setState(() {
      _lichSuXem.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212), // Màu nền tối
      appBar: AppBar(
        title: Text("menu-lich-su-xem".tr(),
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        actions: [
          if (_lichSuXem.isNotEmpty) // Chỉ hiển thị nếu có lịch sử
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: _xoaTatCaLichSu, // Xóa toàn bộ lịch sử
            ),
        ],
      ),
      body: _lichSuXem.isEmpty
          ? Center(
              child: Text(
                "history".tr(),
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: _lichSuXem.length,
              itemBuilder: (context, index) {
                final phim = _lichSuXem[index];
                return GestureDetector(
                  onTap: () {
                    // Chuyển sang trang chi tiết phim
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChiTietPhimScreen(phim: phim),
                      ),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        // Ảnh bìa phim
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            phim["image"] ?? "assets/images/default.jpg",
                            width: 100,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 12),
                        // Thông tin phim
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                phim["title"]!.toString().tr(),
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Text(
                                phim["lastWatched"]!.toString().tr(),
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                              SizedBox(height: 4),
                              // Thanh tiến độ xem
                              LinearProgressIndicator(
                                value: (phim["progress"] ?? 0) / 100,
                                backgroundColor: Colors.grey[800],
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFFb49149)), // Vàng đồng
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12),
                        // Nút xóa riêng lẻ
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _xoaPhimKhoiLichSu(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
