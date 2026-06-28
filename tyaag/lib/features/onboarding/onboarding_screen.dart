import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentPage = 0;
  final _pageController = PageController();

  final _languages = [
    ('English', 'English'),
    ('हिन्दी', 'Hindi'),
    ('தமிழ்', 'Tamil'),
    ('తెలుగు', 'Telugu'),
    ('ಕನ್ನಡ', 'Kannada'),
    ('മലയാളം', 'Malayalam'),
    ('मराठी', 'Marathi'),
    ('ગુજરાતી', 'Gujarati'),
    ('বাংলা', 'Bengali'),
    ('ਪੰਜਾਬੀ', 'Punjabi'),
  ];

  final _faiths = [
    ('☪️', 'Islam'),
    ('🕉️', 'Hinduism'),
    ('🙏', 'Sikhism'),
    ('✝️', 'Christianity'),
    ('☸️', 'Buddhism'),
    ('🪷', 'Jainism'),
    ('🔥', 'Zoroastrianism'),
    ('⭐', 'Bahá\'í'),
    ('🧘', 'Secular / Mindfulness'),
    ('✨', 'Interfaith / Multiple'),
  ];

  final _modules = [
    ('Habits & Streaks', Icons.check_circle, true),
    ('Time Tracker', Icons.schedule, true),
    ('Spiritual Practice', Icons.self_improvement, true),
    ('Household Inventory', Icons.kitchen, true),
    ('Finance', Icons.account_balance_wallet, true),
    ('Bills & Dues', Icons.receipt_long, false),
    ('Health & Body', Icons.favorite, false),
    ('Vehicle', Icons.directions_car, false),
    ('Documents', Icons.folder, false),
    ('People & CRM', Icons.people, false),
  ];

  bool _selectedLanguage = false;
  bool _selectedFaith = false;
  bool _selectedModules = false;

  @override
  void initState() {
    super.initState();
    _selectedLanguage = true;
    _selectedFaith = true;
    _selectedModules = true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                children: [
                  _welcomePage(),
                  _languagePage(),
                  _faithPage(),
                  _modulesPage(),
                  _accountPage(),
                ],
              ),
            ),
            _bottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _welcomePage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.self_improvement, color: Colors.white, size: 48),
            ),
            const SizedBox(height: 32),
            Text(
              'Tyaag',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Discipline, one day at a time',
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 48),
            Text(
              'Build habits, track time, manage your life\n— all in one place.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _languagePage() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text('Choose your language', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('Pick what feels natural. You can change this later.', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2,
              ),
              itemCount: _languages.length,
              itemBuilder: (context, index) {
                final lang = _languages[index];
                return GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: index == 0 ? AppColors.primary : AppColors.border, width: index == 0 ? 2 : 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(lang.$1, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        Text(lang.$2, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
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

  Widget _faithPage() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text('Your spiritual practice', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('Optional — helps us send the right reminders.', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2,
              ),
              itemCount: _faiths.length,
              itemBuilder: (context, index) {
                final faith = _faiths[index];
                return GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Text(faith.$1, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 10),
                        Expanded(child: Text(faith.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500))),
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

  Widget _modulesPage() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text('What matters to you?', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('Select what you want to track. Add more later.', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: _modules.length,
              itemBuilder: (context, index) {
                final mod = _modules[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: mod.$3 ? AppColors.primary.withOpacity(0.3) : AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Icon(mod.$2, color: AppColors.primary, size: 22),
                      const SizedBox(width: 14),
                      Expanded(child: Text(mod.$1, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
                      Icon(
                        mod.$3 ? Icons.check_circle : Icons.add_circle_outline,
                        color: mod.$3 ? AppColors.primary : AppColors.textTertiary,
                        size: 24,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _accountPage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 48, color: AppColors.primary),
            const SizedBox(height: 24),
            Text('Your data stays yours', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Text(
              'Everything is stored on your device.\nNo account required. No cloud sync unless you want it.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            if (_currentPage > 0)
              TextButton(
                onPressed: () {
                  _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                },
                child: const Text('Back'),
              )
            else
              const Spacer(),
            Expanded(
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage < 4) {
                      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                    } else {
                      context.go('/');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(
                    _currentPage == 4 ? 'Get Started' : 'Continue',
                    style: const TextStyle(fontWeight: FontWeight.w600),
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
