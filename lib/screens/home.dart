import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/drawer.dart';
import '../widgets/bottom_nav_bar.dart';
import '../screens/thong_bao.dart';
import '../screens/thanh_vien.dart';
import '../screens/menu.dart';
import '../widgets/phimhot/phim_hot.dart';
import '../widgets/phimmoi/phim_moi.dart';
import '../widgets/phimtrung/phim_trung.dart';
import '../widgets/phimnhat/phim_nhat.dart';
import '../widgets/phimbo/phim_bo.dart';
import '../widgets/phimle/phim_le.dart';
import '../widgets/tatcaphim/tat_ca_phim.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  PageController _pageController = PageController();

  void _onItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Chuyển danh sách _pages vào build() để nó cập nhật khi đổi ngôn ngữ
    final List<Widget> _pages = [
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            PhimHotWidget(),
            SizedBox(height: 20),
            PhimMoiWidget(),
            SizedBox(height: 20),
            PhimTrungWidget(),
            SizedBox(height: 20),
            PhimNhatWidget(),
            SizedBox(height: 20),
            PhimLeWidget(),
            SizedBox(height: 20),
            PhimBoWidget(),
            SizedBox(height: 20),
            TatCaPhimWidget(), // Danh sách tất cả phim
            SizedBox(height: 20), // Để tránh bị che bởi bottom nav
          ],
        ),
      ),
      ThongBaoScreen(),
      ProfileScreen(),
      MenuScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      drawer: CustomDrawer(),
      appBar: CustomHeader(),
      body: PageView(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(), // Không cho vuốt ngang
        children: _pages,
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}
