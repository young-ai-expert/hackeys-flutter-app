import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/issue_model.dart';
import '../widgets/custom_bottom_navigation.dart';
import '../widgets/issue_card.dart';
import '../widgets/language_toggle.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import 'create_issue_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  
  // Sample data with REAL IMAGES
  List<IssueModel> _issues = [];
  String _selectedArea = 'All Areas';
  String _selectedDistrict = 'All Districts';
  
  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }
  
  void _loadSampleData() {
    _issues = [
      IssueModel(
        id: '1',
        userId: 'user1',
        userName: 'Priya S.',
        userAvatar: '',
        description: 'Large pothole on Main Street near the bus stop. It\'s a major hazard for two-wheelers and causes traffic jams during peak hours.',
        imageUrls: [
          'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&h=300&fit=crop',
          'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?w=400&h=300&fit=crop',
        ],
        department: 'Roads & Transport',
        location: 'Adyar, Chennai',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        upvotes: 210,
        downvotes: 5,
        status: 'Pending',
      ),
      IssueModel(
        id: '2',
        userId: 'user2',
        userName: 'Rajesh K.',
        userAvatar: '',
        description: 'Street light has been non-functional for over a week. Very unsafe during night hours, especially for women and elderly.',
        imageUrls: [
          'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=400&h=300&fit=crop',
        ],
        department: 'Electricity Board',
        location: 'T. Nagar, Chennai',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        upvotes: 89,
        downvotes: 2,
        status: 'In Progress',
      ),
      IssueModel(
        id: '3',
        userId: 'user3',
        userName: 'Meera A.',
        userAvatar: '',
        description: 'Garbage collection has been irregular for the past month. Waste is piling up causing bad smell and attracting stray animals.',
        imageUrls: [
          'https://images.unsplash.com/photo-1532996122724-e3c354a0b15b?w=400&h=300&fit=crop',
          'https://images.unsplash.com/photo-1604187351574-c75ca79f5807?w=400&h=300&fit=crop',
          'https://images.unsplash.com/photo-1611273426858-450d8e3c9fce?w=400&h=300&fit=crop',
        ],
        department: 'Sanitation & Waste',
        location: 'Velachery, Chennai',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        upvotes: 156,
        downvotes: 8,
        status: 'Pending',
      ),
      IssueModel(
        id: '4',
        userId: 'user4',
        userName: 'Arjun P.',
        userAvatar: '',
        description: 'Water pipe burst near the main road causing flooding and traffic disruption. Urgent repair needed.',
        imageUrls: [
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=400&h=300&fit=crop',
        ],
        department: 'Water Supply',
        location: 'Anna Nagar, Chennai',
        timestamp: DateTime.now().subtract(const Duration(hours: 8)),
        upvotes: 324,
        downvotes: 12,
        status: 'In Progress',
      ),
      IssueModel(
        id: '5',
        userId: 'user5',
        userName: 'Lakshmi R.',
        userAvatar: '',
        description: 'Public park benches are broken and playground equipment needs maintenance. Children can\'t play safely.',
        imageUrls: [
          'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400&h=300&fit=crop',
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop',
        ],
        department: 'Public Parks',
        location: 'Besant Nagar, Chennai',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        upvotes: 78,
        downvotes: 3,
        status: 'Resolved',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getCurrentPage(),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        notificationCount: 3,
      ),
    );
  }

  Widget _getCurrentPage() {
    switch (_currentIndex) {
      case 0:
        return _buildIssueFeed(); // CHANGED: Show issue feed instead of notifications
      case 1:
        return const CreateIssueScreen();
      case 2:
        return const ProfileScreen();
      default:
        return _buildIssueFeed();
    }
  }

  Widget _buildIssueFeed() {
    return Container(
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
            _buildFeedHeader(),
            _buildLocationFilters(),
            Expanded(
              child: _buildIssuesList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Community Issues',
                style: AppTextStyles.heading1,
              ),
              Text(
                'Latest reports from your area',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const LanguageToggle(),
        ],
      ),
    );
  }

  Widget _buildLocationFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Expanded(
            child: _buildFilterDropdown(
              'Area',
              _selectedArea,
              ['All Areas', 'Adyar', 'T. Nagar', 'Velachery', 'Anna Nagar', 'Besant Nagar'],
              (value) => setState(() => _selectedArea = value!),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildFilterDropdown(
              'District',
              _selectedDistrict,
              ['All Districts', 'Chennai', 'Bangalore', 'Hyderabad'],
              (value) => setState(() => _selectedDistrict = value!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.mediumGray),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(label),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: AppTextStyles.bodySmall,
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildIssuesList() {
    final filteredIssues = _getFilteredIssues();
    
    if (filteredIssues.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.report_problem_outlined,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              'No issues found',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your filters',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshFeed,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(0, 16, 0, 100),
        itemCount: filteredIssues.length,
        itemBuilder: (context, index) {
          return IssueCard(
            issue: filteredIssues[index],
            onTap: () {
              _showIssueDetails(filteredIssues[index]);
            },
            onVote: (voteType) {
              _handleVote(filteredIssues[index].id, voteType);
            },
          );
        },
      ),
    );
  }

  List<IssueModel> _getFilteredIssues() {
    return _issues.where((issue) {
      bool matchesArea = _selectedArea == 'All Areas' || 
                        issue.location.toLowerCase().contains(_selectedArea.toLowerCase());
      return matchesArea;
    }).toList();
  }

  Future<void> _refreshFeed() async {
    // Simulate refresh
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      // Add a new issue at the top
      _issues.insert(0, IssueModel(
        id: 'new_${DateTime.now().millisecondsSinceEpoch}',
        userId: 'user_new',
        userName: 'New User',
        userAvatar: '',
        description: 'New issue reported! This is a fresh update from the community.',
        imageUrls: ['https://images.unsplash.com/photo-1562813733-b31f71025d54?w=400&h=300&fit=crop'],
        department: 'Roads & Transport',
        location: 'Chennai',
        timestamp: DateTime.now(),
        upvotes: 0,
        downvotes: 0,
        status: 'Pending',
      ));
    });
  }

  void _showIssueDetails(IssueModel issue) {
    // Show issue details in a modal
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.mediumGray,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(
                'Issue Details',
                style: AppTextStyles.heading2,
              ),
              const SizedBox(height: 16),
              
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        issue.description,
                        style: AppTextStyles.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Location: ${issue.location}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Department: ${issue.department}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Show images if available
                      if (issue.imageUrls.isNotEmpty) ...[
                        Text(
                          'Attached Images:',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...issue.imageUrls.map((url) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              url,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )).toList(),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleVote(String issueId, String voteType) {
    setState(() {
      final issueIndex = _issues.indexWhere((issue) => issue.id == issueId);
      if (issueIndex != -1) {
        final issue = _issues[issueIndex];
        
        // Handle vote logic
        if (voteType == 'up') {
          if (issue.userVote == 'up') {
            // Remove upvote
            _issues[issueIndex] = issue.copyWith(
              upvotes: issue.upvotes - 1,
              userVote: null,
            );
          } else {
            // Add upvote, remove downvote if exists
            int newUpvotes = issue.upvotes + 1;
            int newDownvotes = issue.downvotes;
            if (issue.userVote == 'down') {
              newDownvotes = issue.downvotes - 1;
            }
            _issues[issueIndex] = issue.copyWith(
              upvotes: newUpvotes,
              downvotes: newDownvotes,
              userVote: 'up',
            );
          }
        } else if (voteType == 'down') {
          if (issue.userVote == 'down') {
            // Remove downvote
            _issues[issueIndex] = issue.copyWith(
              downvotes: issue.downvotes - 1,
              userVote: null,
            );
          } else {
            // Add downvote, remove upvote if exists
            int newDownvotes = issue.downvotes + 1;
            int newUpvotes = issue.upvotes;
            if (issue.userVote == 'up') {
              newUpvotes = issue.upvotes - 1;
            }
            _issues[issueIndex] = issue.copyWith(
              upvotes: newUpvotes,
              downvotes: newDownvotes,
              userVote: 'down',
            );
          }
        }
      }
    });
    
    // Show feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${voteType == 'up' ? '👍' : '👎'} Vote registered!'),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}
