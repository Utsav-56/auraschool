import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';
import 'dart:io';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _picker = ImagePicker();
  String? _profileImagePath;
  bool _isEditing = false;

  // Profile Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _rollNoController = TextEditingController();
  final TextEditingController _classController = TextEditingController();
  final TextEditingController _sectionController = TextEditingController();

  // Parent Controllers
  final TextEditingController _fatherNameController = TextEditingController();
  final TextEditingController _fatherPhoneController = TextEditingController();
  final TextEditingController _fatherEmailController = TextEditingController();
  final TextEditingController _motherNameController = TextEditingController();
  final TextEditingController _motherPhoneController = TextEditingController();
  final TextEditingController _motherEmailController = TextEditingController();

  // Primary Contact
  final TextEditingController _primaryContactController =
      TextEditingController();
  final TextEditingController _primaryPhoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    // Initialize with dummy data
    _nameController.text = "John Doe";
    _emailController.text = "john.doe@example.com";
    _phoneController.text = "+977 9841234567";
    _addressController.text = "Kathmandu, Nepal";
    _rollNoController.text = "33";
    _classController.text = "BCA 4th Semester";
    _sectionController.text = "A";

    _fatherNameController.text = "Robert Doe";
    _fatherPhoneController.text = "+977 9851234567";
    _fatherEmailController.text = "robert.doe@example.com";
    _motherNameController.text = "Jane Doe";
    _motherPhoneController.text = "+977 9861234567";
    _motherEmailController.text = "jane.doe@example.com";

    _primaryContactController.text = "Father";
    _primaryPhoneController.text = "+977 9851234567";
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _rollNoController.dispose();
    _classController.dispose();
    _sectionController.dispose();
    _fatherNameController.dispose();
    _fatherPhoneController.dispose();
    _fatherEmailController.dispose();
    _motherNameController.dispose();
    _motherPhoneController.dispose();
    _motherEmailController.dispose();
    _primaryContactController.dispose();
    _primaryPhoneController.dispose();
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
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildProfileCard(),
                    const SizedBox(height: 16),
                    _buildAcademicInfoCard(),
                    const SizedBox(height: 16),
                    _buildContactInfoCard(),
                    const SizedBox(height: 16),
                    _buildParentsInfoCard(),
                    const SizedBox(height: 16),
                    _buildPrimaryContactCard(),
                    const SizedBox(height: 100), // Space for FAB
                  ],
                ),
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
          colors: [Colors.teal.withOpacity(0.8), Colors.cyan.withOpacity(0.9)],
        ),
      ),
      child: Row(
        children: [
          FadeInLeft(
            child: const FaIcon(
              FontAwesomeIcons.userGraduate,
              color: WHITE_COLOR,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          FadeInRight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Profile',
                  style: TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _isEditing
                      ? 'Edit Mode - Tap save when done'
                      : 'Manage your personal information',
                  style: const TextStyle(color: WHITE_COLOR, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return SlideInUp(
      duration: const Duration(milliseconds: 600),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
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
          children: [
            _buildProfilePicture(),
            const SizedBox(height: 20),
            _buildEditableField(
              'Full Name',
              _nameController,
              FontAwesomeIcons.user,
              inputType: TextInputType.name,
            ),
            const SizedBox(height: 16),
            _buildEditableField(
              'Email Address',
              _emailController,
              FontAwesomeIcons.envelope,
              inputType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            _buildEditableField(
              'Phone Number',
              _phoneController,
              FontAwesomeIcons.phone,
              inputType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            _buildEditableField(
              'Address',
              _addressController,
              FontAwesomeIcons.locationDot,
              inputType: TextInputType.streetAddress,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Stack(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.teal.withOpacity(0.3), width: 4),
            boxShadow: [
              BoxShadow(
                color: Colors.teal.withOpacity(0.2),
                spreadRadius: 5,
                blurRadius: 15,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipOval(
            child: _profileImagePath != null
                ? Image.file(
                    File(_profileImagePath!),
                    fit: BoxFit.cover,
                    width: 120,
                    height: 120,
                  )
                : const CircleAvatar(
                    radius: 58,
                    backgroundImage: AssetImage("assets/images/pp.jpg"),
                  ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: _pickImage,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.teal,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const FaIcon(
                FontAwesomeIcons.camera,
                color: WHITE_COLOR,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAcademicInfoCard() {
    return SlideInLeft(
      duration: const Duration(milliseconds: 700),
      child: _buildCard(
        'Academic Information',
        FontAwesomeIcons.graduationCap,
        Colors.indigo,
        [
          _buildEditableField(
            'Roll Number',
            _rollNoController,
            FontAwesomeIcons.idCard,
          ),
          const SizedBox(height: 16),
          _buildEditableField(
            'Class/Semester',
            _classController,
            FontAwesomeIcons.school,
          ),
          const SizedBox(height: 16),
          _buildEditableField(
            'Section',
            _sectionController,
            FontAwesomeIcons.users,
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfoCard() {
    return SlideInRight(
      duration: const Duration(milliseconds: 800),
      child: _buildCard(
        'Contact Information',
        FontAwesomeIcons.addressBook,
        Colors.green,
        [
          _buildInfoDisplay(
            'Phone',
            _phoneController.text,
            FontAwesomeIcons.phone,
            Colors.green,
          ),
          const SizedBox(height: 12),
          _buildInfoDisplay(
            'Email',
            _emailController.text,
            FontAwesomeIcons.envelope,
            Colors.blue,
          ),
          const SizedBox(height: 12),
          _buildInfoDisplay(
            'Address',
            _addressController.text,
            FontAwesomeIcons.locationDot,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildParentsInfoCard() {
    return SlideInUp(
      duration: const Duration(milliseconds: 900),
      child: _buildCard(
        'Parents Information',
        FontAwesomeIcons.peopleGroup,
        Colors.purple,
        [
          _buildParentInfo(
            'Father',
            _fatherNameController,
            _fatherPhoneController,
            _fatherEmailController,
          ),
          const SizedBox(height: 20),
          _buildParentInfo(
            'Mother',
            _motherNameController,
            _motherPhoneController,
            _motherEmailController,
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryContactCard() {
    return SlideInDown(
      duration: const Duration(milliseconds: 1000),
      child:
          _buildCard('Primary Contact', FontAwesomeIcons.star, Colors.orange, [
            _buildEditableField(
              'Primary Contact Person',
              _primaryContactController,
              FontAwesomeIcons.userTag,
            ),
            const SizedBox(height: 16),
            _buildEditableField(
              'Primary Contact Number',
              _primaryPhoneController,
              FontAwesomeIcons.phone,
              inputType: TextInputType.phone,
            ),
          ]),
    );
  }

  Widget _buildCard(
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

  Widget _buildParentInfo(
    String relation,
    TextEditingController nameController,
    TextEditingController phoneController,
    TextEditingController emailController,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          relation,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.purple,
          ),
        ),
        const SizedBox(height: 12),
        _buildEditableField(
          '$relation Name',
          nameController,
          FontAwesomeIcons.user,
        ),
        const SizedBox(height: 12),
        _buildEditableField(
          '$relation Phone',
          phoneController,
          FontAwesomeIcons.phone,
          inputType: TextInputType.phone,
        ),
        const SizedBox(height: 12),
        _buildEditableField(
          '$relation Email',
          emailController,
          FontAwesomeIcons.envelope,
          inputType: TextInputType.emailAddress,
        ),
      ],
    );
  }

  Widget _buildEditableField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          enabled: _isEditing,
          keyboardType: inputType,
          maxLines: maxLines,
          style: TextStyle(
            fontSize: 16,
            color: _isEditing ? Colors.black : Colors.grey[700],
          ),
          decoration: InputDecoration(
            prefixIcon: FaIcon(icon, size: 16, color: Colors.grey[600]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.teal, width: 2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            filled: true,
            fillColor: _isEditing ? WHITE_COLOR : Colors.grey[50],
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoDisplay(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: FaIcon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () {
        setState(() {
          _isEditing = !_isEditing;
        });
        if (!_isEditing) {
          _saveProfile();
        }
      },
      backgroundColor: _isEditing ? Colors.green : Colors.teal,
      icon: FaIcon(
        _isEditing ? FontAwesomeIcons.floppyDisk : FontAwesomeIcons.penToSquare,
        color: WHITE_COLOR,
      ),
      label: Text(
        _isEditing ? 'Save Changes' : 'Edit Profile',
        style: const TextStyle(color: WHITE_COLOR, fontWeight: FontWeight.bold),
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          _profileImagePath = image.path;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile picture updated successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _saveProfile() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}
