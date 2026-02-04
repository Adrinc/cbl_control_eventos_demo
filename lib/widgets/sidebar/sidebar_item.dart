import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../providers/navigation_provider.dart';
import '../../theme/theme.dart';

class SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final String route;
  final bool isCollapsed;

  const SidebarItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.route,
    this.isCollapsed = false,
  }) : super(key: key);

  @override
  State<SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final navigationProvider = context.watch<NavigationProvider>();
    final isActive = navigationProvider.currentRoute == widget.route;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isActive
              ? theme.primaryColor.withOpacity(0.1)
              : _isHovered
                  ? theme.tertiaryBackground
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive
                ? theme.primaryColor.withOpacity(0.3)
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              navigationProvider.setCurrentRoute(widget.route);
              context.go(widget.route);
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: widget.isCollapsed ? 8 : 16,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    color: isActive ? theme.primaryColor : theme.secondaryText,
                    size: 24,
                  ),
                  if (!widget.isCollapsed) ...[
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        widget.label,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight:
                              isActive ? FontWeight.w600 : FontWeight.w500,
                          color:
                              isActive ? theme.primaryColor : theme.primaryText,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
