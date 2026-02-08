import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../services/quote_service.dart';
import '../models/quote_model.dart';
import '../widgets/quote_background.dart';
import '../widgets/quote_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final QuoteService _quoteService = QuoteService();

  Future<QuoteModel?> _loadQuote() async {
    return await _quoteService.fetchRandomQuote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CarouselSlider.builder(
        itemCount: 100,
        options: CarouselOptions(
          height: double.infinity,
          viewportFraction: 1.0,
          scrollDirection: Axis.vertical,
          enableInfiniteScroll: true,
          enlargeCenterPage: false,
        ),
        itemBuilder: (context, index, realIndex) {
          return FutureBuilder<QuoteModel?>(
            future: _loadQuote(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    QuoteBackground(index: index),
                    const Center(child: CircularProgressIndicator(color: Colors.white)),
                  ],
                );
              }

              if (snapshot.hasError || !snapshot.hasData) {
                return const Center(
                  child: Text('Error loading quote', style: TextStyle(color: Colors.white)),
                );
              }

              return Stack(
                fit: StackFit.expand,
                children: [
                  QuoteBackground(index: index),
                  QuoteContent(quote: snapshot.data!),
                ],
              );
            },
          );
        },
      ),
    );
  }
}