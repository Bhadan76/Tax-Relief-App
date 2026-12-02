import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

  final RxString stateQuery = ''.obs;
  final RxString selectedStateCode = 'CA'.obs;
  final RxString highlightedOfficeId = 'irs_1'.obs;

  @override
  void onInit() {
    super.onInit();
    offices = _repository.getNearbyIrsOffices();
    allStates = _repository.getStateAgencies();
  }

  IrsOfficeModel get highlightedOffice {
    return offices.firstWhere(
      (o) => o.id == highlightedOfficeId.value,
      orElse: () => offices.first,
    );
  }

  StateAgencyModel get selectedAgency {
    return allStates.firstWhere(
      (s) => s.code == selectedStateCode.value,
      orElse: () => allStates.first,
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
    Get.toNamed<void>(Routes.stateAgencyDetails);
  }

  void openIrsContact() => Get.toNamed<void>(Routes.irsContact);

  void openIrsHelplines() => Get.toNamed<void>(Routes.irsHelplines);

  void openNearbyIrsOffices() => Get.toNamed<void>(Routes.nearbyIrsOffices);

  void openFindStateOffices() => Get.toNamed<void>(Routes.findStateOffices);

  void openStateTaxAgency() => Get.toNamed<void>(Routes.stateTaxAgency);

  void openIdmeAccount() => Get.toNamed<void>(Routes.idmeAccount);

  void openIrsPaymentPortal() => Get.toNamed<void>(Routes.irsPaymentPortal);

  void openOfficeDetails(IrsOfficeModel office) {
    highlightedOfficeId.value = office.id;
    Get.toNamed<void>(Routes.irsOfficeDetails);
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
