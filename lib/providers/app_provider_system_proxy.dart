part of 'app_provider.dart';

/// ═══════════════════════════════════════════════════════════════
///  AppProviderSystemProxy — همگام‌سازی خودکار System Proxy سیستم
///  با وضعیت تونل‌های فعال.
/// ═══════════════════════════════════════════════════════════════
extension AppProviderSystemProxy on AppProvider {
  _TunnelStateSnapshot _buildCurrentTunnelSnapshot() {
    return _TunnelStateSnapshot(
      psiphonRunning: processService.isPsiphonRunning,
      psiphonConnected: processService.isPsiphonConnected,
      aetherRunning: processService.isAetherRunning,
      aetherTunnelReady: processService.isAetherTunnelReady,
      torRunning: processService.isTorRunning,
      torConnected: processService.isTorConnected,
      torBootstrapProgress: processService.torBootstrapProgress,
      sstpRunning: processService.isSstpRunning,
      sstpConnected: processService.isSstpConnected,
      wireGuardRunning: processService.isWireGuardRunning,
      wireGuardConnected: processService.isWireGuardConnected,
      wireGuardTunnelReady: processService.isWireGuardTunnelReady,
      ffvpnRunning: processService.isFfvpnRunning,
      ffvpnConnected: processService.isFfvpnConnected,
      lanternRunning: processService.isLanternRunning,
      lanternConnected: processService.isLanternConnected,
      gephRunning: processService.isGephRunning,
      gephConnected: processService.isGephConnected,
      npvRunning: processService.isNpvRunning,
      npvConnected: processService.isNpvConnected,
      fluxcoreRunning: processService.isFluxcoreRunning,
      fluxcoreConnected: processService.isFluxcoreConnected,
    );
  }

  Map<String, ({bool connected, SystemProxyEndpoint endpoint})>
      _systemProxyCandidates(_TunnelStateSnapshot s) {
    return {
      'Psiphon': (
        connected: s.psiphonConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'Psiphon',
          httpPort: settings.httpPort,
          socksPort: settings.socksPort,
        ),
      ),
      'Aether': (
        connected: s.aetherRunning && s.aetherTunnelReady,
        endpoint: SystemProxyEndpoint(
          engineName: 'Aether',
          socksPort: settings.aetherLocalPort,
        ),
      ),
      'Tor': (
        connected: s.torConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'Tor',
          httpPort: settings.torHttpPort,
          socksPort: settings.torSocksPort,
        ),
      ),
      'SSTP': (
        connected: s.sstpConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'SSTP',
          httpPort: settings.sstpHttpPort,
          socksPort: settings.sstpSocksPort,
        ),
      ),
      'WireGuard': (
        connected: s.wireGuardTunnelReady,
        endpoint: SystemProxyEndpoint(
          engineName: 'WireGuard',
          socksPort: settings.wireguardSocksPort,
        ),
      ),
      'Firefox VPN': (
        connected: s.ffvpnConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'Firefox VPN',
          httpPort: settings.ffvpnHttpPort,
          socksPort: settings.ffvpnSocksPort,
        ),
      ),
      'Lantern': (
        connected: s.lanternConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'Lantern',
          httpPort: settings.lanternHttpPort,
          socksPort: settings.lanternSocksPort,
        ),
      ),
      'Geph': (
        connected: s.gephConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'Geph',
          httpPort: settings.gephHttpPort,
          socksPort: settings.gephSocksPort,
        ),
      ),
      'NPV': (
        connected: s.npvConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'NPV',
          httpPort: settings.npvHttpPort,
          socksPort: settings.npvSocksPort,
        ),
      ),
      'Fluxcore': (
        connected: s.fluxcoreConnected,
        endpoint: SystemProxyEndpoint(
          engineName: 'Fluxcore',
          httpPort: settings.fluxcoreHttpPort,
          socksPort: settings.fluxcorePort,
        ),
      ),
    };
  }

  void syncSystemProxy(_TunnelStateSnapshot current) {
    final candidates = _systemProxyCandidates(current);

    _systemProxyStack.removeWhere(
      (name) => !(candidates[name]?.connected ?? false),
    );
    for (final entry in candidates.entries) {
      if (entry.value.connected && !_systemProxyStack.contains(entry.key)) {
        _systemProxyStack.add(entry.key);
      }
    }

    if (!settings.autoSystemProxy || _systemProxyStack.isEmpty) {
      if (systemProxyService.isActive) {
        unawaited(
          systemProxyService.disable().then((_) => touch()),
        );
      }
      return;
    }

    final topEngine = _systemProxyStack.last;
    final endpoint = candidates[topEngine]?.endpoint;
    if (endpoint == null || !endpoint.isValid) return;

    unawaited(
      systemProxyService.enable(endpoint).then((_) => touch()),
    );
  }

  Future<void> setAutoSystemProxy(bool enabled) async {
    settings.autoSystemProxy = enabled;
    saveSettings();
    if (!enabled) {
      await systemProxyService.disable(force: true);
    } else {
      syncSystemProxy(_lastTunnelState ?? _buildCurrentTunnelSnapshot());
    }
    touch();
  }
}
