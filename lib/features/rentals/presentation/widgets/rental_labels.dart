import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/l10n/app_localizations.dart';

extension PerkLabel on Perk {
  String label(AppLocalizations l10n) => switch (this) {
    Perk.parking => l10n.perkParking,
    Perk.balcony => l10n.perkBalcony,
    Perk.garden => l10n.perkGarden,
    Perk.furnished => l10n.perkFurnished,
    Perk.dishwasher => l10n.perkDishwasher,
    Perk.washingMachine => l10n.perkWashingMachine,
    Perk.dryer => l10n.perkDryer,
    Perk.ensuite => l10n.perkEnsuite,
    Perk.gym => l10n.perkGym,
    Perk.concierge => l10n.perkConcierge,
    Perk.lift => l10n.perkLift,
    Perk.bikeStorage => l10n.perkBikeStorage,
    Perk.storage => l10n.perkStorage,
    Perk.petsAllowed => l10n.perkPetsAllowed,
    Perk.billsIncluded => l10n.perkBillsIncluded,
    Perk.wifiIncluded => l10n.perkWifiIncluded,
  };
}

/// Label for a perk key sent by the backend; unknown keys are shown readable as-is.
String perkLabelFromWire(String wire, AppLocalizations l10n) =>
    Perk.fromWire(wire)?.label(l10n) ?? wire.replaceAll('_', ' ');

extension PropertyTypeLabel on PropertyType? {
  String label(AppLocalizations l10n) => switch (this) {
    null => l10n.propertyAny,
    PropertyType.apartment => l10n.propertyApartment,
    PropertyType.house => l10n.propertyHouse,
  };
}
