import 'package:flutter/material.dart';
import 'package:ukl_2025/Models/book.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ukl_2025/main.dart';

class DetailKonten extends StatefulWidget {
  final Book book;

  const DetailKonten({super.key, required this.book});

  @override
  State<DetailKonten> createState() => _DetailKontenState();
}

class _DetailKontenState extends State<DetailKonten> {
  late int rating;

  @override
  void initState() {
    super.initState();
    rating = widget.book.rating;
  }

  Widget buildStars() {
    return Row(
      children: List.generate(5, (i) {
        return GestureDetector(
          onTap: () {
            setState(() {
              rating = i + 1;
            });
          },
          child: Icon(
            i < rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 30,
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Detail Konten",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            color: readoPrimary,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 120,
                  height: 160,
                  color: Colors.grey[300],
                  child: book.image.isEmpty
                      ? const Icon(Icons.image, size: 60)
                      : Image.asset(book.image, fit: BoxFit.cover),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Judul",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                book.title,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                "Penerbit",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                book.publisher,
                style: GoogleFonts.poppins(fontSize: 16),
              ),

              const SizedBox(height: 16),

              Text(
                "Rating",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              buildStars(),

              const SizedBox(height: 20),

              Text(
                "Sinopsis",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                book.overview,
                style: GoogleFonts.poppins(fontSize: 15),
              ),

              const SizedBox(height: 20),

              Text(
                "Status",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: Colors.blue[100],
                ),
                child: Text(
                  book.status,
                  style: GoogleFonts.poppins(fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
