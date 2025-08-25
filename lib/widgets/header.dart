import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class CustomHeader extends StatefulWidget implements PreferredSizeWidget {
  @override
  _CustomHeaderState createState() => _CustomHeaderState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _CustomHeaderState extends State<CustomHeader> {
  TextEditingController _searchController = TextEditingController();
  String _searchText = "";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blueGrey[900],
      title: Row(
        children: [
          Image.asset(
            'assets/images/anime-chill.png', // Đường dẫn đến logo của bạn
            height: 50, // Kích thước logo
          ),
          Expanded(child: _buildSearchBar()), // Thanh tìm kiếm thu nhỏ lại
        ],
      ),
      actions: [
        _buildLanguageButton(context), // Nút thay đổi ngôn ngữ
        SizedBox(width: 10),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 35, // Giảm chiều cao của thanh tìm kiếm
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15), // Bo tròn hơn
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: "header-timkiem".tr(), // Dịch chuỗi tìm kiếm
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 5), // Giảm padding
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchText.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildLanguageButton(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.language, color: Colors.white),
      onPressed: () {
        Locale newLocale = context.locale.languageCode == 'en'
            ? Locale('vi', 'VN')
            : Locale('en', 'US');
        context.setLocale(newLocale);

        // Gọi setState để cập nhật lại toàn bộ trang
        setState(() {});
      },
    );
  }
}
