import 'package:flutter/material.dart';
import 'package:jairoibe/services/shared_preferences_service.dart';

class DiaryListUI extends StatefulWidget {
  const DiaryListUI({super.key});

  @override
  State<DiaryListUI> createState() => _DiaryListUIState();
}

class _DiaryListUIState extends State<DiaryListUI> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _entries = [];
  String _search = '';

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final entries = await SharedPreferencesService.loadDiaryEntries();
    setState(() {
      _entries.clear();
      _entries.addAll(entries);
    });
  }

  Future<void> _saveEntries() async {
    await SharedPreferencesService.saveDiaryEntries(_entries);
  }

  @override
  Widget build(BuildContext context) {
    final filteredEntries = _entries
        .where((e) => e['title']!.toLowerCase().contains(_search.toLowerCase()))
        .toList();
    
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
                        'My Diary',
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
              
              // Diary Content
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
                  child: Column(
                    children: [
                      // Search Section
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your Memories',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Capture and relive your precious moments',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 24),
                            
                            // Search Bar
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.grey[300]!),
                              ),
                              child: TextField(
                                controller: _searchController,
                                onChanged: (val) => setState(() => _search = val),
                                decoration: const InputDecoration(
                                  hintText: 'Search your diary entries...',
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Diary Entries
                      Expanded(
                        child: filteredEntries.isEmpty
                            ? _buildEmptyState()
                            : ListView.builder(
                                padding: const EdgeInsets.symmetric(horizontal: 24),
                                itemCount: filteredEntries.length,
                                itemBuilder: (context, idx) {
                                  final entry = filteredEntries[idx];
                                  return _buildDiaryCard(entry, idx);
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEntryDialog(),
        backgroundColor: const Color(0xFF0857C2),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Entry'),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.menu_book_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No diary entries yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start writing your first diary entry!',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiaryCard(Map<String, dynamic> entry, int index) {
    return GestureDetector(
      onTap: () async {
        final updated = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DiaryEntryUI(
              title: entry['title']!,
              date: entry['date']!,
              text: entry['text']!,
            ),
          ),
        );
        if (updated != null && updated is String) {
          setState(() {
            entry['text'] = updated;
          });
          await _saveEntries();
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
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
                  GestureDetector(
                    onTap: () => _showMoodSelectionDialog(entry),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: entry['color'].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: entry['color'].withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        entry['mood'],
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry['title'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          entry['date'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Delete button
                  IconButton(
                    onPressed: () => _showDeleteDialog(entry),
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey[400],
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                entry['text'],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddEntryDialog() {
    final titleController = TextEditingController();
    final textController = TextEditingController();
    String selectedMood = '😊';
    Color selectedColor = const Color(0xFF5EE6EC);

    final List<String> moods = ['😊', '💪', '🎉', '😌', '🤔', '😢', '😡', '😴', '🥳', '😍'];
    final List<Color> moodColors = [
      const Color(0xFF5EE6EC),
      const Color(0xFF0857C2),
      const Color(0xFF9C27B0),
      const Color(0xFF4CAF50),
      const Color(0xFFFF6B35),
      const Color(0xFF2196F3),
      const Color(0xFFF44336),
      const Color(0xFF9E9E9E),
      const Color(0xFFFFC107),
      const Color(0xFFE91E63),
    ];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            'New Diary Entry',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: textController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'What happened today?',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'How are you feeling?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(moods.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setDialogState(() {
                        selectedMood = moods[index];
                        selectedColor = moodColors[index];
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: selectedMood == moods[index] 
                            ? moodColors[index].withOpacity(0.2) 
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: selectedMood == moods[index] 
                              ? moodColors[index] 
                              : Colors.grey[300]!,
                          width: selectedMood == moods[index] ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        moods[index],
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (titleController.text.isNotEmpty && textController.text.isNotEmpty) {
                  setState(() {
                    _entries.insert(0, {
                      'title': titleController.text,
                      'date': DateTime.now().toString().split(' ')[0],
                      'text': textController.text,
                      'mood': selectedMood,
                      'color': selectedColor,
                    });
                  });
                  await _saveEntries();
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0857C2),
                foregroundColor: Colors.white,
              ),
              child: const Text('Add Entry'),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoodSelectionDialog(Map<String, dynamic> entry) {
    final List<String> moods = ['😊', '💪', '🎉', '😌', '🤔', '😢', '😡', '😴', '🥳', '😍'];
    final List<Color> moodColors = [
      const Color(0xFF5EE6EC),
      const Color(0xFF0857C2),
      const Color(0xFF9C27B0),
      const Color(0xFF4CAF50),
      const Color(0xFFFF6B35),
      const Color(0xFF2196F3),
      const Color(0xFFF44336),
      const Color(0xFF9E9E9E),
      const Color(0xFFFFC107),
      const Color(0xFFE91E63),
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Change Mood',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select a new mood for this entry:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: List.generate(moods.length, (index) {
                return GestureDetector(
                  onTap: () async {
                    setState(() {
                      entry['mood'] = moods[index];
                      entry['color'] = moodColors[index];
                    });
                    await _saveEntries();
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: moodColors[index].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: entry['mood'] == moods[index] 
                            ? moodColors[index] 
                            : Colors.grey[300]!,
                        width: entry['mood'] == moods[index] ? 2 : 1,
                      ),
                    ),
                    child: Text(
                      moods[index],
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(Map<String, dynamic> entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Delete Entry',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to delete "${entry['title']}"? This action cannot be undone.',
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _entries.remove(entry);
              });
              Navigator.pop(context);
              _saveEntries();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class DiaryEntryUI extends StatefulWidget {
  final String title;
  final String date;
  final String text;
  const DiaryEntryUI({super.key, required this.title, required this.date, required this.text});

  @override
  State<DiaryEntryUI> createState() => _DiaryEntryUIState();
}

class _DiaryEntryUIState extends State<DiaryEntryUI> {
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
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
                    onPressed: () => Navigator.pop(context, _textController.text),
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
                    icon: const Icon(Icons.save, color: Colors.black, size: 32),
                    onPressed: () => Navigator.pop(context, _textController.text),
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
                  widget.date,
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
    );
  }
} 