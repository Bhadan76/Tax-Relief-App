import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/network/api_exception.dart';
import '../../data/models/tax_service_models.dart';
import '../../data/repositories/tax_services_repository.dart';
import '../../../../app/routes/app_routes.dart';

/// MVC controller driving Tax Services, IRS contact & nearby locator, ID.me, and State Agencies.
class TaxServicesController extends GetxController {
  TaxServicesController({required TaxServicesRepository repository})
    : _repository = repository;

  final TaxServicesRepository _repository;

  final TextEditingController stateSearchController = TextEditingController();

  late final List<IrsOfficeModel> offices;
  late final List<StateAgencyModel> allStates;
  final RxString apiError = ''.obs;

  final RxString stateQuery = ''.obs;
  final RxString selectedStateCode = 'CA'.obs;
  final RxString highlightedOfficeId = 'irs_1'.obs;

  @override
  void onInit() {
    super.onInit();
    offices = _repository.getNearbyIrsOffices();
    allStates = _repository.getStateAgencies();
    if (!_repository.isMockMode) unawaited(_loadDirectory());
  }

  Future<void> _loadDirectory() async {
    try {
      await Future.wait<Object?>([
        _repository.getIrsInfo(),
        _repository.getStates(),
      ]);
      apiError.value =
          'The IRS and state API response fields are not documented in the collection.';
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  IrsOfficeModel get highlightedOffice {
    return offices.firstWhere(
      (o) => o.id == highlightedOfficeId.value,
      orElse: () => offices.isEmpty
          ? const IrsOfficeModel(
              id: '',
              name: '',
              address: '',
              distanceLabel: '',
              imageAsset: '',
              hours: '',
              phone: '',
              services: [],
            )
          : offices.first,
    );
  }

  StateAgencyModel get selectedAgency {
    return allStates.firstWhere(
      (s) => s.code == selectedStateCode.value,
      orElse: () => allStates.isEmpty
          ? const StateAgencyModel(
              code: '',
              name: '',
              agencyName: '',
              phone: '',
              website: '',
            )
          : allStates.first,
    );
  }

  List<StateAgencyModel> get quickMatchStates {
    final q = stateQuery.value.trim().toLowerCase();
    final base = allStates.where((s) => s.isQuickMatch).toList();
    if (q.isEmpty) return base;
    return allStates
        .where(
          (s) =>
              s.name.toLowerCase().contains(q) ||
              s.code.toLowerCase().contains(q),
        )
        .take(3)
        .toList();
  }

  List<StateAgencyModel> get otherStates {
    final q = stateQuery.value.trim().toLowerCase();
    final nonQuick = allStates.where((s) => !s.isQuickMatch);
    if (q.isEmpty) return nonQuick.toList();
    return nonQuick
        .where(
          (s) =>
              s.name.toLowerCase().contains(q) ||
              s.code.toLowerCase().contains(q),
        )
        .toList();
  }

  void updateStateSearch(String value) {
    stateQuery.value = value;
  }

  void selectState(StateAgencyModel agency) {
    selectedStateCode.value = agency.code;
    if (!_repository.isMockMode) unawaited(_loadState(agency.code));
    Get.toNamed<void>(Routes.stateAgencyDetails);
  }

  Future<void> _loadState(String stateCode) async {
    try {
      await _repository.getState(stateCode);
      apiError.value =
          'The state detail response fields are not documented in the collection.';
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void openIrsContact() => Get.toNamed<void>(Routes.irsContact);

  void openIrsHelplines() => Get.toNamed<void>(Routes.irsHelplines);

  Future<void> openNearbyIrsOffices() async {
    if (_repository.isMockMode) {
      Get.toNamed<void>(Routes.nearbyIrsOffices);
      return;
    }
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        Get.snackbar(
          'Location unavailable',
          'Enable location services to find nearby IRS offices.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        Get.snackbar(
          'Location permission required',
          'Allow location access to search for nearby IRS offices.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      final position = await Geolocator.getCurrentPosition();
      await _repository.getOffices(
        latitude: position.latitude,
        longitude: position.longitude,
      );
      apiError.value =
          'The nearby-office response fields are not documented in the collection.';
      Get.toNamed<void>(Routes.nearbyIrsOffices);
    } on ApiException catch (error) {
      _showApiError(error);
    } on PlatformException catch (error) {
      Get.snackbar(
        'Location',
        error.message ?? 'Unable to access the device location.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void openFindStateOffices() => Get.toNamed<void>(Routes.findStateOffices);

  void openStateTaxAgency() => Get.toNamed<void>(Routes.stateTaxAgency);

  void openIdmeAccount() => Get.toNamed<void>(Routes.idmeAccount);

  void openIrsPaymentPortal() => Get.toNamed<void>(Routes.irsPaymentPortal);

  void openOfficeDetails(IrsOfficeModel office) {
    highlightedOfficeId.value = office.id;
    if (!_repository.isMockMode) unawaited(_loadOffice(office.id));
    Get.toNamed<void>(Routes.irsOfficeDetails);
  }

  Future<void> _loadOffice(String officeId) async {
    try {
      await _repository.getOffice(officeId);
      apiError.value =
          'The office detail response fields are not documented in the collection.';
    } on ApiException catch (error) {
      _showApiError(error);
    }
  }

  void _showApiError(ApiException error) {
    apiError.value = error.message;
    Get.snackbar(
      'Tax services',
      error.message,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void focusOffice(String id) {
    highlightedOfficeId.value = id;
  }

  @override
  void onClose() {
    stateSearchController.dispose();
    super.onClose();
  }
}
