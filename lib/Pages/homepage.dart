import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ukl_2025/Pages/navbar.dart';
import 'package:ukl_2025/Pages/carousel.dart';

const Color readoPrimary = Color(0xFF007AFF);
const Color readoBackground = Color(0xFFFFFFFF);
const Color readoText = Color.fromARGB(255, 45, 45, 49);

class Book {
  final String title;
  final String overview;

  final String imageUrl;

  Book({required this.title, required this.overview, required this.imageUrl});
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Book> lastAccessedBooks = [
    Book(
      title: "Namaku Alam",
      overview: "menceritakan...",

      imageUrl: "assets/namakualam.png",
    ),
    Book(
      title: "Pulang",
      overview: "menceritakan...",

      imageUrl: "assets/pulang.png",
    ),
    Book(
      title: "Aku ini...",
      overview: "menceritakan...",

      imageUrl: "assets/chairilanwar.png",
    ),
  ];

  List<Book> recommendationBooks = [
    Book(title: "", overview: "Overview A", imageUrl: "assets/namakualam.png"),
    Book(title: "", overview: "Overview B", imageUrl: "assets/pulang.png"),
    Book(
      title: "",
      overview: "Overview C",

      imageUrl: "assets/chairilanwar.png",
    ),
    Book(
      title: "",
      overview: "Overview D",

      imageUrl: "assets/Sastra Indonesia.png",
    ),
  ];

  final List<Book> popularBooks = [
    Book(
      title: "Jalan Raya Pos",
      overview: "Sinopsis A",

      imageUrl: "assets/Sastra Indonesia.png",
    ),
    Book(
      title: "Rumah Kaca",
      overview: "Sinopsis B",

      imageUrl: "assets/Rumah Kaca.png",
    ),
    Book(
      title: "Anak Semua Bangsa",
      overview: "Sinopsis C",

      imageUrl: "assets/Jejak Langkah.png",
    ),
  ];

  List<Book> filteredLastAccessedBooks = [];
  List<Book> filteredRecommendationBooks = [];
  List<Book> filteredPopularBooks = [];

  @override
  void initState() {
    super.initState();
    filteredLastAccessedBooks = lastAccessedBooks;
    filteredRecommendationBooks = recommendationBooks;
    filteredPopularBooks = popularBooks;
  }

  void filterBooks(String query) {
    query = query.toLowerCase();

    setState(() {
      filteredLastAccessedBooks = lastAccessedBooks.where((book) {
        return book.title.toLowerCase().contains(query);
      }).toList();

      filteredRecommendationBooks = recommendationBooks.where((book) {
        return book.title.toLowerCase().contains(query);
      }).toList();

      filteredPopularBooks = popularBooks.where((book) {
        return book.title.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color.fromARGB(255, 68, 192, 249), readoPrimary],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(70),
                  bottomRight: Radius.circular(70),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 45, left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, Farizcha!',
                      style: GoogleFonts.poppins(
                        color: readoBackground,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Welcome back!',
                      style: GoogleFonts.poppins(
                        color: readoBackground,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Center(
                child: Container(
                  width: 430,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 12),
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          onChanged: filterBooks,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search for books, authors, or genres',
                            hintStyle: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: CarouselWidget(width: 430, height: 150, borderRadius: 30),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 25, left: 30, right: 30),
              child: Text(
                'Latest Access',
                style: GoogleFonts.poppins(
                  color: readoText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 30),
                itemCount: filteredLastAccessedBooks.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return _lastAccessCard(filteredLastAccessedBooks[index]);
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
              child: Text(
                'Recommendation',
                style: GoogleFonts.poppins(
                  color: readoText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: filteredRecommendationBooks.map((book) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: SizedBox(
                      height: 200,
                      width: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(book.imageUrl, fit: BoxFit.cover),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 20, left: 30),
              child: Text(
                'Popular',
                style: GoogleFonts.poppins(
                  color: readoText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 15),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: filteredPopularBooks.map((book) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            height: 200,
                            width: 150,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(book.imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          book.title,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: MyNavBar(0),
    );
  }

  Widget _lastAccessCard(Book book) {
    return Container(
      width: 220,
      height: 120,
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromARGB(255, 160, 160, 160)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            height: 120,
            width: 70,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
              image: DecorationImage(
                image: AssetImage(book.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  book.title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  book.overview,
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
