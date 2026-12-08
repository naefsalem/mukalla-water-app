import 'package:flutter/material.dart';
import '../../core/constants/mukalla_config.dart';
import '../../core/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            children: const [
              Text(
                MukallaConfig.headerLine1,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                MukallaConfig.headerLine2,
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        body: _buildBody(),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: AppTheme.primaryBlue,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: 'الفواتير',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.report_problem),
              label: 'الشكاوى',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.info),
              label: 'عن المؤسسة',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 1:
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'خدمة الاستعلام عن الفواتير - متاحة عبر: ${MukallaConfig.baseUrl}',
              textAlign: TextAlign.center,
            ),
          ),
        );
      case 2:
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'تقديم ومتابعة البلاغات والشكاوى - ${MukallaConfig.cityName}',
              textAlign: TextAlign.center,
            ),
          ),
        );
      case 3:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'عن المؤسسة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(MukallaConfig.aboutUsText),
              SizedBox(height: 16),
              Text(
                'قيمنا',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(MukallaConfig.valuesText),
            ],
          ),
        );
      default:
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'مرحباً بكم في تطبيق خدمات المياه والصرف الصحي',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(MukallaConfig.appTitle),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'الفروع والمناطق:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            ...MukallaConfig.branches.map(
              (branch) => Card(
                child: ListTile(
                  leading: const Icon(Icons.location_on, color: AppTheme.primaryBlue),
                  title: Text(branch),
                ),
              ),
            ),
          ],
        );
    }
  }
}
