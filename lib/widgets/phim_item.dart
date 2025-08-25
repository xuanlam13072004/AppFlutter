import 'package:flutter/material.dart';
import '../screens/chi_tiet_phim.dart';
import 'package:easy_localization/easy_localization.dart';

class PhimItemMoi extends StatelessWidget {
  final Map<String, dynamic> phim;

  PhimItemMoi({required this.phim});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          EdgeInsets.symmetric(horizontal: 5), // Tạo khoảng cách giữa các phim
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChiTietPhimScreen(phim: phim),
            ),
          );
        },
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.center, // Canh giữa các phần tử
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8), // Giữ góc bo tròn
              child: Image.asset(
                phim["image"],
                fit: BoxFit.cover,
                width: 90, // Giảm kích thước ảnh
                height: 130,
              ),
            ),
            SizedBox(height: 5), // Khoảng cách giữa ảnh và tên phim
            Container(
              width: 90, // Đảm bảo độ rộng bằng với ảnh
              child: Text(
                phim["title"]!
                    .toString()
                    .tr(), // ✅ Đảm bảo title là String trước khi dịch
                style: TextStyle(color: Colors.white, fontSize: 10),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
