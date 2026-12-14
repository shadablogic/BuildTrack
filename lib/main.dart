import 'package:material_ui/material_ui.dart';

import 'dart:convert';


import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const BuildTrackApp());
}

const Color primaryColor = Color(0xFF2457C5);
const Color backgroundColor = Color(0xFFF5F7FB);

class BuildTrackApp extends StatelessWidget {
  const BuildTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BuildTrack',
      debugShowCheckedModeBanner: false,
      
theme: ThemeData(
  useMaterial3: true,

  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF2563EB),
    brightness: Brightness.light,
  ).copyWith(
    primary: const Color(0xFF2563EB),
    secondary: const Color(0xFF0D9488),
    surface: const Color(0xFFFFFFFF),
  ),

  scaffoldBackgroundColor: const Color(0xFFF4F7FB),

  fontFamily: 'Roboto',

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFF4F7FB),
    foregroundColor: Color(0xFF14243A),
    elevation: 0,
    centerTitle: false,
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFFFFFFF),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 16,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Color(0xFFE2E8F0),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Color(0xFFE2E8F0),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Color(0xFF2563EB),
        width: 1.5,
      ),
    ),
  ),
),

      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();

String selectedRole = 'Owner';
bool isLoading = false;

  final List<String> roles = ['Owner', 'Admin', 'Supervisor', 'Employee'];

  @override
  void dispose() {
    emailController.dispose();
    
    super.dispose();
  }

  Future<void> login() async {
    if (emailController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Please enter your Email or Employee ID')),
  );
  return;
}

    setState(() {
      isLoading = true;
    });

    try {
      if (!mounted) return;

Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const MainScreen()),
);
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  
  
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFF3F6FC),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Card(
            elevation: 18,
            shadowColor: const Color(0xFF14243A).withOpacity(0.12),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(26),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 680;

                final brandingPanel = Container(
                  padding: const EdgeInsets.all(35),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF101E35),
                        Color(0xFF174B79),
                        Color(0xFF176B83),
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -65,
                        top: -65,
                        child: Container(
                          width: 210,
                          height: 210,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.06),
                          ),
                        ),
                      ),
                      Positioned(
                        left: -55,
                        bottom: -75,
                        child: Container(
                          width: 190,
                          height: 190,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.15),
                              ),
                            ),
                            child: const Icon(
                              Icons.apartment_rounded,
                              size: 42,
                              color: Color(0xFF5EEAD4),
                            ),
                          ),
                          const SizedBox(height: 25),
                          const Text(
                            'BUILDTRACK',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Every site.\nUnder control.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 31,
                              height: 1.2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'One smart platform to manage your construction workforce, materials and site operations.',
                            style: TextStyle(
                              color: Color(0xFFD5E5F5),
                              fontSize: 14,
                              height: 1.7,
                            ),
                          ),
                          if (isWide) ...[
                            const SizedBox(height: 35),
                            _brandingFeature(
                              Icons.groups_rounded,
                              'Workforce management',
                            ),
                            const SizedBox(height: 15),
                            _brandingFeature(
                              Icons.inventory_2_rounded,
                              'Smart material tracking',
                            ),
                            const SizedBox(height: 15),
                            _brandingFeature(
                              Icons.analytics_rounded,
                              'Real-time site insights',
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                );

                final loginPanel = Padding(
                  padding: EdgeInsets.all(isWide ? 42 : 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.verified_user_rounded,
                                color: Color(0xFF2563EB),
                                size: 16,
                              ),
                              SizedBox(width: 7),
                              Text(
                                'SECURE ACCESS',
                                style: TextStyle(
                                  color: Color(0xFF2563EB),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Welcome back!',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF14243A),
                        ),
                      ),
                      const SizedBox(height: 9),
                      const Text(
                        'Sign in to manage your construction operations.',
                        style: TextStyle(
                          color: Color(0xFF718096),
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 30),

                      const Text(
                        'LOGIN AS',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF34445B),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 10),

                      DropdownButtonFormField<String>(
                        initialValue: selectedRole,
                        isExpanded: true,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.manage_accounts_rounded,
                            color: Color(0xFF2563EB),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF7F9FC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                        items: roles.map((role) {
                          return DropdownMenuItem(
                            value: role,
                            child: Text(role),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedRole = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 23),

                      const Text(
                        'EMAIL OR EMPLOYEE ID',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF34445B),
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 10),

                      TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: 'Enter your email or employee ID',
                          prefixIcon: const Icon(
                            Icons.badge_outlined,
                            color: Color(0xFF2563EB),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF7F9FC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        height: 55,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            foregroundColor: Colors.white,
                            elevation: 4,
                            shadowColor: const Color(0xFF2563EB)
                                .withOpacity(0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Sign In to BuildTrack',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Icon(Icons.arrow_forward_rounded),
                                  ],
                                ),
                        ),
                      ),

                      const SizedBox(height: 24),
                      const Text(
                        'Need an account? Contact your administrator.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF8491A3),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );

                if (isWide) {
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: brandingPanel,
                        ),
                        Expanded(
                          child: loginPanel,
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  children: [
                    SizedBox(
                      height: 270,
                      width: double.infinity,
                      child: brandingPanel,
                    ),
                    loginPanel,
                  ],
                );
              },
            ),
          ),
        ),
      
      ),
    ),
  );
}

