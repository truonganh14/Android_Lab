import 'package:flutter/material.dart';
import 'package:exam/lab4/lab4_theme.dart';

/// Exercise 4: Scaffold (AppBar, body, FAB, drawer, bottomNavigationBar) + ThemeData.
class Exercise4ScaffoldThemePage extends StatefulWidget {
  const Exercise4ScaffoldThemePage({super.key});

  @override
  State<Exercise4ScaffoldThemePage> createState() =>
      _Exercise4ScaffoldThemePageState();
}

class _Exercise4ScaffoldThemePageState extends State<Exercise4ScaffoldThemePage> {
  int _navIndex = 0;
  bool _useDarkTheme = false;

  static const _tabs = ['Home', 'Search', 'Profile'];

  @override
  Widget build(BuildContext context) {
    // ThemeData demo: đổi light/dark ngay trên màn này ( bọc Theme ).
    final baseTheme = buildLab4Theme();
    final theme = _useDarkTheme
        ? baseTheme.copyWith(
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF7E57C2),
              brightness: Brightness.dark,
            ),
          )
        : baseTheme;

    return Theme(
      data: theme,
      child: Builder(
        builder: (context) {
          final colorScheme = Theme.of(context).colorScheme;
          final textTheme = Theme.of(context).textTheme;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Exercise 4 – Scaffold & Theme'),
              // Khi push từ menu Lab 4: leading mặc định là nút Back → Drawer khó thấy.
              // Thêm nút menu để mở Drawer rõ ràng.
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                tooltip: 'Back',
                onPressed: () => Navigator.maybePop(context),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.menu),
                  tooltip: 'Open drawer',
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
                IconButton(
                  icon: Icon(
                    _useDarkTheme ? Icons.light_mode : Icons.dark_mode,
                  ),
                  tooltip: 'Toggle theme',
                  onPressed: () {
                    setState(() => _useDarkTheme = !_useDarkTheme);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  tooltip: 'About theme',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        behavior: SnackBarBehavior.floating,
                        content: Text(
                          'ThemeData: seedColor, ColorScheme, AppBarTheme, CardTheme',
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            drawer: Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(color: colorScheme.primary),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        'FreshFood Lab 4',
                        style: TextStyle(
                          color: colorScheme.onPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.home),
                    title: const Text('Home'),
                    onTap: () {
                      Navigator.pop(context);
                      setState(() => _navIndex = 0);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: const Text('Settings'),
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
                child: Column(
                  children: [
                    Icon(
                      Icons.palette,
                      size: 64,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Tab: ${_tabs[_navIndex]}',
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Brightness: ${theme.brightness.name}',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),

                    // Hiển thị màu từ ColorScheme (ThemeData)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _colorChip('Primary', colorScheme.primary),
                        _colorChip('Secondary', colorScheme.secondary),
                        _colorChip('Surface', colorScheme.surface),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Scaffold: AppBar, Drawer, FAB, BottomNavigationBar. '
                      'ThemeData đổi màu toàn màn (thử nút dark/light trên AppBar).',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            floatingActionButton: FloatingActionButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    behavior: SnackBarBehavior.floating,
                    content: Text('FAB pressed'),
                  ),
                );
              },
              child: const Icon(Icons.add_shopping_cart),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: _navIndex,
              onTap: (i) => setState(() => _navIndex = i),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search),
                  label: 'Search',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _colorChip(String label, Color color) {
    return Chip(
      avatar: CircleAvatar(backgroundColor: color),
      label: Text(label),
    );
  }
}
