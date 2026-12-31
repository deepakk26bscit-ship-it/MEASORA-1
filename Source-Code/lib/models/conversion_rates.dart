import 'indian_unit_system.dart';

/// A single unit definition expressed relative to its category's SI base unit
/// (Length: m, Area: m², Volume: L, Weight: g, Time: min).
class ConvertibleUnit {
  const ConvertibleUnit({
    required this.label,
    required this.symbol,
    required this.toBaseFactor,
  });

  final String label;
  final String symbol;
  final double toBaseFactor;
}

/// Offline catalog of conversion factors between traditional Indian units
/// and modern SI/Imperial units.
abstract final class ConversionCatalog {
  static const Map<IndianUnitCategory, List<ConvertibleUnit>> traditionalUnits = {
    IndianUnitCategory.length: [
      ConvertibleUnit(label: 'Angula', symbol: 'angula', toBaseFactor: 0.01905),
      ConvertibleUnit(label: 'Hasta / Muzham', symbol: 'hasta', toBaseFactor: 0.4572),
      ConvertibleUnit(label: 'Dhanusha', symbol: 'dhanusha', toBaseFactor: 1.8288),
      ConvertibleUnit(label: 'Krosa (Kos)', symbol: 'kos', toBaseFactor: 3218.69),
      ConvertibleUnit(label: 'Yojana', symbol: 'yojana', toBaseFactor: 12874.75),
    ],
    IndianUnitCategory.area: [
      ConvertibleUnit(label: 'Cent', symbol: 'cent', toBaseFactor: 40.4686),
      ConvertibleUnit(label: 'Guntha', symbol: 'guntha', toBaseFactor: 101.171),
      ConvertibleUnit(label: 'Ground (TN)', symbol: 'ground', toBaseFactor: 222.967),
      ConvertibleUnit(label: 'Bigha (Bengal)', symbol: 'bigha', toBaseFactor: 1337.8),
      ConvertibleUnit(label: 'Bigha (UP Pucca)', symbol: 'bigha', toBaseFactor: 2529.3),
    ],
    IndianUnitCategory.volume: [
      ConvertibleUnit(label: 'Padi / Nali', symbol: 'padi', toBaseFactor: 1.5),
      ConvertibleUnit(label: 'Marakkal', symbol: 'marakkal', toBaseFactor: 6.0),
      ConvertibleUnit(label: 'Kalam', symbol: 'kalam', toBaseFactor: 72.0),
    ],
    IndianUnitCategory.weight: [
      ConvertibleUnit(label: 'Ratti', symbol: 'ratti', toBaseFactor: 0.1215),
      ConvertibleUnit(label: 'Tola', symbol: 'tola', toBaseFactor: 11.6638),
      ConvertibleUnit(label: 'Seer (Sher)', symbol: 'seer', toBaseFactor: 933.104),
      ConvertibleUnit(label: 'Maund (Mann)', symbol: 'maund', toBaseFactor: 37324.17),
    ],
    IndianUnitCategory.time: [
      ConvertibleUnit(label: 'Vighati', symbol: 'vighati', toBaseFactor: 0.4),
      ConvertibleUnit(label: 'Ghati', symbol: 'ghati', toBaseFactor: 24.0),
      ConvertibleUnit(label: 'Muhurta', symbol: 'muhurta', toBaseFactor: 48.0),
      ConvertibleUnit(label: 'Prahara', symbol: 'prahara', toBaseFactor: 180.0),
    ],
  };

  static const Map<IndianUnitCategory, List<ConvertibleUnit>> modernUnits = {
    IndianUnitCategory.length: [
      ConvertibleUnit(label: 'Centimeters', symbol: 'cm', toBaseFactor: 0.01),
      ConvertibleUnit(label: 'Meters', symbol: 'm', toBaseFactor: 1.0),
      ConvertibleUnit(label: 'Kilometers', symbol: 'km', toBaseFactor: 1000.0),
      ConvertibleUnit(label: 'Inches', symbol: 'in', toBaseFactor: 0.0254),
      ConvertibleUnit(label: 'Feet', symbol: 'ft', toBaseFactor: 0.3048),
      ConvertibleUnit(label: 'Miles', symbol: 'mi', toBaseFactor: 1609.344),
    ],
    IndianUnitCategory.area: [
      ConvertibleUnit(label: 'Square Meters', symbol: 'm²', toBaseFactor: 1.0),
      ConvertibleUnit(label: 'Square Feet', symbol: 'sq ft', toBaseFactor: 0.092903),
      ConvertibleUnit(label: 'Acres', symbol: 'ac', toBaseFactor: 4046.856),
      ConvertibleUnit(label: 'Hectares', symbol: 'ha', toBaseFactor: 10000.0),
    ],
    IndianUnitCategory.volume: [
      ConvertibleUnit(label: 'Milliliters', symbol: 'mL', toBaseFactor: 0.001),
      ConvertibleUnit(label: 'Liters', symbol: 'L', toBaseFactor: 1.0),
      ConvertibleUnit(label: 'US Gallons', symbol: 'gal', toBaseFactor: 3.78541),
    ],
    IndianUnitCategory.weight: [
      ConvertibleUnit(label: 'Grams', symbol: 'g', toBaseFactor: 1.0),
      ConvertibleUnit(label: 'Kilograms', symbol: 'kg', toBaseFactor: 1000.0),
      ConvertibleUnit(label: 'Ounces', symbol: 'oz', toBaseFactor: 28.3495),
      ConvertibleUnit(label: 'Pounds', symbol: 'lb', toBaseFactor: 453.592),
    ],
    IndianUnitCategory.time: [
      ConvertibleUnit(label: 'Seconds', symbol: 's', toBaseFactor: 1.0 / 60.0),
      ConvertibleUnit(label: 'Minutes', symbol: 'min', toBaseFactor: 1.0),
      ConvertibleUnit(label: 'Hours', symbol: 'hr', toBaseFactor: 60.0),
    ],
  };

  static double convert({
    required double value,
    required ConvertibleUnit from,
    required ConvertibleUnit to,
  }) {
    final inBase = value * from.toBaseFactor;
    return inBase / to.toBaseFactor;
  }
}
