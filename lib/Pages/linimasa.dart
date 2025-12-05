import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ukl_2025/Pages/navbar.dart';
import 'package:ukl_2025/Models/book.dart';
import 'package:ukl_2025/Pages/detail_konten.dart';

class Linimasa extends StatefulWidget {
  const Linimasa({super.key});

  @override
  State<Linimasa> createState() => _LinimasaState();
}

class _LinimasaState extends State<Linimasa> {
  List<Book> books = [
    Book(
      title: "Namaku ALam",
      publisher: "Lentera",
      rating: 4,
      image: "assets/namakualam.png",
      status: "Available",
      overview: "“Namaku Alam” menceritakan perjalanan seorang anak bernama Alam yang belajar memahami dirinya melalui pengalaman-pengalaman kecil namun bermakna di sekitarnya. Setiap peristiwa mengajarinya tentang persahabatan, keberanian, dan cara melihat dunia dengan hati yang lebih luas. Dari situ, Alam menemukan bahwa hal-hal sederhana pun bisa mengubah cara seseorang memahami hidup.",
    ),
    Book(
      title: "Pulang",
      publisher: "Gramedia",
      rating: 4,
      image: "assets/pulang.png",
      status: "Available",
      overview: "“Pulang” mengikuti perjalanan Bujang, seorang anak dari pedalaman Sumatra yang tumbuh menjadi bagian penting dari Klan Tanah Rantau, organisasi yang bergerak dalam dunia bayangan. Dalam hidupnya yang keras, Bujang belajar tentang loyalitas, kekuasaan, dan batas antara benar dan salah. Di balik semua itu, ia perlahan menyadari bahwa pulang bukan hanya soal tempat, tapi tentang menemukan jati diri dan hati yang tenang.",
    ),
    Book(
      title: "Rumah Kaca",
      publisher: "Gramedia",
      rating: 4,
      image: "assets/Rumah Kaca.png",
      status: "Available",
      overview: "“Rumah Kaca” mengisahkan Pangemanann, seorang pejabat intel kolonial yang ditugasi mengawasi dan menghancurkan gerakan perlawanan para tokoh seperti Minke. Saat ia mengikuti setiap detail kehidupan para aktivis, Pangemanann perlahan terseret konflik batin antara tugas sebagai alat penjajah dan suara nurani yang mulai goyah. Novel ini menunjukkan bagaimana kekuasaan bisa mengurung seseorang dalam “rumah kaca” penuh pengawasan, ketakutan, dan kebingungan moralnya sendiri.",
    ),
    Book(
      title: "Aku ini Binatang Jalang",
      publisher: "Gramedia",
      rating: 4,
      image: "assets/chairilanwar.png",
      status: "Available",
      overview: "“Aku Ini Binatang Jalang” adalah kumpulan puisi Chairil Anwar yang menggambarkan semangat pemberontakan, kegelisahan hidup, dan pencarian makna kebebasan. Setiap puisi memantulkan jiwa Chairil yang liar, jujur, dan penuh pergulatan antara cinta, kematian, serta kemerdekaan. Buku ini menampilkan suara penyair muda yang tak ingin dikekang, menjadikan karyanya abadi dan menggugah hingga sekarang.",
    ),
    Book(
      title: "Pulang",
      publisher: "Gramedia",
      rating: 4,
      image: "assets/Sastra Indonesia (1).png",
      status: "Available",
      overview: "Novel realisme magis.",
    ),
    Book(
      title: "Pulang",
      publisher: "Gramedia",
      rating: 4,
      image: "assets/Sastra Indonesia.png",
      status: "Available",
      overview: "Novel realisme magis.",
    ),
    Book(
      title: "Anak Semua Bangsa",
      publisher: "Gramedia",
      rating: 4,
      image: "assets/jejak Langkah.png",
      status: "Available",
      overview: "Novel realisme magis.",
    ),
  ];

  final _formKey = GlobalKey<FormState>();
  final titleC = TextEditingController();
  final publisherC = TextEditingController();
  final ratingC = TextEditingController();
  final imageC = TextEditingController();
  final statusC = TextEditingController();
  final overviewC = TextEditingController();

