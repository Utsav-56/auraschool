import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  // Dummy data for library items
  final List<LibraryBook> holdings = [
    LibraryBook(
      id: 'LB001',
      name: 'Data Structures and Algorithms',
      author: 'Robert Sedgewick',
      publisher: 'Addison-Wesley',
      timeTaken: DateTime.now().subtract(const Duration(days: 15)),
      dueDate: DateTime.now().add(const Duration(days: 15)),
      logoUrl: null,
      status: BookStatus.issued,
    ),
    LibraryBook(
      id: 'LB002',
      name: 'Clean Code',
      author: 'Robert C. Martin',
      publisher: 'Prentice Hall',
      timeTaken: DateTime.now().subtract(const Duration(days: 8)),
      dueDate: DateTime.now().add(const Duration(days: 22)),
      logoUrl: null,
      status: BookStatus.issued,
    ),
    LibraryBook(
      id: 'LB003',
      name: 'Flutter Development',
      author: 'Eric Windmill',
      publisher: 'Manning Publications',
      timeTaken: DateTime.now().subtract(const Duration(days: 3)),
      dueDate: DateTime.now().add(const Duration(days: 27)),
      logoUrl: null,
      status: BookStatus.issued,
    ),
  ];

  final List<LibraryBook> requested = [
    LibraryBook(
      id: null,
      name: 'Design Patterns',
      author: 'Gang of Four',
      publisher: 'Addison-Wesley',
      requestDate: DateTime.now().subtract(const Duration(days: 5)),
      status: BookStatus.pending,
    ),
    LibraryBook(
      id: null,
      name: 'System Design Interview',
      author: 'Alex Xu',
      publisher: 'Independently Published',
      requestDate: DateTime.now().subtract(const Duration(days: 2)),
      status: BookStatus.available,
    ),
    LibraryBook(
      id: null,
      name: 'Machine Learning Yearning',
      author: 'Andrew Ng',
      publisher: 'Stanford University',
      requestDate: DateTime.now().subtract(const Duration(days: 1)),
      status: BookStatus.pending,
    ),
  ];

  final List<LibraryBook> history = [
    LibraryBook(
      id: 'LB004',
      name: 'Introduction to Algorithms',
      author: 'Thomas H. Cormen',
      publisher: 'MIT Press',
      timeTaken: DateTime.now().subtract(const Duration(days: 45)),
      returnDate: DateTime.now().subtract(const Duration(days: 15)),
      status: BookStatus.returned,
    ),
    LibraryBook(
      id: 'LB005',
      name: 'Operating System Concepts',
      author: 'Abraham Silberschatz',
      publisher: 'Wiley',
      timeTaken: DateTime.now().subtract(const Duration(days: 75)),
      returnDate: DateTime.now().subtract(const Duration(days: 45)),
      status: BookStatus.returned,
    ),
    LibraryBook(
      id: 'LB006',
      name: 'Database Management Systems',
      author: 'Ramez Elmasri',
      publisher: 'Pearson',
      timeTaken: DateTime.now().subtract(const Duration(days: 105)),
      returnDate: DateTime.now().subtract(const Duration(days: 75)),
      status: BookStatus.returned,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildHoldingsTab(),
                  _buildRequestedTab(),
                  _buildHistoryTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: MyBottomNavBar(),
      drawer: MyAppDrawer(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.indigo.withOpacity(0.8),
            Colors.blue.withOpacity(0.9),
          ],
        ),
      ),
      child: Row(
        children: [
          FadeInLeft(
            child: const FaIcon(
              FontAwesomeIcons.book,
              color: WHITE_COLOR,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          FadeInRight(
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Library',
                  style: TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Manage your books and requests',
                  style: TextStyle(color: WHITE_COLOR, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(25),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.indigo,
          boxShadow: [
            BoxShadow(
              color: Colors.indigo.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        labelColor: WHITE_COLOR,
        unselectedLabelColor: Colors.grey[600],
        labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        tabs: const [
          Tab(
            icon: FaIcon(FontAwesomeIcons.handHoldingHeart, size: 16),
            text: 'Holdings',
          ),
          Tab(
            icon: FaIcon(FontAwesomeIcons.clock, size: 16),
            text: 'Requested',
          ),
          Tab(
            icon: FaIcon(FontAwesomeIcons.history, size: 16),
            text: 'History',
          ),
        ],
      ),
    );
  }

  Widget _buildHoldingsTab() {
    return holdings.isEmpty
        ? _buildEmptyState(
            'No books currently issued',
            FontAwesomeIcons.bookOpen,
          )
        : FadeInUp(
            duration: const Duration(milliseconds: 600),
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: holdings.length,
              itemBuilder: (context, index) {
                return SlideInLeft(
                  delay: Duration(milliseconds: 100 * index),
                  child: _buildHoldingCard(holdings[index]),
                );
              },
            ),
          );
  }

  Widget _buildRequestedTab() {
    return requested.isEmpty
        ? _buildEmptyState('No book requests', FontAwesomeIcons.bookmark)
        : FadeInUp(
            duration: const Duration(milliseconds: 600),
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: requested.length,
              itemBuilder: (context, index) {
                return SlideInRight(
                  delay: Duration(milliseconds: 100 * index),
                  child: _buildRequestedCard(requested[index]),
                );
              },
            ),
          );
  }

  Widget _buildHistoryTab() {
    return history.isEmpty
        ? _buildEmptyState(
            'No reading history',
            FontAwesomeIcons.clockRotateLeft,
          )
        : FadeInUp(
            duration: const Duration(milliseconds: 600),
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: history.length,
              itemBuilder: (context, index) {
                return SlideInUp(
                  delay: Duration(milliseconds: 100 * index),
                  child: _buildHistoryCard(history[index]),
                );
              },
            ),
          );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: FadeIn(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHoldingCard(LibraryBook book) {
    final daysLeft = book.dueDate?.difference(DateTime.now()).inDays ?? 0;
    final isOverdue = daysLeft < 0;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: WHITE_COLOR,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(
            width: 4,
            color: isOverdue ? Colors.red : Colors.green,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: _buildBookImage(book),
        title: Text(
          book.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ID: ${book.id} • ${book.author}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              'Taken: ${_formatDate(book.timeTaken!)}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                FaIcon(
                  isOverdue
                      ? FontAwesomeIcons.triangleExclamation
                      : FontAwesomeIcons.calendar,
                  size: 12,
                  color: isOverdue ? Colors.red : Colors.green,
                ),
                const SizedBox(width: 4),
                Text(
                  isOverdue
                      ? 'Overdue by ${daysLeft.abs()} days'
                      : 'Due in $daysLeft days',
                  style: TextStyle(
                    fontSize: 12,
                    color: isOverdue ? Colors.red : Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isOverdue
                ? Colors.red.withOpacity(0.1)
                : Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            isOverdue ? 'OVERDUE' : 'ISSUED',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: isOverdue ? Colors.red : Colors.green,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequestedCard(LibraryBook book) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: WHITE_COLOR,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(width: 4, color: _getStatusColor(book.status)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: _buildBookImage(book),
        title: Text(
          book.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${book.author} • ${book.publisher}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              'Requested: ${_formatDate(book.requestDate!)}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                FaIcon(
                  _getStatusIcon(book.status),
                  size: 12,
                  color: _getStatusColor(book.status),
                ),
                const SizedBox(width: 4),
                Text(
                  _getStatusText(book.status),
                  style: TextStyle(
                    fontSize: 12,
                    color: _getStatusColor(book.status),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getStatusColor(book.status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _getStatusText(book.status).toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: _getStatusColor(book.status),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryCard(LibraryBook book) {
    final duration = book.returnDate!.difference(book.timeTaken!).inDays;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: WHITE_COLOR,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(width: 4, color: Colors.grey[400]!)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: _buildBookImage(book),
        title: Text(
          book.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ID: ${book.id} • ${book.author}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              'Issued: ${_formatDate(book.timeTaken!)}',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              'Returned: ${_formatDate(book.returnDate!)}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const FaIcon(
                  FontAwesomeIcons.clock,
                  size: 12,
                  color: Colors.blue,
                ),
                const SizedBox(width: 4),
                Text(
                  'Read for $duration days',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'RETURNED',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookImage(LibraryBook book) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.indigo.withOpacity(0.2)),
      ),
      child: book.logoUrl != null
          ? Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Center(
                  child: Image.network(
                    book.logoUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: const FaIcon(
                          FontAwesomeIcons.book,
                          color: Colors.indigo,
                          size: 24,
                        ),
                      );
                    },
                  ),
                ),
              ),
            )
          : const FaIcon(FontAwesomeIcons.book, color: Colors.indigo, size: 24),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Color _getStatusColor(BookStatus status) {
    switch (status) {
      case BookStatus.available:
        return Colors.green;
      case BookStatus.pending:
        return Colors.orange;
      case BookStatus.issued:
        return Colors.blue;
      case BookStatus.returned:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(BookStatus status) {
    switch (status) {
      case BookStatus.available:
        return FontAwesomeIcons.check;
      case BookStatus.pending:
        return FontAwesomeIcons.clock;
      case BookStatus.issued:
        return FontAwesomeIcons.handHoldingHeart;
      case BookStatus.returned:
        return FontAwesomeIcons.checkDouble;
    }
  }

  String _getStatusText(BookStatus status) {
    switch (status) {
      case BookStatus.available:
        return 'Available';
      case BookStatus.pending:
        return 'Pending';
      case BookStatus.issued:
        return 'Issued';
      case BookStatus.returned:
        return 'Returned';
    }
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () {
        _showBookRequestDialog();
      },
      backgroundColor: Colors.indigo,
      icon: const FaIcon(FontAwesomeIcons.plus, color: WHITE_COLOR),
      label: const Text(
        'Request Book',
        style: TextStyle(color: WHITE_COLOR, fontWeight: FontWeight.bold),
      ),
    );
  }

  void _showBookRequestDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            FaIcon(FontAwesomeIcons.bookBookmark, color: Colors.indigo),
            SizedBox(width: 8),
            Text('Request a Book'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Book Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.book),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Author',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Publisher (Optional)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.business),
              ),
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
              Navigator.pop(context);
              // Add book request logic here
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Book request submitted successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: WHITE_COLOR,
            ),
            child: const Text('Request'),
          ),
        ],
      ),
    );
  }
}

class LibraryBook {
  final String? id;
  final String name;
  final String author;
  final String publisher;
  final DateTime? timeTaken;
  final DateTime? dueDate;
  final DateTime? returnDate;
  final DateTime? requestDate;
  final String? logoUrl;
  final BookStatus status;

  LibraryBook({
    this.id,
    required this.name,
    required this.author,
    required this.publisher,
    this.timeTaken,
    this.dueDate,
    this.returnDate,
    this.requestDate,
    this.logoUrl,
    required this.status,
  });
}

enum BookStatus { available, pending, issued, returned }
