import 'package:flutter/material.dart';

import '../../helpers/constants.dart';
import '../../theme/theme.dart';
import '../../widgets/header/page_header.dart';
import '../../widgets/navbar/mobile_navbar.dart';
import '../../widgets/sidebar/sidebar.dart';

class MainContainerPage extends StatelessWidget {
  final Widget child;

  const MainContainerPage({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      drawer: isMobile ? const MobileNavbar() : null,
      body: Row(
        children: [
          // Desktop sidebar
          if (!isMobile) const Sidebar(),

          // Main content area
          Expanded(
            child: Column(
              children: [
                // Header
                const PageHeader(),

                // Page content
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isMobile ? 16 : 24),
                    child: child,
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
