import 'package:flutter/material.dart';
import 'package:my_app/widgets/post_toolbar.dart';
import 'package:my_app/widgets/user_header.dart';

class PostCreateScreen extends StatefulWidget {
  const PostCreateScreen({Key? key}) : super(key: key);

  @override
  State<PostCreateScreen> createState() => _PostCreateScreenState();
}

class _PostCreateScreenState extends State<PostCreateScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Color> colors = [
    Colors.white,
    Colors.pinkAccent,
    Colors.purple,
    Colors.redAccent,
    Colors.black,
    Colors.deepPurple,
    Colors.orange,
    Colors.pink,
  ];

  Color selectedColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: selectedColor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Tạo bài viết",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Đăng",
              style: TextStyle(color: Colors.blue, fontSize: 16),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          // -------- Header user ----------
          UserHeaderWidget(),

          // ---------- Input bài viết ----------
          Expanded(
            child: TextField(
              controller: _controller,
              maxLines: null,
              decoration: const InputDecoration(
                hintText: "Bạn đang nghĩ gì?",
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(16),
              ),
            ),
          ),

          // ---------- Chọn màu Background ----------
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: colors.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => setState(() => selectedColor = colors[i]),
                child: Container(
                  width: 45,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: colors[i],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.black26,
                      width: selectedColor == colors[i] ? 2 : 1,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ---------- Toolbar icon phía dưới ----------
          const PostToolbarWidget(),
        ],
      ),
    );
  }
}
