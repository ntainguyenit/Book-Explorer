import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/book_model.dart';

class DetailScreen extends StatefulWidget {
  final Book book;
  const DetailScreen({required this.book});

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int? _selectedRating;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.book.title),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5))
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: widget.book.imageUrl,
                      width: 120,
                      height: 180,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300], width: 120, height: 180),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.book.title,
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (widget.book.subtitle.isNotEmpty)
                        Text(
                          widget.book.subtitle,
                          style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey[700]),
                        ),
                      SizedBox(height: 8),
                      Text("Tác giả: ${widget.book.author}",
                          style: TextStyle(
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w500)),
                      SizedBox(height: 4),
                      Text("NXB: ${widget.book.publisher}",
                          style:
                              TextStyle(fontSize: 12, color: Colors.grey[600])),
                      Text("Ngày phát hành: ${widget.book.publishedDate}",
                          style:
                              TextStyle(fontSize: 12, color: Colors.grey[600])),
                      SizedBox(height: 8),
                      if (widget.book.averageRating > 0)
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 4),
                            Text(
                              "${widget.book.averageRating} / 5",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              " (${widget.book.ratingsCount} lượt)",
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildInfoChip(Icons.pages, "${widget.book.pageCount} Trang"),
                  SizedBox(width: 10),
                  if (widget.book.categories.isNotEmpty)
                    _buildInfoChip(
                        Icons.category, widget.book.categories.first),
                  SizedBox(width: 10),
                  _buildInfoChip(Icons.language, "Tiếng Việt/Anh"),
                ],
              ),
            ),
            Divider(height: 40, thickness: 1),
            Text("Giới thiệu nội dung",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              widget.book.description,
              style:
                  TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
              textAlign: TextAlign.justify,
            ),
            Divider(height: 40, thickness: 1),
            Text("Đánh giá của bạn",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  value: _selectedRating,
                  hint: Row(children: [
                    Icon(Icons.star_border),
                    SizedBox(width: 10),
                    Text("Chấm điểm (1-5 sao)")
                  ]),
                  items: [1, 2, 3, 4, 5]
                      .map((val) => DropdownMenuItem(
                            value: val,
                            child: Row(children: [
                              Icon(Icons.star, color: Colors.amber),
                              SizedBox(width: 10),
                              Text("$val Sao")
                            ]),
                          ))
                      .toList(),
                  onChanged: (val) {
                    setState(() => _selectedRating = val);
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Đã đánh giá $val sao!")));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[700]),
          SizedBox(width: 6),
          Text(label,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