Widget _brandingFeature(IconData icon, String label) {
  return Row(
    children: [
      Icon(
        icon,
        color: const Color(0xFF5EEAD4),
        size: 21,
      ),
      const SizedBox(width: 12),
      Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
}



  
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<String> pageTitles = [
    'Dashboard',
    'Site Management',
    'Material Catalogue',
    'Workforce',
    'Attendance',
    'Reports',
    'Settings',
  ];

  Widget getCurrentPage() {
    switch (selectedIndex) {
      case 0:
        return const DashboardScreen();
      case 1:
        return const PlaceholderScreen(
          title: 'Site Management',
          description: 'Manage construction sites and project progress.',
          icon: Icons.apartment,
        );
      case 2:
        return const MaterialCatalogueScreen();
      case 3:
        return const WorkforceScreen();
      case 4:
        return const PlaceholderScreen(
          title: 'Attendance',
          description: 'Track daily workforce attendance.',
          icon: Icons.fact_check,
        );
      case 5:
        return const PlaceholderScreen(
          title: 'Reports',
          description: 'View project, material and workforce reports.',
          icon: Icons.bar_chart,
        );
      default:
        return const PlaceholderScreen(
          title: 'Settings',
          description: 'Manage your BuildTrack application settings.',
          icon: Icons.settings,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 750;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7FB),
          appBar: AppBar(
            backgroundColor: const Color(0xFFF4F7FB),
            title: Row(
              children: [
                const Icon(
                  Icons.apartment_rounded,
                  color: Color(0xFF2563EB),
                ),
                const SizedBox(width: 10),
                const Text(
                  'BuildTrack',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF14243A),
                  ),
                ),
                if (!isMobile) ...[
                  const SizedBox(width: 18),
                  Text(
                    '/ ${pageTitles[selectedIndex]}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF8491A3),
                    ),
                  ),
                ],
              ],
            ),
            actions: const [
              Icon(
                Icons.notifications_none_rounded,
                color: Color(0xFF52647A),
              ),
              SizedBox(width: 18),
              CircleAvatar(
                radius: 17,
                backgroundColor: Color(0xFFE4EBFA),
                child: Text(
                  'SK',
                  style: TextStyle(
                    color: Color(0xFF2563EB),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 18),
            ],
          ),
          drawer: isMobile
              ? Drawer(
                  child: SafeArea(child: buildSidebar()),
                )
              : null,
          body: Row(
            children: [
              if (!isMobile)
                SizedBox(
                  width: 245,
                  child: buildSidebar(),
                ),
              Expanded(child: getCurrentPage()),
            ],
          ),
        );
      },
    );
  }

  Widget buildSidebar() {
    final List<IconData> icons = [
      Icons.dashboard_rounded,
      Icons.apartment_rounded,
      Icons.inventory_2_rounded,
      Icons.groups_rounded,
      Icons.fact_check_rounded,
      Icons.bar_chart_rounded,
      Icons.settings_rounded,
    ];

    return Container(
      color: const Color(0xFF14243A),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 28, 15, 28),
            child: Row(
              children: [
                Icon(
                  Icons.apartment_rounded,
                  color: Color(0xFF5EEAD4),
                  size: 30,
                ),
                SizedBox(width: 12),
                Text(
                  'BUILDTRACK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 8, 15, 12),
            child: Text(
              'WORKSPACE',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF91A4BD),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.8,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: pageTitles.length,
              itemBuilder: (context, index) {
                final bool isSelected = selectedIndex == index;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Material(
                    color: isSelected
                        ? const Color(0xFF2563EB)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 2,
                      ),
                      leading: Icon(
                        icons[index],
                        size: 21,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFFB0BED0),
                      ),
                      title: Text(
                        pageTitles[index],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFFD5DFEC),
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.chevron_right_rounded,
                              color: Colors.white,
                              size: 20,
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });

                        if (Scaffold.of(context).isDrawerOpen) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(
            color: Color(0xFF34445B),
            indent: 18,
            endIndent: 18,
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.verified_rounded,
                  color: Color(0xFF5EEAD4),
                  size: 17,
                ),
                SizedBox(width: 9),
                Text(
                  'BuildTrack v1.0',
                  style: TextStyle(
                    color: Color(0xFFB0BED0),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF142B4A),
                  Color(0xFF2563EB),
                  Color(0xFF0D9488),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2563EB).withOpacity(0.16),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'BUILDTRACK OVERVIEW',
                        style: TextStyle(
                          color: Color(0xFFBFDBFE),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Welcome to BuildTrack',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Manage your workforce, materials and construction sites from one place.',
                        style: TextStyle(
                          color: Color(0xFFE0ECFF),
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'Your project command centre',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                if (MediaQuery.of(context).size.width > 650)
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(
                      Icons.apartment_rounded,
                      size: 65,
                      color: Colors.white,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Section heading
          const Text(
            'Business Overview',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: Color(0xFF14243A),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'A quick look at your construction operations.',
            style: TextStyle(
              color: Color(0xFF8491A3),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 20),

          // Statistics cards
          LayoutBuilder(
            builder: (context, constraints) {
              final int columns = constraints.maxWidth > 1000
                  ? 4
                  : constraints.maxWidth > 550
                      ? 2
                      : 1;

              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: constraints.maxWidth > 550 ? 1.8 : 2.5,
                children: const [
                  SummaryCard(
                    title: 'Total Projects',
                    value: '12',
                    icon: Icons.apartment_rounded,
                    color: Color(0xFF2563EB),
                  ),
                  SummaryCard(
                    title: 'Active Sites',
                    value: '08',
                    icon: Icons.location_city_rounded,
                    color: Color(0xFF0D9488),
                  ),
                  SummaryCard(
                    title: 'Total Workers',
                    value: '145',
                    icon: Icons.groups_rounded,
                    color: Color(0xFFF59E0B),
                  ),
                  SummaryCard(
                    title: 'Pending Tasks',
                    value: '06',
                    icon: Icons.pending_actions_rounded,
                    color: Color(0xFF8B5CF6),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 35),

          // Project heading
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Project Overview',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14243A),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Monitor the progress of your projects.',
                      style: TextStyle(
                        color: Color(0xFF8491A3),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  '3 Projects',
                  style: TextStyle(
                    color: Color(0xFF2563EB),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(
                color: Color(0xFFE8EDF5),
              ),
            ),
            child: const Column(
              children: [
                ProjectRow(
                  name: 'Residential Building',
                  location: 'Greater Noida',
                  progress: 0.75,
                  status: 'In Progress',
                ),
                Divider(height: 1, indent: 20, endIndent: 20),
                ProjectRow(
                  name: 'Commercial Complex',
                  location: 'Noida Sector 62',
                  progress: 0.45,
                  status: 'In Progress',
                ),
                Divider(height: 1, indent: 20, endIndent: 20),
                ProjectRow(
                  name: 'Office Renovation',
                  location: 'Delhi NCR',
                  progress: 1,
                  status: 'Completed',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectRow extends StatelessWidget {
  final String name;
  final String location;
  final double progress;
  final String status;

  const ProjectRow({
    super.key,
    required this.name,
    required this.location,
    required this.progress,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  color: status == 'Completed' ? Colors.green : primaryColor,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            location,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.grey[200],
          ),
          const SizedBox(height: 5),
          Text(
            '${(progress * 100).round()}% completed',
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// MATERIAL MODEL

class MaterialItem {
  final String id;
  String name;
  String category;
  double quantity;
  double minimumStock;
  String unit;

  MaterialItem({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.minimumStock,
    required this.unit,
  });

  bool get isLowStock => quantity <= minimumStock;
}

// MATERIAL CATALOGUE

class MaterialCatalogueScreen extends StatefulWidget {
  const MaterialCatalogueScreen({super.key});

  @override
  State<MaterialCatalogueScreen> createState() =>
      _MaterialCatalogueScreenState();
}

class _MaterialCatalogueScreenState extends State<MaterialCatalogueScreen> {
  static const String storageKey = 'buildtrack_materials';

  @override
  void initState() {
    super.initState();
    loadMaterials();
  }

  Future<void> loadMaterials() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString(storageKey);

    if (savedData != null) {
      final List<dynamic> decoded = jsonDecode(savedData);

      if (!mounted) return;

      setState(() {
        materials
          ..clear()
          ..addAll(
            decoded.map((item) {
              return MaterialItem(
                id: item['id'],
                name: item['name'],
                category: item['category'],
                quantity: (item['quantity'] as num).toDouble(),
                minimumStock: (item['minimumStock'] as num).toDouble(),
                unit: item['unit'],
              );
            }),
          );
      });
    } else {
      await saveMaterials();
    }
  }

  Future<void> saveMaterials() async {
    final prefs = await SharedPreferences.getInstance();

    final encodedData = jsonEncode(
      materials
          .map(
            (item) => {
              'id': item.id,
              'name': item.name,
              'category': item.category,
              'quantity': item.quantity,
              'minimumStock': item.minimumStock,
              'unit': item.unit,
            },
          )
          .toList(),
    );

    await prefs.setString(storageKey, encodedData);
  }

  final TextEditingController searchController = TextEditingController();

  final List<MaterialItem> materials = [
    MaterialItem(
      id: 'MAT-001',
      name: 'Cement',
      category: 'Building Material',
      quantity: 250,
      minimumStock: 50,
      unit: 'Bags',
    ),
    MaterialItem(
      id: 'MAT-002',
      name: 'Steel Rods',
      category: 'Metal',
      quantity: 25,
      minimumStock: 100,
      unit: 'Pieces',
    ),
    MaterialItem(
      id: 'MAT-003',
      name: 'Bricks',
      category: 'Building Material',
      quantity: 5000,
      minimumStock: 1000,
      unit: 'Pieces',
    ),
  ];

  String searchQuery = '';
  String selectedRoleFilter = 'All';
String selectedEmploymentFilter = 'All';
String selectedAttendanceFilter = 'All';

  List<MaterialItem> get filteredMaterials {
    return materials.where((item) {
      final query = searchQuery.toLowerCase();

      return item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          item.id.toLowerCase().contains(query);
    }).toList();
  }

  int get lowStockCount => materials.where((item) => item.isLowStock).length;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> openMaterialDialog({MaterialItem? item}) async {
    final nameController = TextEditingController(text: item?.name ?? '');
    final categoryController = TextEditingController(
      text: item?.category ?? '',
    );
    final quantityController = TextEditingController(
      text: item == null ? '' : item.quantity.toString(),
    );
    final minimumController = TextEditingController(
      text: item == null ? '' : item.minimumStock.toString(),
    );
    final unitController = TextEditingController(text: item?.unit ?? 'Bags');

    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(item == null ? 'Add New Material' : 'Edit Material'),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    buildInput(nameController, 'Material Name'),
                    buildInput(categoryController, 'Category'),
                    buildInput(
                      quantityController,
                      'Available Quantity',
                      number: true,
                    ),
                    buildInput(
                      minimumController,
                      'Minimum Stock Level',
                      number: true,
                    ),
                    buildInput(unitController, 'Unit (Bags, Pieces, etc.)'),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
           FilledButton(
  onPressed: () {
    if (formKey.currentState!.validate()) {
      Navigator.pop(dialogContext, true);
    }
  },
  child: Text(item == null ? 'Add Material' : 'Save Changes'),
),
          ],
        );
      },
    );

    if (result == true && mounted) {
      final quantity = double.parse(quantityController.text.trim());
      final minimum = double.parse(minimumController.text.trim());

      setState(() {
        if (item == null) {
          materials.add(
            MaterialItem(
              id: 'MAT-${DateTime.now().millisecondsSinceEpoch}',
              name: nameController.text.trim(),
              category: categoryController.text.trim(),
              quantity: quantity,
              minimumStock: minimum,
              unit: unitController.text.trim(),
            ),
          );
        } else {
          item.name = nameController.text.trim();
          item.category = categoryController.text.trim();
          item.quantity = quantity;
          item.minimumStock = minimum;
          item.unit = unitController.text.trim();
        }
      });
      await saveMaterials();
    }
    await Future.delayed(const Duration(milliseconds: 300));
    nameController.dispose();
    categoryController.dispose();
    quantityController.dispose();
    minimumController.dispose();
    unitController.dispose();
  }

  Widget buildInput(
    TextEditingController controller,
    String label, {
    bool number = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: TextFormField(
        controller: controller,
        keyboardType: number
            ? const TextInputType.numberWithOptions(decimal: true)
            : null,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }

          if (number && double.tryParse(value.trim()) == null) {
            return 'Enter a valid number';
          }

          if (number && double.parse(value.trim()) < 0) {
            return 'Value cannot be negative';
          }

          return null;
        },
      ),
    );
  }

  void deleteMaterial(MaterialItem item) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Material?'),
          content: Text('Do you want to delete ${item.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                setState(() {
                  materials.remove(item);
                });
                await saveMaterials();
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredMaterials;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Material Catalogue',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Manage and monitor construction materials.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => openMaterialDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Add Material'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 700 ? 3 : 1;

              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: columns == 3 ? 2.4 : 3.2,
                children: [
                  stockCard(
                    'Total Materials',
                    materials.length.toString(),
                    Icons.inventory_2,
                    Colors.blue,
                  ),
                  stockCard(
                    'Low Stock Items',
                    lowStockCount.toString(),
                    Icons.warning_amber,
                    Colors.orange,
                  ),
                  stockCard(
                    'Available Items',
                    (materials.length - lowStockCount).toString(),
                    Icons.check_circle_outline,
                    Colors.green,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 25),
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Search by material name, category or ID...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Material Inventory',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                if (items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(35),
                    child: Column(
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 40,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text('No materials found.'),
                      ],
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = items[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0xFFEAF0FF),
                              child: Icon(
                                Icons.inventory_2_outlined,
                                color: primaryColor,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.id} • ${item.category}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    'Quantity: ${item.quantity} ${item.unit}  |  Minimum: ${item.minimumStock}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    item.isLowStock ? 'Low Stock' : 'In Stock',
                                    style: TextStyle(
                                      color: item.isLowStock
                                          ? Colors.deepOrange
                                          : Colors.green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Edit material',
                              onPressed: () => openMaterialDialog(item: item),
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: primaryColor,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Delete material',
                              onPressed: () => deleteMaterial(item),
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget stockCard(String title, String value, IconData icon, Color color) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PLACEHOLDER SCREENS FOR THE NEXT DEVELOPMENT PHASE

class WorkforceScreen extends StatefulWidget {
  const WorkforceScreen({super.key});

  @override
  State<WorkforceScreen> createState() => _WorkforceScreenState();
}

class _WorkforceScreenState extends State<WorkforceScreen> {
  final List<Map<String, String>> employees = [];
  final TextEditingController searchController = TextEditingController();

String searchQuery = '';
String selectedRoleFilter = 'All';
String selectedEmploymentFilter = 'All';
String selectedAttendanceFilter = 'All';
    static const String workforceStorageKey = 'buildtrack_workforce';

  @override
  void initState() {
    super.initState();

    debugPrint('WORKFORCE SCREEN INITIALIZED');
    loadEmployees();
  }

  
Future<void> loadEmployees() async {
  final prefs = await SharedPreferences.getInstance();
  final savedData = prefs.getString(workforceStorageKey);

  debugPrint('WORKFORCE LOADED DATA: $savedData');

  if (savedData != null) {
    debugPrint('WORKFORCE DATA FOUND');

    final List<dynamic> decoded = jsonDecode(savedData);

    if (!mounted) return;

    setState(() {
      employees
        ..clear()
        ..addAll(
          decoded.map(
            (item) => Map<String, String>.from(item),
          ),
        );
    });
  }
}

  Future<void> saveEmployees() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      workforceStorageKey,
      jsonEncode(employees),
    );
    debugPrint('WORKFORCE SAVED: ${employees.length} employees');
  }

  void addEmployee() {
    final nameController = TextEditingController();
    final idController = TextEditingController();
    final phoneController = TextEditingController();
    String role = 'Employee';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add New Employee'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: idController,
                      decoration: const InputDecoration(
                        labelText: 'Employee ID',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: role,
                      decoration: const InputDecoration(
                        labelText: 'Designation',
                        border: OutlineInputBorder(),
                      ),
                      items: ['Employee', 'Supervisor'].map((item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            role = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (nameController.text.trim().isEmpty ||
                        idController.text.trim().isEmpty ||
                        phoneController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      employees.add({
                        'name': nameController.text.trim(),
                        'id': idController.text.trim(),
                        'phone': phoneController.text.trim(),
                        'role': role,
                        'status': 'Active',
                        'attendance': 'Absent',
                      });
                    });

                    await saveEmployees();

                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext);
                    }
                  },
                  child: const Text('Save Employee'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      nameController.dispose();
      idController.dispose();
      phoneController.dispose();
    });
  }

void editEmployee(int index) {
  final employee = employees[index];

  final nameController =
      TextEditingController(text: employee['name']);
  final idController =
      TextEditingController(text: employee['id']);
  final phoneController =
      TextEditingController(text: employee['phone']);

  String role = employee['role']!;

  showDialog(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Edit Employee'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: idController,
                    decoration: const InputDecoration(
                      labelText: 'Employee ID',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: role,
                    decoration: const InputDecoration(
                      labelText: 'Designation',
                      border: OutlineInputBorder(),
                    ),
                    items: ['Employee', 'Supervisor'].map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() {
                          role = value;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (nameController.text.trim().isEmpty ||
                      idController.text.trim().isEmpty ||
                      phoneController.text.trim().isEmpty) {
                    return;
                  }

                  setState(() {
                    employees[index] = {
                      'name': nameController.text.trim(),
                      'id': idController.text.trim(),
                      'phone': phoneController.text.trim(),
                      'role': role,
                      'status': employee['status']!,
                      'attendance': employee['attendance']!,
                    };
                  });

                  await saveEmployees();

                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext);
                  }
                },
                child: const Text('Update Employee'),
              ),
            ],
          );
        },
      );
    },
  ).then((_) {
    nameController.dispose();
    idController.dispose();
    phoneController.dispose();
  });
}

Future<void> deleteEmployee(int index) async {
  final employee = employees[index];

  final confirm = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Delete Employee?'),
        content: Text(
          'Are you sure you want to delete ${employee['name']}?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Delete'),
          ),
        ],
      );
    },
  );

  if (confirm == true) {
    setState(() {
      employees.removeAt(index);
    });

    await saveEmployees();
  }
}

