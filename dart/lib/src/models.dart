/// Response models for the VPN Proxy Detector API.

/// API Response wrapper.
class VpndetectorResponse {
  final String status;
  final dynamic error;
  final VpndetectorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VpndetectorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VpndetectorResponse.fromJson(Map<String, dynamic> json) => VpndetectorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VpndetectorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the VPN Proxy Detector API.

class VpndetectorData {
  String? ip;
  bool? isVpn;
  bool? isDatacenter;
  bool? isTor;
  bool? isRelay;
  bool? isPublic;
  String? asn;
  String? asnName;
  dynamic hostingProvider;
  String? checkedOn;
  String? riskLevel;
  String? threatLevel;

  VpndetectorData({
    this.ip,
    this.isVpn,
    this.isDatacenter,
    this.isTor,
    this.isRelay,
    this.isPublic,
    this.asn,
    this.asnName,
    this.hostingProvider,
    this.checkedOn,
    this.riskLevel,
    this.threatLevel,
  });

  factory VpndetectorData.fromJson(Map<String, dynamic> json) => VpndetectorData(
      ip: json['ip'],
      isVpn: json['is_vpn'],
      isDatacenter: json['is_datacenter'],
      isTor: json['is_tor'],
      isRelay: json['is_relay'],
      isPublic: json['is_public'],
      asn: json['asn'],
      asnName: json['asn_name'],
      hostingProvider: json['hosting_provider'],
      checkedOn: json['checked_on'],
      riskLevel: json['risk_level'],
      threatLevel: json['threat_level'],
    );
}

class VpndetectorRequest {
  String ip;

  VpndetectorRequest({
    required this.ip,
  });

  Map<String, dynamic> toJson() => {
      'ip': ip,
    };
}
