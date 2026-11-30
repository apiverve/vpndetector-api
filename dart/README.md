# VPN Proxy Detector API - Dart/Flutter Client

VPN Proxy Detector checks any IP address to detect active VPN connections and cloud datacenter hosting. Lookups return boolean flags for VPN and datacenter status plus the verification date, with paid tiers adding Tor detection and risk levels.

[![pub package](https://img.shields.io/pub/v/apiverve_vpndetector.svg)](https://pub.dev/packages/apiverve_vpndetector)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [VPN Proxy Detector API](https://apiverve.com/marketplace/vpndetector?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_vpndetector: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_vpndetector/apiverve_vpndetector.dart';

void main() async {
  final client = VpndetectorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'ip': '103.62.49.210'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ip": "103.62.49.210",
    "is_vpn": false,
    "is_datacenter": true,
    "is_tor": false,
    "is_relay": false,
    "is_public": true,
    "asn": "AS137409",
    "asn_name": "GSLNETWORKS-AS-AP GSL Networks Pty LTD",
    "hosting_provider": null,
    "checked_on": "2026-10-26",
    "risk_level": "Moderate",
    "threat_level": "Low"
  }
}
```

## API Reference

- **API Home:** [VPN Proxy Detector API](https://apiverve.com/marketplace/vpndetector?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/vpndetector](https://docs.apiverve.com/ref/vpndetector?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
