import 'package:flutter/material.dart';
import '../widgets/danh_sach_thong_bao.dart';
import 'package:easy_localization/easy_localization.dart';

class ThongBaoScreen extends StatefulWidget {
  @override
  _ThongBaoScreenState createState() => _ThongBaoScreenState();
}

class _ThongBaoScreenState extends State<ThongBaoScreen> {
  // ✅ Đánh dấu tất cả thông báo là đã đọc
  void _markAllAsRead() {
    setState(() {
      for (var tb in danhSachThongBao) {
        tb["isRead"] = true;
      }
      thongBaoChuaDoc.value = 0; // Cập nhật số thông báo chưa đọc
    });
  }

  // 🗑 Xóa tất cả thông báo
  void _clearAllNotifications() {
    setState(() {
      danhSachThongBao.clear();
      thongBaoChuaDoc.value = 0; // Cập nhật số thông báo chưa đọc
    });
  }

  // ✅ Xóa một thông báo cụ thể
  void _removeNotification(int index) {
    setState(() {
      if (!danhSachThongBao[index]["isRead"]) {
        thongBaoChuaDoc
            .value--; // Giảm số thông báo chưa đọc nếu xóa thông báo chưa đọc
      }
      danhSachThongBao.removeAt(index);
    });
  }

  // ✅ Hiệu ứng khi nhấn vào thông báo
  void _onTapNotification(int index) {
    setState(() {
      if (!danhSachThongBao[index]["isRead"]) {
        danhSachThongBao[index]["isRead"] = true;
        thongBaoChuaDoc.value--; // Giảm số thông báo chưa đọc
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("notification-you-have-opened".tr() +
            " " +
            "${danhSachThongBao[index]["title"]!.toString().tr()}"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("notification".tr(), style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        actions: [
          if (danhSachThongBao.isNotEmpty)
            IconButton(
              icon: Icon(Icons.done_all, color: Colors.green),
              onPressed: _markAllAsRead,
              tooltip: "Đánh dấu tất cả đã đọc",
            ),
          if (danhSachThongBao.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: _clearAllNotifications,
              tooltip: "Xóa tất cả",
            ),
        ],
      ),
      body: danhSachThongBao.isEmpty
          ? Center(
              child: Text(
                "notification-no-notifications.".tr(),
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: danhSachThongBao.length,
              itemBuilder: (context, index) {
                final thongBao = danhSachThongBao[index];

                return GestureDetector(
                  onTap: () => _onTapNotification(index),
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: thongBao["isRead"]
                            ? Colors.transparent
                            : Color(0xFFb49149),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        // ✅ Biểu tượng tùy loại thông báo
                        Icon(
                          thongBao["type"] == "new_movie"
                              ? Icons.movie
                              : thongBao["type"] == "update"
                                  ? Icons.update
                                  : Icons.warning,
                          color: Colors.white,
                          size: 28,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                thongBao["title"]!
                                    .toString()
                                    .tr(), // ✅ Đảm bảo title là String trước khi dịch
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: !thongBao["isRead"]
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                thongBao["content"]!
                                    .toString()
                                    .tr(), // ✅ Đảm bảo title là String trước khi dịch
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 14),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    thongBao["time"]!
                                        .toString()
                                        .tr(), // ✅ Đảm bảo title là String trước khi dịch
                                    style: TextStyle(
                                        color: Colors.grey[500], fontSize: 12),
                                  ),
                                  TextButton(
                                    onPressed: () => _onTapNotification(index),
                                    child: Text(
                                      thongBao["action"]!
                                          .toString()
                                          .tr(), // ✅ Đảm bảo title là String trước khi dịch
                                      style:
                                          TextStyle(color: Color(0xFFb49149)),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: Colors.red),
                          onPressed: () => _removeNotification(index),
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
