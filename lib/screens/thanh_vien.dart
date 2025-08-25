import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTitle("thanh-vien".tr()),
              SizedBox(height: 24),
              _buildInfoText(
                  "thanh-vien-truong".tr(), "thanh-vien-ten-truong".tr()),
              _buildInfoText("thanh-vien-mon".tr(), "thanh-vien-ten-mon".tr()),
              _buildInfoText("thanh-vien-lop".tr(), 'N01'),
              _buildInfoText("thanh-vien-giao-vien".tr(), 'Nguyễn Xuân Quế'),
              _buildInfoText(
                  "thanh-vien-de-tai".tr(), "thanh-vien-ten-de-tai".tr()),
              SizedBox(height: 24),
              _buildTitle("thanh-vien-thong-tin".tr()),
              SizedBox(height: 16),
              _buildTableHeader(),
              _buildDivider(),
              _buildTableRow('Nguyễn Xuân Lam', '22010042'),
              _buildDivider(),
              _buildTableRow('Vũ Duy Bình', '22010004'),
              _buildDivider(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfoText(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: RichText(
        text: TextSpan(
          style: TextStyle(color: Colors.white, fontSize: 18),
          children: [
            TextSpan(
              text: '$label ',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            TextSpan(text: value, style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  Widget _buildTableHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildTableText("thanh-vien-ten".tr(), true),
        _buildTableText("thanh-vien-mssv".tr(), true),
      ],
    );
  }

  Widget _buildTableRow(String name, String id) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTableText(name, false),
          _buildTableText(id, false),
        ],
      ),
    );
  }

  Widget _buildTableText(String text, bool isHeader) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white,
        fontSize: isHeader ? 20 : 18,
        fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(color: Colors.grey[600], thickness: 0.8);
  }
}
