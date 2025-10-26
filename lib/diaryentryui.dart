import 'package:flutter/material.dart';

class DiaryEntryUI extends StatefulWidget {
  const DiaryEntryUI({super.key});

  @override
  State<DiaryEntryUI> createState() => _DiaryEntryUIState();
}

class _DiaryEntryUIState extends State<DiaryEntryUI> {
  final TextEditingController _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
              Color(0xFF5EE6EC),
              Color(0xFF0857C2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.red, size: 32),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.menu_book_rounded, size: 40, color: Colors.black),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, color: Colors.black, size: 32),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              // Date
              Padding(
                padding: const EdgeInsets.only(right: 24.0, top: 8.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '07 JULY, 2025',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black.withOpacity(0.7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              // Dear diary script
              const Padding(
                padding: EdgeInsets.only(left: 24.0, top: 16.0),
                child: Text(
                  'Dear diary...',
                  style: TextStyle(
                    fontFamily: 'DancingScript',
                    fontSize: 28,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              // Large text area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: TextField(
                    controller: _textController,
                    maxLines: null,
                    expands: true,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: 'Montserrat',
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'TEXT',
                      hintStyle: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'Montserrat',
                      ),
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 