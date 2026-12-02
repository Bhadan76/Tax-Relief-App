/// Physical IRS office listing model.
class IrsOfficeModel {
  const IrsOfficeModel({
    required this.id,
    required this.name,
    required this.address,
    required this.distanceLabel,
    required this.imageAsset,
    required this.hours,
    required this.phone,
    this.services = const [
      'Tax return assistance',
      'Payment help',
      'Account services',
      'And more...',
    ],
  });

  final String id;
  final String name;
  final String address;
  final String distanceLabel;
  final String imageAsset;
  final String hours;
  final String phone;
  final List<String> services;
}

/// U.S. state tax agency entry.
class StateAgencyModel {
  const StateAgencyModel({
    required this.code,
    required this.name,
    required this.agencyName,
    required this.phone,
    required this.website,
    this.address = 'State Department of Revenue HQ',
    this.hours = 'Mon–Fri, 8 AM – 5 PM Local',
    this.isQuickMatch = false,
  });

  final String code;
  final String name;
  final String agencyName;
  final String phone;
  final String website;
  final String address;
  final String hours;
  final bool isQuickMatch;
}
