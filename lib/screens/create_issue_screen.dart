import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../widgets/custom_button.dart';
import '../widgets/custom_input.dart';
import '../widgets/department_badge.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';

class CreateIssueScreen extends StatefulWidget {
  const CreateIssueScreen({super.key});

  @override
  State<CreateIssueScreen> createState() => _CreateIssueScreenState();
}

class _CreateIssueScreenState extends State<CreateIssueScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _customDepartmentController = TextEditingController();
  
  String? _selectedDepartment;
  bool _isOtherDepartment = false;
  List<File> _selectedImages = [];
  bool _isLoading = false;
  bool _isListening = false;
  bool _locationDetected = false;

  // Enhanced department list with "Other" option
  List<String> get _departmentOptions => [
    ...AppConstants.departments,
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _locationController.dispose();
    _customDepartmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.lightBlue, AppColors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: _buildForm(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.report_problem,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Report Issue',
            style: AppTextStyles.heading2,
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 40),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Description Field with Speech-to-Text
            _buildDescriptionField(),
            const SizedBox(height: 20),
            
            // Department Selection
            _buildDepartmentSection(),
            const SizedBox(height: 20),
            
            // Location Field
            _buildLocationField(),
            const SizedBox(height: 20),
            
            // Media Selection (Changed from Image)
            _buildMediaSection(),
            const SizedBox(height: 30),
            
            // Submit Button
            CustomButton(
              text: 'Submit Report',
              onPressed: _submitReport,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomInput(
          label: 'Describe the Issue',
          hint: 'Tell us what\'s wrong and how it affects the community...',
          controller: _descriptionController,
          maxLines: 5,
          isRequired: true,
          suffixIcon: IconButton(
            onPressed: _toggleSpeechToText,
            icon: Icon(
              _isListening ? Icons.mic : Icons.mic_none,
              color: _isListening ? AppColors.errorRed : AppColors.textSecondary,
            ),
            tooltip: 'Voice input',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please describe the issue';
            }
            if (value.length < 20) {
              return 'Please provide more details (at least 20 characters)';
            }
            return null;
          },
        ),
        
        // AI Refine Button
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              Icon(
                Icons.auto_awesome,
                size: 16,
                color: AppColors.primaryBlue,
              ),
              const SizedBox(width: 4),
              TextButton(
                onPressed: _refineWithAI,
                child: Text(
                  'Refine with AI',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
              const Spacer(),
              if (_isListening)
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.errorRed,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Listening...',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.errorRed,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDepartmentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Department *',
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        
        // Department Options
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _departmentOptions.map((department) {
            final isSelected = _selectedDepartment == department;
            final isOther = department == 'Other';
            
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedDepartment = isSelected ? null : department;
                  _isOtherDepartment = department == 'Other';
                  
                  // Clear custom department text if switching away from "Other"
                  if (!_isOtherDepartment) {
                    _customDepartmentController.clear();
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryBlue : AppColors.lightGray,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected ? AppColors.primaryBlue : AppColors.mediumGray,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isOther ? Icons.more_horiz : _getDepartmentIcon(department),
                      size: 16,
                      color: isSelected ? AppColors.white : AppColors.textPrimary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      department,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isSelected ? AppColors.white : AppColors.textPrimary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        
        // Custom Department Input (shown when "Other" is selected)
        if (_isOtherDepartment && _selectedDepartment == 'Other') ...[
          const SizedBox(height: 16),
          CustomInput(
            label: 'Specify Department/Category',
            hint: 'Please specify the relevant department or category...',
            controller: _customDepartmentController,
            maxLines: 3,
            isRequired: true,
            validator: (value) {
              if (_isOtherDepartment && (value == null || value.isEmpty)) {
                return 'Please specify the department/category';
              }
              if (_isOtherDepartment && value != null && value.split(' ').length > 200) {
                return 'Please limit to 200 words maximum';
              }
              return null;
            },
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              '${_customDepartmentController.text.split(' ').where((word) => word.isNotEmpty).length}/200 words',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLocationField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomInput(
          label: 'Location',
          controller: _locationController,
          hint: 'Enter location or detect automatically',
          prefixIcon: const Icon(Icons.location_on),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_locationDetected)
                Icon(
                  Icons.check_circle,
                  color: AppColors.successGreen,
                  size: 20,
                ),
              IconButton(
                onPressed: _getCurrentLocation,
                icon: const Icon(Icons.my_location),
                tooltip: 'Detect current location',
              ),
            ],
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter or detect location';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Add Media',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              '(Optional)',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        // Add Media Button
        GestureDetector(
          onTap: _showMediaSourceBottomSheet,
          child: Container(
            width: double.infinity,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.lightGray,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.mediumGray,
                style: BorderStyle.solid,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.photo_library,
                      size: 24,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.videocam,
                      size: 24,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.audio_file,
                      size: 24,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap to Add Media',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Photos, Videos, or Audio',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 8),
        Text(
          'Media files help authorities understand the issue better',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  void _toggleSpeechToText() {
    setState(() {
      _isListening = !_isListening;
    });
    
    if (_isListening) {
      // Simulate speech-to-text
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted && _isListening) {
          setState(() {
            _isListening = false;
            _descriptionController.text = 'Large pothole on Main Street causing traffic issues and vehicle damage. This needs immediate attention.';
          });
        }
      });
    }
  }

  void _refineWithAI() {
    final currentText = _descriptionController.text;
    if (currentText.isNotEmpty) {
      // Simulate AI enhancement
      _descriptionController.text = 
          '$currentText This issue poses a significant safety hazard and requires immediate attention from the concerned authorities for public safety.';
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ Text enhanced with AI!'),
          backgroundColor: AppColors.successGreen,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter some description first'),
          backgroundColor: AppColors.warningOrange,
        ),
      );
    }
  }

  void _getCurrentLocation() {
    setState(() {
      _locationDetected = false;
    });
    
    // Simulate location detection
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _locationController.text = 'Adyar, Chennai, Tamil Nadu - 600020';
          _locationDetected = true;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('📍 Location detected successfully!'),
            backgroundColor: AppColors.successGreen,
          ),
        );
      }
    });
  }

  void _showMediaSourceBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Add Media',
                style: AppTextStyles.heading3,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildMediaSourceOption(
                    icon: Icons.camera_alt,
                    label: 'Camera',
                    subtitle: 'Photo/Video',
                    onTap: () {
                      Navigator.pop(context);
                      _simulateMediaPick('Camera');
                    },
                  ),
                  _buildMediaSourceOption(
                    icon: Icons.photo_library,
                    label: 'Gallery',
                    subtitle: 'Photos/Videos',
                    onTap: () {
                      Navigator.pop(context);
                      _simulateMediaPick('Gallery');
                    },
                  ),
                  _buildMediaSourceOption(
                    icon: Icons.mic,
                    label: 'Audio',
                    subtitle: 'Voice Note',
                    onTap: () {
                      Navigator.pop(context);
                      _simulateMediaPick('Audio Recorder');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMediaSourceOption({
    required IconData icon,
    required String label,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: AppColors.primaryBlue,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  void _simulateMediaPick(String source) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('📱 Media selected from $source!'),
        backgroundColor: AppColors.successGreen,
      ),
    );
  }

  void _submitReport() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    if (_selectedDepartment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a department'),
          backgroundColor: AppColors.errorRed,
        ),
      );
      return;
    }
    
    setState(() {
      _isLoading = true;
    });
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 3));
    
    setState(() {
      _isLoading = false;
    });
    
    if (mounted) {
      final departmentName = _isOtherDepartment 
          ? _customDepartmentController.text 
          : _selectedDepartment!;
      
      // Show success message
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle,
                  color: AppColors.successGreen,
                  size: 64,
                ),
                const SizedBox(height: 16),
                Text(
                  'Issue Reported Successfully!',
                  style: AppTextStyles.heading3.copyWith(
                    color: AppColors.successGreen,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your report has been submitted to $departmentName. You\'ll receive updates on its progress.',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Done',
                  onPressed: () {
                    Navigator.pop(context); // Close dialog
                    // Reset form
                    _descriptionController.clear();
                    _locationController.clear();
                    _customDepartmentController.clear();
                    setState(() {
                      _selectedDepartment = null;
                      _isOtherDepartment = false;
                      _locationDetected = false;
                    });
                  },
                ),
              ],
            ),
          );
        },
      );
    }
  }

  IconData _getDepartmentIcon(String department) {
    switch (department.toLowerCase()) {
      case 'roads & transport':
        return Icons.construction;
      case 'electricity board':
        return Icons.electrical_services;
      case 'sanitation & waste':
        return Icons.delete_outline;
      case 'water supply':
        return Icons.water_drop;
      case 'public parks':
        return Icons.park;
      case 'law & order':
        return Icons.security;
      default:
        return Icons.category;
    }
  }
}
