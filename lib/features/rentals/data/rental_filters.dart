import 'package:freezed_annotation/freezed_annotation.dart';

part 'rental_filters.freezed.dart';

/// Perks the backend can detect (keys of `scoring.PERKS`).
enum Perk {
  parking('parking'),
  balcony('balcony'),
  garden('garden'),
  furnished('furnished'),
  dishwasher('dishwasher'),
  washingMachine('washing_machine'),
  dryer('dryer'),
  ensuite('ensuite'),
  gym('gym'),
  concierge('concierge'),
  lift('lift'),
  bikeStorage('bike_storage'),
  storage('storage'),
  petsAllowed('pets_allowed'),
  billsIncluded('bills_included'),
  wifiIncluded('wifi_included');

  const Perk(this.wire);

  final String wire;

  static Perk? fromWire(String value) {
    for (final p in values) {
      if (p.wire == value) return p;
    }
    return null;
  }
}

enum PropertyType { apartment, house }

/// How much each score component counts. The backend normalises them.
@freezed
abstract class RankingWeights with _$RankingWeights {
  const factory RankingWeights({
    @Default(0.35) double value,
    @Default(0.35) double location,
    @Default(0.1) double reviews,
    @Default(0.2) double perks,
  }) = _RankingWeights;
}

@freezed
abstract class RentalFilters with _$RentalFilters {
  const RentalFilters._();

  const factory RentalFilters({
    int? minPrice,
    int? maxPrice,
    int? minBeds,
    int? maxBeds,
    PropertyType? propertyType,
    @Default(<Perk>{}) Set<Perk> mustHave,
    /// Commute destination, e.g. "Grand Canal Dock". Null means O'Connell Bridge.
    String? target,
    @Default(RankingWeights()) RankingWeights weights,
    @Default(2) int pages,
    @Default(true) bool details,
    @Default(true) bool transit,
    @Default(25) int limit,
  }) = _RentalFilters;

  /// Query parameters for `GET /rentals/search`.
  Map<String, Object?> toQuery() => {
    'min_price': minPrice,
    'max_price': maxPrice,
    'min_beds': minBeds,
    'max_beds': maxBeds,
    'property_type': propertyType?.name,
    'must_have': mustHave.isEmpty ? null : mustHave.map((p) => p.wire).join(','),
    'target': target,
    'w_value': weights.value,
    'w_location': weights.location,
    'w_reviews': weights.reviews,
    'w_perks': weights.perks,
    'pages': pages,
    'details': details,
    'transit': transit,
    'limit': limit,
  };
}
