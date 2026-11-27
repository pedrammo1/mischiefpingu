// lib/services/system_proxy_service.dart
library;

import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'process/log_source.dart';

typedef _InternetSetOptionNative = Int32 Function(
  Pointer<Void> hInternet,
  Uint32 dwOption,
  Pointer<Void> lpBuffer,
  Uint32 dwBufferLength,
);

typedef _InternetSetOptionDart = int Function(
  Pointer<Void> hInternet,
  int dwOption,
  Pointer<Void> lpBuffer,
  int dwBufferLength,
);

/// Describes a local loopback proxy endpoint exposed by a running VPN core.
class SystemProxyEndpoint {
  final String engineName;
  final int? httpPort;
  final int? socksPort;

  const SystemProxyEndpoint({
    required this.engineName,
    this.httpPort,
    this.socksPort,
  });

  int? get effectiveHttpPort =>
      (httpPort != null && httpPort! > 0 && httpPort! <= 65535)
          ? httpPort
          : null;

  int? get effectiveSocksPort =>
      (socksPort != null && socksPort! > 0 && socksPort! <= 65535)
          ? socksPort
          : null;

  bool get isValid => effectiveHttpPort != null || effectiveSocksPort != null;

  /// Windows WinINet `ProxyServer` value: prefers HTTP, falls back to SOCKS5.
  String? get windowsProxyServer {
    final http = effectiveHttpPort;
    if (http != null) return '127.0.0.1:$http';
    final socks = effectiveSocksPort;
    if (socks != null) return 'socks=127.0.0.1:$socks';
    return null;
  }

  /// Human-readable active address for logs and Settings UI.
  String? get displayAddress {
    final http = effectiveHttpPort;
    if (http != null) return '127.0.0.1:$http (HTTP)';
    final socks = effectiveSocksPort;
    if (socks != null) return '127.0.0.1:$socks (SOCKS5)';
    return null;
  }
}

/// Manages OS-level system proxy settings on Windows and Linux (GNOME).
class SystemProxyService {
  static const String _winRegPath =
      r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings';
  static const String _winDefaultBypass =
      '<local>;localhost;127.*;10.*;172.16.*;172.17.*;172.18.*;172.19.*;'
      '172.20.*;172.21.*;172.22.*;172.23.*;172.24.*;172.25.*;172.26.*;'
      '172.27.*;172.28.*;172.29.*;172.30.*;172.31.*;192.168.*';

  static const int _internetOptionRefresh = 37;
  static const int _internetOptionSettingsChanged = 39;

  final void Function(String message, {String source})? log;

  Future<void> _queue = Future<void>.value();
  bool _isActive = false;
  String? _activeEngine;
  String? _activeProxyAddress;
  String? _appliedOsSignature;
  bool? _hasGsettings;

  SystemProxyService({this.log});

  bool get isActive => _isActive;
  String? get activeEngine => _activeEngine;
  String? get activeProxyAddress => _activeProxyAddress;

  void _log(String msg) {
    log?.call(msg, source: LogSource.app);
  }

  Future<void> _enqueue(Future<void> Function() task) {
    final next = _queue.then((_) => task()).catchError((Object e) {
      _log('⚠ System proxy error: $e');
    });
    _queue = next;
    return next;
  }

  Future<void> enable(SystemProxyEndpoint endpoint) {
    return _enqueue(() => _enableInternal(endpoint));
  }

  Future<void> disable({bool force = false}) {
    return _enqueue(() => _disableInternal(force: force));
  }

  Future<void> _enableInternal(SystemProxyEndpoint endpoint) async {
    if (!endpoint.isValid) return;

    final signature = Platform.isWindows
        ? endpoint.windowsProxyServer
        : '${endpoint.effectiveHttpPort ?? 0}:${endpoint.effectiveSocksPort ?? 0}';
    if (signature == null) return;

    if (_isActive && _appliedOsSignature == signature) {
      _activeEngine = endpoint.engineName;
      _activeProxyAddress = endpoint.displayAddress;
      return;
    }

    var applied = false;
    if (Platform.isWindows) {
      applied = await _enableWindows(signature);
    } else if (Platform.isLinux) {
      applied = await _enableLinux(endpoint);
    } else {
      return;
    }

    if (applied) {
      _isActive = true;
      _activeEngine = endpoint.engineName;
      _activeProxyAddress = endpoint.displayAddress;
      _appliedOsSignature = signature;
      _log(
        '★ System proxy enabled → ${endpoint.engineName} (${endpoint.displayAddress})',
      );
    }
  }

  Future<void> _disableInternal({required bool force}) async {
    if (!force && !_isActive && _appliedOsSignature == null) return;

    var cleared = false;
    if (Platform.isWindows) {
      cleared = await _disableWindows();
    } else if (Platform.isLinux) {
      cleared = await _disableLinux();
    } else {
      return;
    }

    final wasActive = _isActive;
    _isActive = false;
    _activeEngine = null;
    _activeProxyAddress = null;
    _appliedOsSignature = null;

    if (cleared && wasActive) {
      _log('→ System proxy disabled');
    }
  }

