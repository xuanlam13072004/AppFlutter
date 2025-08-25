import 'package:flutter/material.dart';
import 'danh_sach_phim_hot.dart';
import 'phim_hot_item.dart';
import 'package:easy_localization/easy_localization.dart';

class PhimHotWidget extends StatefulWidget {
  @override
  _PhimHotWidgetState createState() => _PhimHotWidgetState();
}

class _PhimHotWidgetState extends State<PhimHotWidget> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.4, // Giảm để các phim gần nhau hơn
      initialPage: danhSachPhimHot.length * 10,
    );

    // Đảm bảo phim ở giữa sẽ được scale lớn hơn ngay khi mở ứng dụng
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "phim-hot".tr(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
        ), // Giảm khoảng cách với danh sách phim
        SizedBox(
          height: 220, // Giảm chiều cao để sát phần trên hơn
          child: PageView.builder(
            controller: _pageController,
            itemBuilder: (context, index) {
              int realIndex = index % danhSachPhimHot.length;
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.2))
                        .clamp(0.8, 1.6); // Tăng scale của phim trung tâm
                  } else {
                    // Khi khởi động, phim trung tâm sẽ tự động scale lớn hơn
                    value = index == _pageController.initialPage ? 1.6 : 0.8;
                  }
                  return Transform.scale(
                    scale: value,
                    child: child,
                  );
                },
                child: PhimItem(phim: danhSachPhimHot[realIndex]),
              );
            },
          ),
        ),
      ],
    );
  }
}
