import 'package:flutter/material.dart';

class VisionBoardFullUI extends StatefulWidget {
  const VisionBoardFullUI({super.key});

  @override
  State<VisionBoardFullUI> createState() => _VisionBoardFullUIState();
}

class _VisionBoardFullUIState extends State<VisionBoardFullUI> {
  final List<TextEditingController> _personalGoals = List.generate(4, (_) => TextEditingController());
  final List<TextEditingController> _travelGoals = List.generate(4, (_) => TextEditingController());
  final List<TextEditingController> _financialGoals = List.generate(4, (_) => TextEditingController());
  final List<TextEditingController> _careerGoals = List.generate(4, (_) => TextEditingController());
  final List<TextEditingController> _healthGoals = List.generate(4, (_) => TextEditingController());
  final List<TextEditingController> _topGoals = List.generate(5, (_) => TextEditingController());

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
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back arrow
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.red, size: 32),
                    onPressed: () => Navigator.pop(context),
                  ),
                  // 2025 VISION BOARD title
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '20',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        'VISION',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        '25',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        'BOARD',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Top 5 Goals card
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.cyan[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TOP 5 GOALS',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        ...List.generate(5, (i) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: TextField(
                            controller: _topGoals[i],
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: '',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 2),
                            ),
                            style: const TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        )),
                      ],
                    ),
                  ),
                  // Goal sections
                  _goalSection('PERSONAL GOALS', _personalGoals),
                  _goalSection('TRAVEL GOALS', _travelGoals),
                  _goalSection('FINANCIAL GOALS', _financialGoals),
                  _goalSection('CAREER GOALS', _careerGoals),
                  _goalSection('HEALTH GOALS', _healthGoals),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _goalSection(String title, List<TextEditingController> controllers) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 2),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          ...List.generate(4, (i) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: TextField(
              controller: controllers[i],
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: '',
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 2),
              ),
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
          )),
        ],
      ),
    );
  }
} 