  Future<bool> _enableWindows(String proxyServer) async {
    final r1 = await Process.run(
      'reg',
      [
        'add',
        _winRegPath,
        '/v',
        'ProxyEnable',
        '/t',
        'REG_DWORD',
        '/d',
        '1',
        '/f',
      ],
      runInShell: false,
    );
    if (r1.exitCode != 0) {
      _log('⚠ Failed to set ProxyEnable: ${r1.stderr}');
      return false;
    }

    final r2 = await Process.run(
      'reg',
      [
        'add',
        _winRegPath,
        '/v',
        'ProxyServer',
        '/t',
        'REG_SZ',
        '/d',
        proxyServer,
        '/f',
      ],
      runInShell: false,
    );
    if (r2.exitCode != 0) {
      _log('⚠ Failed to set ProxyServer: ${r2.stderr}');
      return false;
    }

    await Process.run(
      'reg',
      [
        'add',
        _winRegPath,
        '/v',
        'ProxyOverride',
        '/t',
        'REG_SZ',
        '/d',
        _winDefaultBypass,
        '/f',
      ],
      runInShell: false,
    );

    _refreshWindowsWinInet();
    return true;
  }

  Future<bool> _disableWindows() async {
    final r = await Process.run(
      'reg',
      [
        'add',
        _winRegPath,
        '/v',
        'ProxyEnable',
        '/t',
        'REG_DWORD',
        '/d',
        '0',
        '/f',
      ],
      runInShell: false,
    );
    if (r.exitCode != 0) {
      _log('⚠ Failed to clear ProxyEnable: ${r.stderr}');
      return false;
    }
    _refreshWindowsWinInet();
    return true;
  }

  Future<bool> _checkGsettingsAvailable() async {
    if (_hasGsettings != null) return _hasGsettings!;
    try {
      final res = await Process.run('which', ['gsettings'], runInShell: false);
      _hasGsettings = res.exitCode == 0;
    } catch (_) {
      _hasGsettings = false;
    }
    return _hasGsettings!;
  }

  Future<bool> _enableLinux(SystemProxyEndpoint endpoint) async {
    if (!await _checkGsettingsAvailable()) {
      _log('⚠ gsettings not found; skipping Linux GNOME system proxy.');
      return false;
    }

    final http = endpoint.effectiveHttpPort;
    final socks = endpoint.effectiveSocksPort;

    if (http != null) {
      await _gsettingsSet('org.gnome.system.proxy.http', 'host', '127.0.0.1');
      await _gsettingsSet('org.gnome.system.proxy.http', 'port', '$http');
      await _gsettingsSet('org.gnome.system.proxy.https', 'host', '127.0.0.1');
      await _gsettingsSet('org.gnome.system.proxy.https', 'port', '$http');
    } else {
      await _gsettingsSet('org.gnome.system.proxy.http', 'host', '');
      await _gsettingsSet('org.gnome.system.proxy.http', 'port', '0');
      await _gsettingsSet('org.gnome.system.proxy.https', 'host', '');
      await _gsettingsSet('org.gnome.system.proxy.https', 'port', '0');
    }

    if (socks != null) {
      await _gsettingsSet('org.gnome.system.proxy.socks', 'host', '127.0.0.1');
      await _gsettingsSet('org.gnome.system.proxy.socks', 'port', '$socks');
    } else {
      await _gsettingsSet('org.gnome.system.proxy.socks', 'host', '');
      await _gsettingsSet('org.gnome.system.proxy.socks', 'port', '0');
    }

    final modeRes =
        await _gsettingsSet('org.gnome.system.proxy', 'mode', 'manual');
    return modeRes;
  }

  Future<bool> _disableLinux() async {
    if (!await _checkGsettingsAvailable()) return false;
    return _gsettingsSet('org.gnome.system.proxy', 'mode', 'none');
  }

  Future<bool> _gsettingsSet(String schema, String key, String value) async {
    try {
      final res = await Process.run(
        'gsettings',
        ['set', schema, key, value],
        runInShell: false,
      );
      return res.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  /// Synchronous best-effort cleanup for `dispose()`.
  void disableSync() {
    if (!_isActive && _appliedOsSignature == null) return;
    try {
      if (Platform.isWindows) {
        Process.runSync(
          'reg',
          [
            'add',
            _winRegPath,
            '/v',
            'ProxyEnable',
            '/t',
            'REG_DWORD',
            '/d',
            '0',
            '/f',
          ],
          runInShell: false,
        );
        _refreshWindowsWinInet();
      } else if (Platform.isLinux && (_hasGsettings ?? false)) {
        Process.runSync(
          'gsettings',
          ['set', 'org.gnome.system.proxy', 'mode', 'none'],
          runInShell: false,
        );
      }
    } catch (_) {}
    _isActive = false;
    _activeEngine = null;
    _activeProxyAddress = null;
    _appliedOsSignature = null;
  }

  void _refreshWindowsWinInet() {
    if (!Platform.isWindows) return;
    try {
      final wininet = DynamicLibrary.open('wininet.dll');
      final internetSetOption =
          wininet.lookupFunction<_InternetSetOptionNative, _InternetSetOptionDart>(
        'InternetSetOptionW',
      );
      internetSetOption(nullptr, _internetOptionSettingsChanged, nullptr, 0);
      internetSetOption(nullptr, _internetOptionRefresh, nullptr, 0);
    } catch (_) {
      // Ignore if wininet refresh is unavailable.
    }
  }
}
