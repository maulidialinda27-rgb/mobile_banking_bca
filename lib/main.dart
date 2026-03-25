import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Inter'),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentBanner = 0;
  bool showSaldo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1565C0),

      bottomNavigationBar: BottomAppBar(
        color: Color(0xFF0D47A1),
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              navItem(Icons.home, "Beranda", true),
              navItem(Icons.history, "Riwayat", false),
              SizedBox(width: 40),
              navItem(Icons.favorite, "Favorit", false),
              navItem(Icons.person, "Profil", false),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: Icon(Icons.qr_code),
        onPressed: () {},
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,

      body: SafeArea(
        child: ListView(
          children: [
            header(),
            rekeningCard(),

            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(25)),
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ===== MENU UTAMA =====
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Menu Utama",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D47A1),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.tune, size: 18, color: Colors.blue),
                          SizedBox(width: 5),
                          Text(
                            "Atur",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      )
                    ],
                  ),

                  SizedBox(height: 15),

                  GridView.count(
                    crossAxisCount: 5, 
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 5,
                    children: [
                      menuItem(Icons.send, "Transfer"),
                      menuItem(Icons.receipt, "Bayar & Isi Ulang"),
                      menuItem(Icons.show_chart, "Investasi"),
                      menuItem(Icons.shopping_bag, "Lifestyle"),
                      menuItem(Icons.description, "e-Statement"),
                      menuItem(Icons.qr_code, "QRIS"),
                      menuItem(Icons.phone_android, "Cardless"),
                      menuItem(Icons.account_balance, "Produk\nPerbankan"),
                      menuItem(Icons.security, "Proteksi"),
                      menuItem(Icons.grid_view, "Semua Menu"),
                    ],
                  ),

                  SizedBox(height: 20),
                  // ===== BANNER =====
                  SizedBox(
                    height: 130,
                    child: PageView(
                      onPageChanged: (index) {
                        setState(() => currentBanner = index);
                      },
                      children: [
                        bannerItem("assets/images/banner1.jpeg", "Promo Spesial 🔥"),
                        bannerItem("assets/images/banner2.jpeg", "Cashback 50%"),
                        bannerItem("assets/images/banner3.jpeg", "Diskon Belanja"),
                      ],
                    ),
                  ),

                  SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 3),
                        width: currentBanner == index ? 10 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: currentBanner == index
                              ? Colors.blue
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Dompet Digital",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D47A1), 
                    ),
                  ),

                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      walletItem("DANA", "assets/images/dana.png", Colors.blue[50]!),
                      walletItem("OVO", "assets/images/ovo.png", Colors.purple[50]!),
                      walletItem("GoPay", "assets/images/gopay.png", Colors.green[50]!),
                    ],
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Kartu Saya",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D47A1), 
                    ),
                  ),

                  SizedBox(height: 10),

                  cardItem(),

                  SizedBox(height: 20),

                  Text(
                    "Catatan Pengeluaran",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D47A1), 
                    ),
                  ),

                  SizedBox(height: 10),

                  Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(child: Text("Grafik Pengeluaran 📊")),
                  ),

                  // ===== KURS =====
                  SizedBox(height: 20), 

                  Text(
                    "Kurs Mata Uang",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D47A1),
                    ),
                  ),

                  SizedBox(height: 12),

                  kursMataUang(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // ===== HEADER =====
  Widget header() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("myBCA",
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Icon(Icons.headset_mic, color: Colors.white),
                  SizedBox(width: 10),
                  Icon(Icons.settings, color: Colors.white),
                  SizedBox(width: 10),
                  Icon(Icons.logout, color: Colors.white),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text("HALO, MAULIDATUL MAIMUNA ",
                style: TextStyle(color: Colors.white70)),
          ),
        ),
      ],
    );
  }

  // ===== REKENING =====
  Widget rekeningCard() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue, Colors.teal]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("BCA ID", style: TextStyle(color: Colors.white)),
          SizedBox(height: 5),
          Text("Rekening: 123-456-789", style: TextStyle(color: Colors.white70)),
          Divider(color: Colors.white30),
          Text("Saldo Aktif", style: TextStyle(color: Colors.white70)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                showSaldo ? "Rp 10.000.000" : "******",
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(
                    showSaldo ? Icons.visibility : Icons.visibility_off,
                    color: Colors.white),
                onPressed: () {
                  setState(() {
                    showSaldo = !showSaldo;
                  });
                },
              )
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Mutasi Rekening",
                style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
            ],
          ),
        ],
      ),
    );
  }

  // ===== KURS =====
  Widget kursMataUang() {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 5)
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text("Mata Uang",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700])),
            ),
            Expanded(
              flex: 2,
              child: Text("Beli",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700])),
            ),
            Expanded(
              flex: 2,
              child: Text("Jual",
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700])),
            ),
          ],
        ),

        SizedBox(height: 8),
        Divider(thickness: 1),

          kursItem("USD", "assets/images/usd.jpg", "16,915", "17,105"),
          kursItem("SGD", "assets/images/sgd.webp", "13,145", "13,364"),
          kursItem("CNY", "assets/images/cny.jpg", "2,441", "2,481"),
          kursItem("EUR", "assets/images/eur.jpg", "19,447", "19,800"),
        ],
      ),
    );
  }

  Widget kursItem(String kode, String img, String beli, String jual) {
  return Column(
    children: [
      Padding(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [

            Expanded(
              flex: 3,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.asset(
                      img,
                      width: 26,
                      height: 18,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    kode,
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: Text(
                beli,
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),

            Expanded(
              flex: 2,
              child: Text(
                jual,
                textAlign: TextAlign.end,
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),

      Divider(height: 1, color: Colors.grey[300]),
    ],
  );
}
  // ===== BANNER =====
  Widget bannerItem(String imagePath, String title) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Text(title,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget menuItem(IconData icon, String title) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CircleAvatar(
        radius: 20,
        backgroundColor: Color(0xFFE3F2FD),
        child: Icon(icon, color: Colors.blue, size: 18),
      ),
      SizedBox(height: 6),
      Text(
        title,
        style: TextStyle(fontSize: 10),
        textAlign: TextAlign.center,
      ),
    ],
  );
}

  Widget walletItem(String name, String imagePath, Color warna) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      splashColor: Colors.blue.withOpacity(0.2),
      onTap: () {
        print(name + " diklik");
      },
      child: Ink(
        width: 90,
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 30,
              height: 30,
            ),
            SizedBox(height: 6),
            Text(
              name,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget cardItem() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              "assets/images/atm.png",
              width: 60,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "6019 **** **** 0027",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Icon(Icons.settings),
        ],
      ),
    );
  }

  Widget kursRow(String mataUang, String beli, String jual) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(mataUang),
          Text(beli),
          Text(jual),
        ],
      ),
    );
  }

  Widget navItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: active ? Colors.white : Colors.white70),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: active ? Colors.white : Colors.white70,
          ),
        ),
      ],
    );
  }
}