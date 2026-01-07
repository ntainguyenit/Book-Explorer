import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
  final List<Map<String, String>> posts = [
    {
      "time": "2 giờ trước",
      "content":
          "“Đọc sách không nốt những gì mình đọc thì khác nào đi cày mà không gieo hạt.” – Socrates",
      "image":
          "https://images.unsplash.com/photo-1497633762265-9d179a990aa6?auto=format&fit=crop&w=800&q=80", // Ảnh sách mở
      "likes": "1.2k",
      "comments": "120"
    },
    {
      "time": "5 giờ trước",
      "content":
          "Một cuốn sách hay trên giá sách là một người bạn dù quay lưng lại nhưng vẫn là bạn tốt.",
      "image":
          "https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=800&q=80", // Ảnh kệ sách
      "likes": "850",
      "comments": "45"
    },
    {
      "time": "1 ngày trước",
      "content":
          "“Việc đọc rất quan trọng. Nếu bạn biết cách đọc, cả thế giới sẽ mở ra cho bạn.” – Barack Obama",
      "image":
          "https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=800&q=80", // Ảnh đang đọc sách
      "likes": "3.4k",
      "comments": "210"
    },
    {
      "time": "2 ngày trước",
      "content":
          "Sách là giấc mơ bạn cầm trên tay. Hãy để những trang sách đưa bạn đến những vùng đất mới.",
      "image":
          "https://images.unsplash.com/photo-1491841550275-ad7854e35ca6?auto=format&fit=crop&w=800&q=80", // Ảnh thư viện
      "likes": "900",
      "comments": "30"
    },
    {
      "time": "3 ngày trước",
      "content":
          "Không có người bạn nào trung thành như một cuốn sách. – Ernest Hemingway",
      "image":
          "https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=800&q=80", // Ảnh sách và cafe
      "likes": "1.5k",
      "comments": "88"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Khám phá",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Color(0xFFF5F5FA)],
          ),
        ),
        child: ListView.builder(
          itemCount: posts.length,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          itemBuilder: (context, index) {
            final post = posts[index];
            return _buildPostItem(post);
          },
        ),
      ),
    );
  }

  Widget _buildPostItem(Map<String, String> post) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFFE3F2FD),
                child: Icon(Icons.auto_stories,
                    color: Color(0xFF1565C0), size: 24),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Book Explorer",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.check_circle, color: Colors.blue, size: 16),
                      ],
                    ),
                    SizedBox(height: 2),
                    Text(
                      post['time']!,
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),
          SizedBox(height: 12),
          Text(
            post['content']!,
            style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
            textAlign: TextAlign.left,
          ),
          SizedBox(height: 12),
          if (post['image'] != null && post['image']!.isNotEmpty)
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(post['image']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          SizedBox(height: 16),
          Divider(height: 1, color: Colors.grey[100]),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInteractionButton(Icons.thumb_up_alt_outlined,
                  post['likes']!, Colors.grey[600]!),
              _buildInteractionButton(Icons.chat_bubble_outline,
                  post['comments']!, Colors.grey[600]!),
              _buildInteractionButton(
                  Icons.share_outlined, "Chia sẻ", Colors.grey[600]!),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionButton(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        SizedBox(width: 6),
        Text(text,
            style: TextStyle(
                color: color, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
