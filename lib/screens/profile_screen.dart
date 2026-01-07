import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _loginUserController = TextEditingController();
  final TextEditingController _loginPassController = TextEditingController();
  final TextEditingController _signupNameController = TextEditingController();
  final TextEditingController _signupEmailController = TextEditingController();
  final TextEditingController _signupPassController = TextEditingController();
  final TextEditingController _signupConfirmPassController =
      TextEditingController();

  bool _isLoginMode = true;
  bool _obscureTextLogin = true;
  bool _obscureTextSignup = true;
  bool _obscureTextSignupConfirm = true;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    if (provider.isLoggedIn) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFE3F2FD), Color(0xFFF5F5FA)],
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 80, bottom: 20),
                  width: double.infinity,
                  child: Column(
                    children: [
                      Text(
                        "Nguyễn Ngọc Thành Tài",
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1976D2)),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Thành viên Vàng • Book Explorer",
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                Divider(thickness: 5, color: Colors.white54),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    children: [
                      _buildMenuItem(Icons.person, "Thông tin tài khoản", () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AccountInfoScreen()));
                      }),
                      Divider(height: 30, color: Colors.grey[300]),
                      _buildMenuItem(Icons.info_outline, "Giới thiệu ứng dụng",
                          () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AboutScreen()));
                      }),
                      _buildMenuItem(Icons.help_outline, "Trợ giúp & Phản hồi",
                          () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => HelpContentScreen()));
                      }),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () => provider.logout(),
                      child: Text("Đăng xuất",
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1565C0), Color(0xFF64B5F6)],
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5))
                      ],
                    ),
                    child: Icon(Icons.menu_book_rounded,
                        size: 50, color: Color(0xFF1565C0)),
                  ),
                  SizedBox(height: 30),
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Text(
                              _isLoginMode
                                  ? "Chào mừng trở lại!"
                                  : "Tạo tài khoản",
                              style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1565C0))),
                          SizedBox(height: 8),
                          Text(
                            _isLoginMode
                                ? "Đăng nhập để tiếp tục"
                                : "Đăng ký thành viên mới",
                            style: TextStyle(
                                fontSize: 14, color: Colors.grey[600]),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          if (_isLoginMode)
                            _buildLoginForm(provider)
                          else
                            _buildRegisterForm(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm(AppProvider provider) {
    return Column(
      children: [
        TextField(
            controller: _loginUserController,
            decoration: InputDecoration(
                labelText: "Tên đăng nhập",
                prefixIcon: Icon(Icons.person_outline, color: Colors.blueGrey),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[50])),
        SizedBox(height: 16),
        TextField(
            controller: _loginPassController,
            obscureText: _obscureTextLogin,
            decoration: InputDecoration(
                labelText: "Mật khẩu",
                prefixIcon: Icon(Icons.lock_outline, color: Colors.blueGrey),
                suffixIcon: IconButton(
                    icon: Icon(
                        _obscureTextLogin
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey),
                    onPressed: () =>
                        setState(() => _obscureTextLogin = !_obscureTextLogin)),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[50])),
        SizedBox(height: 30),
        SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
                onPressed: () {
                  bool success = provider.login(
                      _loginUserController.text, _loginPassController.text);
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Đăng nhập thành công!"),
                        backgroundColor: Colors.green));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Sai thông tin! (Thử: Test / 123456)"),
                        backgroundColor: Colors.red));
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1976D2),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 5),
                child: Text("ĐĂNG NHẬP",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)))),
        SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text("Chưa có tài khoản? ",
              style: TextStyle(color: Colors.grey[600])),
          GestureDetector(
              onTap: () {
                setState(() {
                  _isLoginMode = false;
                });
              },
              child: Text("Đăng ký ngay",
                  style: TextStyle(
                      color: Color(0xFF1976D2), fontWeight: FontWeight.bold)))
        ]),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      children: [
        _buildRegisterTextField(
            controller: _signupNameController,
            hintText: "Họ tên",
            icon: Icons.person_outline),
        SizedBox(height: 16),
        _buildRegisterTextField(
            controller: _signupEmailController,
            hintText: "Email",
            icon: Icons.email_outlined),
        SizedBox(height: 16),
        _buildRegisterTextField(
            controller: _signupPassController,
            hintText: "Mật khẩu",
            icon: Icons.lock_outline,
            isPassword: true,
            obscureText: _obscureTextSignup,
            onVisibilityToggle: () =>
                setState(() => _obscureTextSignup = !_obscureTextSignup)),
        SizedBox(height: 16),
        _buildRegisterTextField(
            controller: _signupConfirmPassController,
            hintText: "Xác nhận mật khẩu",
            icon: Icons.lock_clock_outlined,
            isPassword: true,
            obscureText: _obscureTextSignupConfirm,
            onVisibilityToggle: () => setState(
                () => _obscureTextSignupConfirm = !_obscureTextSignupConfirm)),
        SizedBox(height: 30),
        SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
                icon: Icon(Icons.person_add_alt_1, color: Colors.white),
                label: Text("ĐĂNG KÝ",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                onPressed: () {
                  if (_signupNameController.text.isEmpty ||
                      _signupEmailController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Vui lòng nhập đầy đủ thông tin!"),
                        backgroundColor: Colors.red));
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Đăng ký thành công! Vui lòng đăng nhập."),
                      backgroundColor: Colors.green));
                  setState(() {
                    _isLoginMode = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1976D2),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 5))),
        SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text("Đã có tài khoản? ", style: TextStyle(color: Colors.grey[600])),
          GestureDetector(
              onTap: () {
                setState(() {
                  _isLoginMode = true;
                });
              },
              child: Text("Đăng nhập",
                  style: TextStyle(
                      color: Color(0xFF1976D2), fontWeight: FontWeight.bold)))
        ]),
      ],
    );
  }

  Widget _buildRegisterTextField(
      {required TextEditingController controller,
      required String hintText,
      required IconData icon,
      bool isPassword = false,
      bool obscureText = false,
      VoidCallback? onVisibilityToggle}) {
    return TextField(
        controller: controller,
        obscureText: isPassword ? obscureText : false,
        decoration: InputDecoration(
            labelText: hintText,
            prefixIcon: Icon(icon, color: Colors.blueGrey),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                        obscureText ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey),
                    onPressed: onVisibilityToggle)
                : null,
            contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Color(0xFF1976D2), width: 1.5)),
            filled: true,
            fillColor: Colors.grey[50]));
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2)), // Đổ bóng nhẹ
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        leading: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Color(0xFF2962FF), size: 22)),
        title: Text(title,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black87)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

class AccountInfoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text("Thông tin tài khoản"),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                        colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.blue.withOpacity(0.4),
                          blurRadius: 10,
                          offset: Offset(0, 5))
                    ]),
                child: Stack(children: [
                  Positioned(
                      right: -20,
                      top: -20,
                      child: Icon(Icons.menu_book,
                          size: 150, color: Colors.white.withOpacity(0.1))),
                  Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("BOOK EXPLORER",
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                          letterSpacing: 1.5,
                                          fontWeight: FontWeight.bold)),
                                  Icon(Icons.stars,
                                      color: Colors.amber, size: 28)
                                ]),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Nguyễn Ngọc Thành Tài",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text("ID: 23T1020463",
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 16,
                                          fontFamily: "Monospace"))
                                ]),
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Hạng thành viên",
                                            style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 10)),
                                        Text("GOLD MEMBER",
                                            style: TextStyle(
                                                color: Colors.amber,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold))
                                      ]),
                                  Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text("Ngày tham gia",
                                            style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 10)),
                                        Text("24/12/2025",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold))
                                      ])
                                ])
                          ]))
                ])),
            SizedBox(height: 30),
            Text("Thông tin cá nhân",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87)),
            SizedBox(height: 16),
            _buildDetailItem(
                Icons.email_outlined, "Email", "ntainguyen.it@gmail.com"),
            _buildDetailItem(
                Icons.phone_outlined, "Số điện thoại", "0366 063 944"),
            _buildDetailItem(Icons.cake_outlined, "Ngày sinh", "18/05/2005"),
            _buildDetailItem(
                Icons.location_on_outlined, "Địa chỉ", "Huế, Việt Nam")
          ])),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Row(children: [
          Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Color(0xFFF5F5FA),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: Color(0xFF1976D2), size: 24)),
          SizedBox(width: 16),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(label,
                    style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                SizedBox(height: 4),
                Text(value,
                    style: TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                        fontWeight: FontWeight.w500))
              ]))
        ]));
  }
}

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text("Về ứng dụng"),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true),
      body: SingleChildScrollView(
          child: Column(children: [
        Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [Color(0xFFE3F2FD), Colors.white],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter)),
            child: Column(children: [
              Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.blue.withOpacity(0.2),
                            blurRadius: 20,
                            offset: Offset(0, 10))
                      ]),
                  child: Icon(Icons.auto_stories,
                      size: 60, color: Color(0xFF1976D2))),
              SizedBox(height: 20),
              Text("Book Explorer",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0))),
              SizedBox(height: 5),
              Text("Phiên bản 1.0.0 (Beta)",
                  style: TextStyle(fontSize: 14, color: Colors.grey))
            ])),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Khám phá tri thức vô tận",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              SizedBox(height: 12),
              Text(
                  "Book Explorer - Đồng hành tin cậy trên hành trình chinh phục tri thức của bạn...",
                  style: TextStyle(
                      fontSize: 16, height: 1.6, color: Colors.grey[700]),
                  textAlign: TextAlign.justify),
              SizedBox(height: 30),
              Text("Tại sao chọn chúng tôi?",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              SizedBox(height: 15),
              _buildFeatureItem(Icons.search_rounded, Colors.blue,
                  "Tìm kiếm thông minh", "Tra cứu sách nhanh chóng"),
              _buildFeatureItem(Icons.bookmark_added_rounded, Colors.orange,
                  "Lưu trữ cá nhân", "Thêm vào tủ sách yêu thích"),
              _buildFeatureItem(Icons.design_services_rounded, Colors.purple,
                  "Giao diện tinh tế", "Thiết kế tối giản"),
              _buildFeatureItem(Icons.security_rounded, Colors.green,
                  "An toàn & Bảo mật", "Dữ liệu luôn được bảo vệ"),
              SizedBox(height: 30),
              Divider(),
              SizedBox(height: 20),
              Center(
                  child: Column(children: [
                Text("Phát triển bởi",
                    style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                SizedBox(height: 5),
                Text("NGUYỄN NGỌC THÀNH TÀI",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF1976D2))),
                SizedBox(height: 5),
                Text("© 2025 Tai Nguyen. All rights reserved.",
                    style: TextStyle(color: Colors.grey[400], fontSize: 12))
              ])),
              SizedBox(height: 30)
            ]))
      ])),
    );
  }

  Widget _buildFeatureItem(
      IconData icon, Color color, String title, String desc) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 24)),
          SizedBox(width: 16),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87)),
                SizedBox(height: 4),
                Text(desc,
                    style: TextStyle(
                        color: Colors.grey[600], fontSize: 14, height: 1.4))
              ]))
        ]));
  }
}

class HelpContentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Trợ giúp & Phản hồi"),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 1),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _buildSectionTitle("Trợ giúp"),
            SizedBox(height: 10),
            Text("Ứng dụng Sách được thiết kế với giao diện đơn giản...",
                style: TextStyle(fontSize: 16, height: 1.5)),
            SizedBox(height: 8),
            _buildBulletPoint("Duyệt và tìm kiếm sách."),
            _buildBulletPoint("Xem thông tin chi tiết."),
            _buildBulletPoint("Lưu sách yêu thích."),
            SizedBox(height: 12),
            Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange[100]!)),
                child: Text("Nếu ứng dụng gặp lỗi, vui lòng kiểm tra kết nối.",
                    style: TextStyle(color: Colors.brown[800]))),
            Divider(height: 40, thickness: 1),
            _buildSectionTitle("Phản hồi"),
            SizedBox(height: 10),
            Text("Chúng tôi luôn trân trọng mọi ý kiến đóng góp...",
                style: TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.justify),
            SizedBox(height: 30),
            Center(
                child: ElevatedButton.icon(
                    icon: Icon(Icons.send),
                    label: Text("Gửi phản hồi ngay"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2962FF),
                        foregroundColor: Colors.white,
                        padding:
                            EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        elevation: 4),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FeedbackScreen()));
                    }))
          ])),
    );
  }

  Widget _buildSectionTitle(String title) => Text(title,
      style: TextStyle(
          fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1565C0)));
  Widget _buildBulletPoint(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6.0, left: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("• ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Expanded(child: Text(text, style: TextStyle(fontSize: 16, height: 1.4)))
      ]));
}

class FeedbackScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text("Gửi góp ý"),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 1),
      body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
              child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Chúng tôi lắng nghe bạn",
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1565C0))),
                        SizedBox(height: 8),
                        Text("Vui lòng điền thông tin bên dưới.",
                            style: TextStyle(
                                fontSize: 16, color: Colors.grey[600])),
                        SizedBox(height: 30),
                        TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                                labelText: "Họ và tên",
                                prefixIcon:
                                    Icon(Icons.person, color: Colors.blue),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.grey[50])),
                        SizedBox(height: 20),
                        TextField(
                            controller: contentController,
                            maxLines: 6,
                            decoration: InputDecoration(
                                labelText: "Nội dung góp ý",
                                alignLabelWithHint: true,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.grey[50])),
                        SizedBox(height: 40),
                        SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                                onPressed: () {
                                  if (contentController.text.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content:
                                                Text("Vui lòng nhập nội dung!"),
                                            backgroundColor: Colors.red));
                                    return;
                                  }
                                  FocusScope.of(context).unfocus();
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Row(children: [
                                            Icon(Icons.check_circle,
                                                color: Colors.white),
                                            SizedBox(width: 10),
                                            Text("Gửi phản hồi thành công!")
                                          ]),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          margin: EdgeInsets.all(10),
                                          duration: Duration(seconds: 3)));
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF1976D2),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    elevation: 2),
                                child: Text("GỬI PHẢN HỒI",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold)))),
                        SizedBox(height: 20)
                      ])))),
    );
  }
}
