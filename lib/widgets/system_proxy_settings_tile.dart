import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_provider.dart';
import 'settings_tile_base.dart';

/// کارت تنظیمات پروکسی سیستم (Auto System Proxy) در بخش تنظیمات عمومی.
class SystemProxySettingsTile extends StatelessWidget {
  const SystemProxySettingsTile({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final s = provider.settings;
    final sysProxy = provider.systemProxyService;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    final statusText = sysProxy.isActive
        ? '${sysProxy.activeEngine ?? ''} (${sysProxy.activeProxyAddress ?? ''})'
        : l10n.systemProxyInactive;

    return SettingsTile(
      title: l10n.systemProxyTitle,
      icon: Icons.lan_outlined,
      iconBackgroundColor: theme.colorScheme.primary,
      trailingText: sysProxy.isActive ? l10n.systemProxyActiveBadge : null,
      initiallyExpanded: false,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          title: Text(l10n.autoSystemProxy),
          subtitle: Text(
            l10n.autoSystemProxySubtitle,
            style: const TextStyle(fontSize: 11),
          ),
          value: s.autoSystemProxy,
          onChanged: (v) => provider.setAutoSystemProxy(v),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(
              sysProxy.isActive
                  ? Icons.check_circle_outline
                  : Icons.pause_circle_outline,
              size: 16,
              color: sysProxy.isActive
                  ? Colors.green
                  : theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                statusText,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: sysProxy.isActive
                      ? Colors.green
                      : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  fontWeight:
                      sysProxy.isActive ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
