import 'package:flutter/material.dart';

class VisionBoardUI extends StatefulWidget {
  const VisionBoardUI({super.key});

  @override
  State<VisionBoardUI> createState() => _VisionBoardUIState();
}

class _VisionBoardUIState extends State<VisionBoardUI> {
  final List<Map<String, dynamic>> _goals = [
    {
      'category': 'Top 5 Goals',
      'icon': Icons.star,
      'color': const Color(0xFF5EE6EC),
      'goals': [
        {'text': 'Learn Flutter Development', 'completed': false},
        {'text': 'Travel to Japan', 'completed': false},
        {'text': 'Start a Business', 'completed': false},
        {'text': 'Buy a House', 'completed': false},
        {'text': 'Learn Piano', 'completed': false},
      ],
    },
    {
      'category': 'Personal Goals',
      'icon': Icons.person,
      'color': const Color(0xFF0857C2),
      'goals': [
        {'text': 'Read 50 books this year', 'completed': false},
        {'text': 'Learn a new language', 'completed': false},
        {'text': 'Practice meditation daily', 'completed': false},
        {'text': 'Volunteer more often', 'completed': false},
      ],
    },
    {
      'category': 'Career Goals',
      'icon': Icons.work,
      'color': const Color(0xFF9C27B0),
      'goals': [
        {'text': 'Get promoted to Senior Developer', 'completed': false},
        {'text': 'Lead a major project', 'completed': false},
        {'text': 'Attend tech conferences', 'completed': false},
        {'text': 'Build a portfolio website', 'completed': false},
      ],
    },
    {
      'category': 'Financial Goals',
      'icon': Icons.account_balance_wallet,
      'color': const Color(0xFF4CAF50),
      'goals': [
        {'text': 'Save \$10,000 this year', 'completed': false},
        {'text': 'Invest in stocks', 'completed': false},
        {'text': 'Pay off student loans', 'completed': false},
        {'text': 'Create emergency fund', 'completed': false},
      ],
    },
    {
      'category': 'Health Goals',
      'icon': Icons.favorite,
      'color': const Color(0xFFFF6B35),
      'goals': [
        {'text': 'Exercise 5 times a week', 'completed': false},
        {'text': 'Eat more vegetables', 'completed': false},
        {'text': 'Get 8 hours of sleep', 'completed': false},
        {'text': 'Run a marathon', 'completed': false},
      ],
    },
    {
      'category': 'Travel Goals',
      'icon': Icons.flight,
      'color': const Color(0xFF00BCD4),
      'goals': [
        {'text': 'Visit 5 new countries', 'completed': false},
        {'text': 'Go on a road trip', 'completed': false},
        {'text': 'Visit all continents', 'completed': false},
        {'text': 'Learn to surf', 'completed': false},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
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
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Vision Board',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),
              
              // Vision Board Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        
                        // Header Section
                        const Text(
                          'Your Vision',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Dream big and make it happen',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 32),
                        
                        // Progress Overview
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      _getTotalGoals().toString(),
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF0857C2),
                                      ),
                                    ),
                                    const Text(
                                      'Total Goals',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      _getCompletedGoals().toString(),
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF4CAF50),
                                      ),
                                    ),
                                    const Text(
                                      'Completed',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      '${_getProgressPercentage()}%',
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF9C27B0),
                                      ),
                                    ),
                                    const Text(
                                      'Progress',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Goals Sections
                        ..._goals.map((category) => _buildGoalCategory(category)),
                        
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddGoalDialog(),
        backgroundColor: const Color(0xFF0857C2),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Goal'),
      ),
    );
  }

  Widget _buildGoalCategory(Map<String, dynamic> category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: category['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    category['icon'],
                    color: category['color'],
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    category['category'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Text(
                  '${_getCategoryProgress(category)}%',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: category['color'],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...category['goals'].map<Widget>((goal) => _buildGoalItem(goal, category)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalItem(Map<String, dynamic> goal, Map<String, dynamic> category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: goal['completed'] ? Colors.green[50] : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: goal['completed'] ? Colors.green[200]! : Colors.grey[300]!,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                goal['completed'] = !goal['completed'];
              });
            },
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: goal['completed'] ? Colors.green : Colors.grey[300],
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: goal['completed'] ? Colors.green : Colors.grey[400]!,
                ),
              ),
              child: goal['completed']
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              goal['text'],
              style: TextStyle(
                fontSize: 16,
                color: goal['completed'] ? Colors.green[700] : Colors.black87,
                decoration: goal['completed'] ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddGoalDialog() {
    final textController = TextEditingController();
    String selectedCategory = _goals[0]['category'];
    Color selectedColor = _goals[0]['color'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Add New Goal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: textController,
              decoration: const InputDecoration(
                labelText: 'Goal Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: _goals.map<DropdownMenuItem<String>>((category) {
                return DropdownMenuItem<String>(
                  value: category['category'] as String,
                  child: Text(category['category'] as String),
                );
              }).toList(),
              onChanged: (value) {
                selectedCategory = value!;
                selectedColor = _goals.firstWhere((c) => c['category'] == value)['color'];
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (textController.text.isNotEmpty) {
                setState(() {
                  final category = _goals.firstWhere((c) => c['category'] == selectedCategory);
                  category['goals'].add({
                    'text': textController.text,
                    'completed': false,
                  });
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0857C2),
              foregroundColor: Colors.white,
            ),
            child: const Text('Add Goal'),
          ),
        ],
      ),
    );
  }

  int _getTotalGoals() {
    return _goals.fold(0, (sum, category) => sum + (category['goals'] as List).length);
  }

  int _getCompletedGoals() {
    return _goals.fold(0, (sum, category) {
      return sum + (category['goals'] as List).where((goal) => goal['completed']).length;
    });
  }

  int _getProgressPercentage() {
    final total = _getTotalGoals();
    if (total == 0) return 0;
    return ((_getCompletedGoals() / total) * 100).round();
  }

  int _getCategoryProgress(Map<String, dynamic> category) {
    final goals = category['goals'] as List;
    if (goals.isEmpty) return 0;
    final completed = goals.where((goal) => goal['completed']).length;
    return ((completed / goals.length) * 100).round();
  }
} 