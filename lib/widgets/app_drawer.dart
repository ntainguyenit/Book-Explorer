import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: 50, bottom: 30),
            color: Color(0xFF1976D2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50, color: Color(0xFF1976D2)),
                ),
                SizedBox(height: 12),
                Text(
                  provider.isLoggedIn ? provider.username : "Khách",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  provider.isLoggedIn
                      ? "Thành viên tích cực"
                      : "Vui lòng đăng nhập",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 10),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  child: Text(
                    "KHÁM PHÁ KHO SÁCH",
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                _buildCategoryItem(context, Icons.computer, Colors.blue,
                    "Công nghệ thông tin"),
                _buildCategoryItem(context, Icons.trending_up, Colors.green,
                    "Kinh tế & Tài chính"),
                _buildCategoryItem(context, Icons.menu_book_rounded,
                    Colors.orange, "Văn học & Tiểu thuyết"),
                _buildCategoryItem(
                    context, Icons.public, Colors.brown, "Lịch sử & Địa lý"),
                _buildCategoryItem(context, Icons.science, Colors.purple,
                    "Khoa học & Đời sống"),
                _buildCategoryItem(context, Icons.palette, Colors.pink,
                    "Nghệ thuật & Giải trí"),
                _buildCategoryItem(
                    context, Icons.psychology, Colors.teal, "Tâm lý & Kỹ năng"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("v1.0.0",
                style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
      BuildContext context, IconData icon, Color color, String categoryName) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      leading: Icon(icon, size: 26, color: color),
      title: Text(
        categoryName,
        style: TextStyle(
            fontSize: 15, color: Colors.black87, fontWeight: FontWeight.w500),
      ),
      trailing:
          Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey[300]),
      onTap: () {
        Navigator.pop(context);
        Provider.of<AppProvider>(context, listen: false)
            .searchBooks(categoryName);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Đang tìm sách: $categoryName"),
          duration: Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ));
      },
    );
  }
}
