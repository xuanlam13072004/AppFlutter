import 'package:flutter/material.dart';

List<Map<String, dynamic>> danhSachThongBao = [
  {
    "type": "new_movie",
    "title": "notification1-title",
    "content": "notification1-content",
    "time": "notification1-time",
    "isRead": false,
    "action": "notification1-action",
  },
  {
    "type": "new_movie",
    "title": "notification2-title",
    "content": "notification2-content",
    "time": "notification2-time",
    "isRead": false,
    "action": "notification2-action",
  },
  {
    "type": "new_movie",
    "title": "notification3-title",
    "content": "notification3-content",
    "time": "notification3-time",
    "isRead": false,
    "action": "notification3-action",
  },
  {
    "type": "update",
    "title": "notification4-title",
    "content": "notification4-content",
    "time": "notification4-time",
    "isRead": false,
    "action": "notification4-action",
  },
  {
    "type": "promo",
    "title": "notification5-title",
    "content": "notification5-content",
    "time": "notification5-time",
    "isRead": true,
    "action": "notification5-action",
  },
];

// ✅ Biến theo dõi số thông báo chưa đọc
ValueNotifier<int> thongBaoChuaDoc = ValueNotifier(
  danhSachThongBao.where((tb) => !tb["isRead"]).length,
);
