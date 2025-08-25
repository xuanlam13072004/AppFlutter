import 'package:flutter/material.dart';
import 'danh_sach_phim_bo.dart';
import '../phim_item.dart';
import 'package:easy_localization/easy_localization.dart';

class PhimBoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "phim-bo".tr(),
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
              children: danhSachPhimBo
                  .map((phim) => PhimItemMoi(phim: phim))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