Future<void> updateEmploymentStatus(int index, String status) async {
  setState(() {
    employees[index]['status'] = status;
  });

  await saveEmployees();
}

Future<void> updateAttendance(int index, String attendance) async {
  setState(() {
    employees[index]['attendance'] = attendance;
  });

  await saveEmployees();
}

  @override
  Widget build(BuildContext context) {
    final filteredEmployeeIndices =
    List.generate(employees.length, (index) => index)
        .where((index) {
  final employee = employees[index];

  final name = employee['name']!.toLowerCase();
  final id = employee['id']!.toLowerCase();

  final matchesSearch =
    name.contains(searchQuery) || id.contains(searchQuery);

final matchesRole =
    selectedRoleFilter == 'All' ||
    employee['role'] == selectedRoleFilter;

final matchesEmployment =
    selectedEmploymentFilter == 'All' ||
    employee['status'] == selectedEmploymentFilter;

final matchesAttendance =
    selectedAttendanceFilter == 'All' ||
    employee['attendance'] == selectedAttendanceFilter;

return matchesSearch &&
    matchesRole &&
    matchesEmployment &&
    matchesAttendance;
}).toList();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Workforce Management',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Manage employees and supervisors.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'Total Members: ${employees.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: addEmployee,
                icon: const Icon(Icons.person_add),
                label: const Text('Add Employee'),
              ),
            ],
          ),
          const SizedBox(height: 20),

