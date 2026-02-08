import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import '../models/quote_model.dart';

class QuoteContent extends StatelessWidget {
  final QuoteModel quote;

  const QuoteContent({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.format_quote_rounded, color: Colors.white70, size: 50),
          const SizedBox(height: 20),
          Text(
            quote.text,
            style: GoogleFonts.cinzel(
              textStyle: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                height: 1.3,
                shadows: [
                  Shadow(blurRadius: 10, color: Colors.black, offset: Offset(2, 2)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "- ${quote.author}",
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 40),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.white, size: 30),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Added to Favorites')),
            );
          },
        ),
        const SizedBox(width: 20),
        IconButton(
          icon: const Icon(Icons.share, color: Colors.white, size: 30),
          onPressed: () {
            Share.share('"${quote.text}" - ${quote.author}');
          },
        ),
      ],
    );
  }
}