  void openForm({Book? book, int? index}) {
    if (book != null) {
      titleC.text = book.title;
      publisherC.text = book.publisher;
      ratingC.text = book.rating.toString();
      imageC.text = book.image;
      statusC.text = book.status;
      overviewC.text = book.overview;
    } else {
      titleC.clear();
      publisherC.clear();
      ratingC.clear();
      imageC.clear();
      statusC.clear();
      overviewC.clear();
    }

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(
            book == null ? "Add Book" : "Edit Book",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    controller: titleC,
                    decoration: InputDecoration(
                      labelText: "Title",
                      labelStyle: GoogleFonts.poppins(),
                    ),
                    style: GoogleFonts.poppins(),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: publisherC,
                    decoration: InputDecoration(
                      labelText: "Publisher",
                      labelStyle: GoogleFonts.poppins(),
                    ),
                    style: GoogleFonts.poppins(),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: ratingC,
                    decoration: InputDecoration(
                      labelText: "Rating",
                      labelStyle: GoogleFonts.poppins(),
                    ),
                    style: GoogleFonts.poppins(),
                    keyboardType: TextInputType.number,
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: imageC,
                    decoration: InputDecoration(
                      labelText: "Image Path",
                      labelStyle: GoogleFonts.poppins(),
                    ),
                    style: GoogleFonts.poppins(),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: statusC,
                    decoration: InputDecoration(
                      labelText: "Status",
                      labelStyle: GoogleFonts.poppins(),
                    ),
                    style: GoogleFonts.poppins(),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: overviewC,
                    decoration: InputDecoration(
                      labelText: "Overview",
                      labelStyle: GoogleFonts.poppins(),
                    ),
                    style: GoogleFonts.poppins(),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              child: Text("Cancel", style: GoogleFonts.poppins()),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text(
                book == null ? "Add" : "Save",
                style: GoogleFonts.poppins(color: readoPrimary),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  if (book == null) {
                    books.add(
                      Book(
                        title: titleC.text,
                        publisher: publisherC.text,
                        rating: int.tryParse(ratingC.text) ?? 0,
                        image: imageC.text,
                        status: statusC.text,
                        overview: overviewC.text,
                      ),
                    );
                    setState(() {});
                    Navigator.pop(context);
                  } else {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(
                          "Confirm Save",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                        ),
                        content: Text(
                          "Are you sure you want to save the changes?",
                          style: GoogleFonts.poppins(),
                        ),
                        actions: [
                          TextButton(
                            child: Text("Cancel", style: GoogleFonts.poppins()),
                            onPressed: () => Navigator.pop(context),
                          ),
                          ElevatedButton(
                            child: Text("Yes", style: GoogleFonts.poppins(color: Colors.white)),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                            onPressed: () {
                              books[index!] = Book(
                                title: titleC.text,
                                publisher: publisherC.text,
                                rating: int.tryParse(ratingC.text) ?? 0,
                                image: imageC.text,
                                status: statusC.text,
                                overview: overviewC.text,
                              );
                              setState(() {});
                              Navigator.pop(context); // close confirm dialog
                              Navigator.pop(context); // close form dialog
                            },
                          ),
                        ],
                      ),
                    );
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  void deleteBook(int index) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(
            "Confirm Delete",
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          content: Text(
            "Are you sure you want to delete this book?",
            style: GoogleFonts.poppins(),
          ),
          actions: [
            TextButton(
              child: Text("Cancel", style: GoogleFonts.poppins()),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Delete", style: GoogleFonts.poppins(color: Colors.white)),
              onPressed: () {
                books.removeAt(index);
                setState(() {});
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  Widget buildStars(int rating) {
    return Row(
      children: List.generate(5, (i) {
        return Icon(
          i < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 20,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Linimasa",
          style: GoogleFonts.poppins(
            color: Colors.blue,
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: Colors.blue),
            onPressed: () => openForm(),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: books.length,
        itemBuilder: (context, index) {
          final b = books[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailKonten(book: b)),
              );
            },
            child: Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 80,
                      color: Colors.grey[300],
                      child: Image.asset(b.image),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            b.title,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            b.publisher,
                            style: GoogleFonts.poppins(fontSize: 13),
                          ),
                          const SizedBox(height: 4),
                          buildStars(b.rating),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () => openForm(book: b, index: index),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                ),
                                child: Text(
                                  "Edit",
                                  style: GoogleFonts.poppins(color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () => deleteBook(index),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                child: Text(
                                  "Delete",
                                  style: GoogleFonts.poppins(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: MyNavBar(1),
    );
  }
}
