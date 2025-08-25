import 'package:flutter/material.dart';
import 'danh_sach_phim_moi.dart';
import '../phim_item.dart';
import 'package:easy_localization/easy_localization.dart';

class PhimMoiWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "phim-moi".tr(),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
        ),
        SizedBox(height: 10),
        Container(
          height: 155, // Chiều cao cố định cho danh sách ngang
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: danhSachPhimMoi
                  .map((phim) => PhimItemMoi(phim: phim))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
