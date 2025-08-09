import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';
import 'package:get/get.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedSemester = 'All Semesters';
  String _sortBy = 'Date (Recent First)';
  String _searchQuery = '';

  final List<String> _semesters = [
    'All Semesters',
    '1st Semester',
    '2nd Semester',
    '3rd Semester',
    '4th Semester',
    '5th Semester',
    '6th Semester',
    '7th Semester',
    '8th Semester',
  ];

  final List<String> _sortOptions = [
    'Date (Recent First)',
    'Date (Oldest First)',
    'Amount (High to Low)',
    'Amount (Low to High)',
    'Type (Receipt First)',
    'Type (Invoice First)',
  ];

  // Dummy transaction data
  final List<Transaction> _allTransactions = [
    Transaction(
      id: 'TXN001',
      title: '2nd sem back form fee rec from esewa',
      description: 'Second semester back form fee received from eSewa',
      amount: 2000.00,
      date: DateTime(2025, 8, 3),
      type: TransactionType.receipt,
      semester: '2nd Semester',
      paymentMethod: 'eSewa',
      status: TransactionStatus.completed,
      reference: '2082/04/18',
    ),
    Transaction(
      id: 'TXN002',
      title: '2nd sem back form fee rec from esewa',
      description: 'Second semester back form fee invoice',
      amount: 2000.00,
      date: DateTime(2025, 8, 3),
      type: TransactionType.invoice,
      semester: '2nd Semester',
      paymentMethod: 'eSewa',
      status: TransactionStatus.pending,
      reference: '2082/04/18',
    ),
    Transaction(
      id: 'TXN003',
      title: 'fee form bank',
      description: 'Fee payment through bank transfer',
      amount: 10000.00,
      date: DateTime(2025, 7, 13),
      type: TransactionType.receipt,
      semester: '3rd Semester',
      paymentMethod: 'Bank Transfer',
      status: TransactionStatus.completed,
      reference: 'txn251285475.2025/07/13',
      receiptDate: '2082/03/29',
    ),
    Transaction(
      id: 'TXN004',
      title: 'fee form bank',
      description: 'Fee payment through bank transfer',
      amount: 5000.00,
      date: DateTime(2025, 7, 5),
      type: TransactionType.receipt,
      semester: '3rd Semester',
      paymentMethod: 'Bank Transfer',
      status: TransactionStatus.completed,
      reference: 'txn158326515.2025/07/05',
      receiptDate: '2082/03/21',
    ),
    Transaction(
      id: 'TXN005',
      title: 'admit card lost fine',
      description: 'Fine for lost admit card',
      amount: 50.00,
      date: DateTime(2025, 2, 12),
      type: TransactionType.invoice,
      semester: '2nd Semester',
      paymentMethod: 'Cash',
      status: TransactionStatus.completed,
      reference: '2082/02/12',
    ),
    Transaction(
      id: 'TXN006',
      title: '3rd sem form fee rec from esewa',
      description: 'Third semester form fee received from eSewa',
      amount: 4200.00,
      date: DateTime(2025, 5, 14),
      type: TransactionType.receipt,
      semester: '3rd Semester',
      paymentMethod: 'eSewa',
      status: TransactionStatus.completed,
      reference: '2082/01/31',
    ),
    Transaction(
      id: 'TXN007',
      title: '3rd sem form fee rec from esewa',
      description: 'Third semester form fee invoice',
      amount: 4200.00,
      date: DateTime(2025, 5, 14),
      type: TransactionType.invoice,
      semester: '3rd Semester',
      paymentMethod: 'eSewa',
      status: TransactionStatus.pending,
      reference: '2082/01/31',
    ),
  ];

  // Current due amount
  final double _dueAmount = 5050.00;

  List<Transaction> get _filteredTransactions {
    List<Transaction> filtered = _allTransactions;

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (transaction) =>
                transaction.title.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                transaction.description.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ) ||
                transaction.reference.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    // Filter by semester
    if (_selectedSemester != 'All Semesters') {
      filtered = filtered
          .where((transaction) => transaction.semester == _selectedSemester)
          .toList();
    }

    // Sort transactions
    switch (_sortBy) {
      case 'Date (Recent First)':
        filtered.sort((a, b) => b.date.compareTo(a.date));
        break;
      case 'Date (Oldest First)':
        filtered.sort((a, b) => a.date.compareTo(b.date));
        break;
      case 'Amount (High to Low)':
        filtered.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case 'Amount (Low to High)':
        filtered.sort((a, b) => a.amount.compareTo(b.amount));
        break;
      case 'Type (Receipt First)':
        filtered.sort((a, b) => a.type.index.compareTo(b.type.index));
        break;
      case 'Type (Invoice First)':
        filtered.sort((a, b) => b.type.index.compareTo(a.type.index));
        break;
    }

    return filtered;
  }

  List<Transaction> get _dueTransactions {
    return _filteredTransactions
        .where((t) => t.status == TransactionStatus.pending)
        .toList();
  }

  List<Transaction> get _historyTransactions {
    return _filteredTransactions
        .where((t) => t.status == TransactionStatus.completed)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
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
            _buildDueAmountCard(),
            _buildSearchAndFilters(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildDuesTab(), _buildHistoryTab()],
              ),
            ),
          ],
        ),
      ),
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
          colors: [Colors.green.withOpacity(0.8), Colors.teal.withOpacity(0.9)],
        ),
      ),
      child: Row(
        children: [
          FadeInLeft(
            child: const FaIcon(
              FontAwesomeIcons.creditCard,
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
                  'Transactions',
                  style: TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Manage your payment history and dues',
                  style: TextStyle(color: WHITE_COLOR, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDueAmountCard() {
    return SlideInDown(
      duration: const Duration(milliseconds: 600),
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.red.withOpacity(0.8), Colors.pink.withOpacity(0.9)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Due Amount',
                  style: TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'NPR ${_dueAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: WHITE_COLOR.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const FaIcon(
                FontAwesomeIcons.exclamationTriangle,
                color: WHITE_COLOR,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return SlideInUp(
      duration: const Duration(milliseconds: 700),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search transactions...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const FaIcon(
                  FontAwesomeIcons.magnifyingGlass,
                  color: Colors.grey,
                  size: 16,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const FaIcon(FontAwesomeIcons.xmark, size: 16),
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 12),
            // Filter Row
            Row(
              children: [
                Expanded(
                  child: _buildFilterDropdown(
                    'Semester',
                    _selectedSemester,
                    _semesters,
                    (value) => setState(() => _selectedSemester = value!),
                    FontAwesomeIcons.graduationCap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterDropdown(
                    'Sort By',
                    _sortBy,
                    _sortOptions,
                    (value) => setState(() => _sortBy = value!),
                    FontAwesomeIcons.sort,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterDropdown(
    String label,
    String value,
    List<String> options,
    Function(String?) onChanged,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
        color: WHITE_COLOR,
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        icon: FaIcon(
          FontAwesomeIcons.chevronDown,
          size: 12,
          color: const Color.fromARGB(255, 44, 37, 37),
        ),
        items: options.map((option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Row(
              children: [
                FaIcon(icon, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    option,
                    style: const TextStyle(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(25),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.green,
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        labelColor: WHITE_COLOR,
        unselectedLabelColor: Colors.grey[600],
        labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        tabs: [
          Tab(
            icon: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.exclamationTriangle, size: 16),
                const SizedBox(width: 8),
                Text('Dues (${_dueTransactions.length})'),
              ],
            ),
          ),
          Tab(
            icon: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.history, size: 16),
                const SizedBox(width: 8),
                Text('History (${_historyTransactions.length})'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDuesTab() {
    final dues = _dueTransactions;

    if (dues.isEmpty) {
      return _buildEmptyState(
        'No pending dues',
        'All your payments are up to date!',
        FontAwesomeIcons.checkCircle,
        Colors.green,
      );
    }

    return FadeInUp(
      duration: const Duration(milliseconds: 800),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: dues.length,
        itemBuilder: (context, index) {
          return SlideInLeft(
            delay: Duration(milliseconds: 100 * index),
            child: _buildTransactionCard(dues[index]),
          );
        },
      ),
    );
  }

  Widget _buildHistoryTab() {
    final history = _historyTransactions;

    if (history.isEmpty) {
      return _buildEmptyState(
        'No transaction history',
        'Your completed transactions will appear here',
        FontAwesomeIcons.receipt,
        Colors.blue,
      );
    }

    return FadeInUp(
      duration: const Duration(milliseconds: 800),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: history.length,
        itemBuilder: (context, index) {
          return SlideInRight(
            delay: Duration(milliseconds: 100 * index),
            child: _buildTransactionCard(history[index]),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Center(
      child: FadeIn(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, size: 64, color: color.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionCard(Transaction transaction) {
    final isReceipt = transaction.type == TransactionType.receipt;
    final color = isReceipt ? Colors.green : Colors.orange;
    final isPending = transaction.status == TransactionStatus.pending;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: WHITE_COLOR,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(width: 4, color: isPending ? Colors.red : color),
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
        onTap: () => _navigateToTransactionDetail(transaction),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: FaIcon(
            isReceipt ? FontAwesomeIcons.receipt : FontAwesomeIcons.fileInvoice,
            color: color,
            size: 20,
          ),
        ),
        title: Text(
          transaction.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              transaction.description,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.calendar,
                  size: 10,
                  color: Colors.grey[500],
                ),
                const SizedBox(width: 4),
                Text(
                  _formatDate(transaction.date),
                  style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                ),
                const SizedBox(width: 12),
                FaIcon(
                  FontAwesomeIcons.graduationCap,
                  size: 10,
                  color: Colors.grey[500],
                ),
                const SizedBox(width: 4),
                Text(
                  transaction.semester,
                  style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                ),
              ],
            ),
            if (transaction.receiptDate != null) ...[
              const SizedBox(height: 2),
              Text(
                'Receipt: ${transaction.receiptDate}',
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
              ),
            ],
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'NPR ${transaction.amount.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isPending ? Colors.red : color,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isReceipt
                    ? Colors.green.withOpacity(0.1)
                    : Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                isReceipt ? 'Receipt' : 'Invoice',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
            if (isPending) ...[
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'PENDING',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _navigateToTransactionDetail(Transaction transaction) {
    Get.to(
      () => TransactionDetailPage(transaction: transaction),
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 300),
    );
  }
}

// Transaction Detail Page
class TransactionDetailPage extends StatelessWidget {
  final Transaction transaction;

  const TransactionDetailPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction Details'),
        backgroundColor: Colors.green,
        foregroundColor: WHITE_COLOR,
        elevation: 0,
      ),
      body: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildStatusCard(),
              const SizedBox(height: 16),
              _buildTransactionInfo(),
              const SizedBox(height: 16),
              _buildPaymentInfo(),
              const SizedBox(height: 16),
              _buildAdditionalInfo(),
              const SizedBox(height: 24),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    final isReceipt = transaction.type == TransactionType.receipt;
    final color = isReceipt ? Colors.green : Colors.orange;
    final isPending = transaction.status == TransactionStatus.pending;

    return SlideInDown(
      duration: const Duration(milliseconds: 600),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.8), color.withOpacity(0.9)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            FaIcon(
              isReceipt
                  ? FontAwesomeIcons.receipt
                  : FontAwesomeIcons.fileInvoice,
              color: WHITE_COLOR,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'NPR ${transaction.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                color: WHITE_COLOR,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: WHITE_COLOR.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isPending
                    ? 'PENDING PAYMENT'
                    : '${isReceipt ? 'RECEIPT' : 'INVOICE'} - COMPLETED',
                style: const TextStyle(
                  color: WHITE_COLOR,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionInfo() {
    return SlideInLeft(
      duration: const Duration(milliseconds: 700),
      child: _buildInfoCard(
        'Transaction Information',
        FontAwesomeIcons.info,
        Colors.blue,
        [
          _buildInfoRow(
            'Transaction ID',
            transaction.id,
            FontAwesomeIcons.hashtag,
          ),
          _buildInfoRow('Title', transaction.title, FontAwesomeIcons.fileText),
          _buildInfoRow(
            'Description',
            transaction.description,
            FontAwesomeIcons.alignLeft,
          ),
          _buildInfoRow(
            'Reference',
            transaction.reference,
            FontAwesomeIcons.link,
          ),
          _buildInfoRow(
            'Date',
            _formatDate(transaction.date),
            FontAwesomeIcons.calendar,
          ),
          if (transaction.receiptDate != null)
            _buildInfoRow(
              'Receipt Date',
              transaction.receiptDate!,
              FontAwesomeIcons.receipt,
            ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfo() {
    return SlideInRight(
      duration: const Duration(milliseconds: 800),
      child: _buildInfoCard(
        'Payment Information',
        FontAwesomeIcons.creditCard,
        Colors.purple,
        [
          _buildInfoRow(
            'Amount',
            'NPR ${transaction.amount.toStringAsFixed(2)}',
            FontAwesomeIcons.dollarSign,
          ),
          _buildInfoRow(
            'Payment Method',
            transaction.paymentMethod,
            FontAwesomeIcons.wallet,
          ),
          _buildInfoRow(
            'Type',
            transaction.type == TransactionType.receipt ? 'Receipt' : 'Invoice',
            FontAwesomeIcons.fileInvoice,
          ),
          _buildInfoRow(
            'Status',
            transaction.status == TransactionStatus.completed
                ? 'Completed'
                : 'Pending',
            FontAwesomeIcons.checkCircle,
          ),
        ],
      ),
    );
  }

  Widget _buildAdditionalInfo() {
    return SlideInUp(
      duration: const Duration(milliseconds: 900),
      child: _buildInfoCard(
        'Academic Information',
        FontAwesomeIcons.graduationCap,
        Colors.indigo,
        [
          _buildInfoRow(
            'Semester',
            transaction.semester,
            FontAwesomeIcons.school,
          ),
          _buildInfoRow(
            'Academic Year',
            '2082/2083',
            FontAwesomeIcons.calendarAlt,
          ),
          _buildInfoRow('Student ID', '33', FontAwesomeIcons.idCard),
        ],
      ),
    );
  }

  Widget _buildInfoCard(
    String title,
    IconData icon,
    Color color,
    List<Widget> children,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: WHITE_COLOR,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FaIcon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FaIcon(icon, size: 14, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return SlideInUp(
      duration: const Duration(milliseconds: 1000),
      child: Column(
        children: [
          if (transaction.status == TransactionStatus.pending) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Handle payment
                  Get.snackbar(
                    'Payment',
                    'Redirecting to payment gateway...',
                    backgroundColor: Colors.green,
                    colorText: WHITE_COLOR,
                  );
                },
                icon: const FaIcon(
                  FontAwesomeIcons.creditCard,
                  color: WHITE_COLOR,
                ),
                label: const Text(
                  'Pay Now',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: WHITE_COLOR,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Handle download receipt
                    Get.snackbar(
                      'Download',
                      'Receipt downloaded successfully!',
                      backgroundColor: Colors.blue,
                      colorText: WHITE_COLOR,
                    );
                  },
                  icon: const FaIcon(FontAwesomeIcons.download, size: 16),
                  label: const Text('Download'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Colors.blue),
                    foregroundColor: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Handle share
                    Get.snackbar(
                      'Share',
                      'Transaction details shared!',
                      backgroundColor: Colors.orange,
                      colorText: WHITE_COLOR,
                    );
                  },
                  icon: const FaIcon(FontAwesomeIcons.share, size: 16),
                  label: const Text('Share'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Colors.orange),
                    foregroundColor: Colors.orange,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Transaction Model
class Transaction {
  final String id;
  final String title;
  final String description;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String semester;
  final String paymentMethod;
  final TransactionStatus status;
  final String reference;
  final String? receiptDate;

  Transaction({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    required this.semester,
    required this.paymentMethod,
    required this.status,
    required this.reference,
    this.receiptDate,
  });
}

enum TransactionType { receipt, invoice }

enum TransactionStatus { completed, pending }