TextField(
  controller: searchController,
  decoration: const InputDecoration(
    hintText: 'Search by employee name or ID...',
    prefixIcon: Icon(Icons.search),
    border: OutlineInputBorder(),
  ),
  onChanged: (value) {
    setState(() {
      searchQuery = value.toLowerCase().trim();
    });
  },
),
const SizedBox(height: 12),

Row(
  children: [
    Expanded(
      child: DropdownButtonFormField<String>(
        initialValue: selectedRoleFilter,
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Designation',
          border: OutlineInputBorder(),
        ),
        items: ['All', 'Employee', 'Supervisor'].map((value) {
          return DropdownMenuItem(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            setState(() {
              selectedRoleFilter = value;
            });
          }
        },
      ),
    ),
    const SizedBox(width: 10),
    Expanded(
      child: DropdownButtonFormField<String>(
        initialValue: selectedEmploymentFilter,
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Employment',
          border: OutlineInputBorder(),
        ),
        items: ['All', 'Active', 'Inactive'].map((value) {
          return DropdownMenuItem(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            setState(() {
              selectedEmploymentFilter = value;
            });
          }
        },
      ),
    ),
    const SizedBox(width: 10),
    Expanded(
      child: DropdownButtonFormField<String>(
        initialValue: selectedAttendanceFilter,
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Attendance',
          border: OutlineInputBorder(),
        ),
        items: ['All', 'Present', 'Absent'].map((value) {
          return DropdownMenuItem(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            setState(() {
              selectedAttendanceFilter = value;
            });
          }
        },
      ),
    ),
  ],
),
const SizedBox(height: 16),
Align(
  alignment: Alignment.centerRight,
  child: TextButton.icon(
    onPressed: () {
      setState(() {
        searchController.clear();
        searchQuery = '';
        selectedRoleFilter = 'All';
        selectedEmploymentFilter = 'All';
        selectedAttendanceFilter = 'All';
      });
    },
    icon: const Icon(Icons.clear),
    label: const Text('Clear Filters'),
  ),
),
const SizedBox(height: 12),

          Expanded(
            child: employees.isEmpty
                ? const Center(
                    child: Text('No employees added yet.'),
                  )
                : ListView.builder(
                    itemCount: filteredEmployeeIndices.length,
                    itemBuilder: (context, index) {
                      final employeeIndex = filteredEmployeeIndices[index];
final employee = employees[employeeIndex];
                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.person),
                          ),
                          title: Text(employee['name']!),
                          
subtitle: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('ID: ${employee['id']!} | ${employee['role']!}'),
    Text('Phone: ${employee['phone']!}'),
    
Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    const Text('Employment: '),
    DropdownButton<String>(
  isDense: true,
  underline: Container(),
  icon: const Icon(Icons.arrow_drop_down),
      value: employee['status'],
      items: ['Active', 'Inactive'].map((status) {
        return DropdownMenuItem(
          value: status,
          child: Text(status),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          updateEmploymentStatus(index, value);
        }
      },
    ),
  ],
),

   
Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    const Text('Attendance: '),
    DropdownButton<String>(
  isDense: true,
  underline: Container(),
  icon: const Icon(Icons.arrow_drop_down),
      value: employee['attendance'],
      items: ['Present', 'Absent'].map((attendance) {
        return DropdownMenuItem(
          value: attendance,
          child: Text(attendance),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          updateAttendance(index, value);
        }
      },
    ),
  ],
),

  ],
),

trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.edit, color: Colors.blue),
      tooltip: 'Edit Employee',
      onPressed: () {
        editEmployee(employeeIndex);
      },
    ),
    IconButton(
      icon: const Icon(Icons.delete, color: Colors.red),
      tooltip: 'Delete Employee',
      onPressed: () {
        deleteEmployee(employeeIndex);
      },
    ),
  ],
),

                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}


class PlaceholderScreen extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  

  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 42,
              backgroundColor: const Color(0xFFEAF0FF),
              child: Icon(icon, size: 42, color: primaryColor),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 15),
            const Text(
              'This module will be developed in the next phase.',
              style: TextStyle(color: primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
