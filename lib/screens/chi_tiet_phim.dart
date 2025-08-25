import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:share_plus/share_plus.dart';
import '../widgets/phim_goi_y.dart';
import 'package:easy_localization/easy_localization.dart';

class ChiTietPhimScreen extends StatefulWidget {
  final Map<String, dynamic> phim;

  ChiTietPhimScreen({required this.phim});

  @override
  _ChiTietPhimScreenState createState() => _ChiTietPhimScreenState();
}

class _ChiTietPhimScreenState extends State<ChiTietPhimScreen> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  int _currentEpisode = 0;
  bool _isExpanded = false;
  bool _isLiked = false;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo(widget.phim["videos"][_currentEpisode]);
  }

  void _initializeVideo(String videoPath) {
    _videoController = VideoPlayerController.asset(videoPath)
      ..initialize().then((_) {
        setState(() {
          _chewieController = ChewieController(
            videoPlayerController: _videoController,
            autoPlay: false,
            looping: false,
            allowFullScreen: true,
            allowMuting: true,
            showControls: true,
          );
        });
      });
  }

  void _changeEpisode(int index) {
    if (_currentEpisode == index) return;

    setState(() {
      _currentEpisode = index;
    });

    _videoController.pause();
    _videoController.dispose();
    _initializeVideo(widget.phim["videos"][_currentEpisode]);
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.phim["title"]!.toString().tr()),
        backgroundColor: Colors.white.withOpacity(0.4),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: _chewieController != null
                  ? Chewie(controller: _chewieController!)
                  : Center(child: CircularProgressIndicator()),
            ),

            Padding(
              padding: EdgeInsets.all(10),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Text(
                  widget.phim["description"]!.toString().tr(),
                  style: TextStyle(fontSize: 14, color: Colors.white),
                  maxLines: _isExpanded ? null : 3,
                  overflow: _isExpanded
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                ),
              ),
            ),

            // Hàng icon chức năng
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildIconButton(
                    icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_off_alt,
                    label: "chi-tiet-phim-like".tr(),
                    color: _isLiked ? Colors.blue : Colors.white,
                    onTap: () {
                      setState(() {
                        _isLiked = !_isLiked;
                      });
                    },
                  ),
                  _buildIconButton(
                    icon: _isSaved ? Icons.add : Icons.add_outlined,
                    label: "chi-tiet-phim-xem-sau".tr(),
                    color: _isSaved ? Colors.yellow : Colors.white,
                    onTap: () {
                      setState(() {
                        _isSaved = !_isSaved;
                      });
                    },
                  ),
                  _buildIconButton(
                    icon: Icons.download,
                    label: "chi-tiet-phim-tai-xuong".tr(),
                    color: Colors.white,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("chi-tiet-phim-dang-tai-xuong".tr())),
                      );
                    },
                  ),
                  _buildIconButton(
                    icon: Icons.share,
                    label: "chi-tiet-phim-chia-se".tr(),
                    color: Colors.white,
                    onTap: () {
                      Share.share(
                          "Xem phim: ${widget.phim["title"]!.toString().tr()}");
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: List.generate(widget.phim["videos"].length, (index) {
                  return GestureDetector(
                    onTap: () => _changeEpisode(index),
                    child: Container(
                      margin: EdgeInsets.only(right: 8),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: _currentEpisode == index
                            ? Colors.orange
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text("chi-tiet-phim-tap".tr() + "${index + 1}",
                          style: TextStyle(color: Colors.white)),
                    ),
                  );
                }),
              ),
            ),

            // Danh sách phim gợi ý
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    "chi-tiet-phim-goi-y".tr(),
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
                Container(
                  height: 200, // Chiều cao cố định cho danh sách ngang
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: danhSachPhimGoiY.length,
                    itemBuilder: (context, index) {
                      final phim = danhSachPhimGoiY[index];
                      return GestureDetector(
                        onTap: () {
                          // Dừng video trên trang hiện tại trước khi chuyển trang
                          _videoController.pause();
                          _videoController.dispose();
                          _chewieController?.dispose();

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ChiTietPhimScreen(phim: phim),
                            ),
                          );
                        },
                        child: Container(
                          width: 120,
                          margin: EdgeInsets.only(
                            left: 16,
                            right:
                                index == danhSachPhimGoiY.length - 1 ? 16 : 0,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: AssetImage(phim["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Container(
                                padding: EdgeInsets.all(8),
                                width: double.infinity,
                                color: Colors.black.withOpacity(0.6),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      phim["title"]!.toString().tr(),
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("chi-tiet-phim-binh-luan".tr(),
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.person, color: Colors.white, size: 30),
                            SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: "chi-tiet-phim-viet-binh-luan".tr(),
                                  hintStyle: TextStyle(color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text("chi-tiet-phim-gui-binh-luan".tr()),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(
      {required IconData icon,
      required String label,
      required Color color,
      required VoidCallback onTap}) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Icon(icon, color: color, size: 28),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
