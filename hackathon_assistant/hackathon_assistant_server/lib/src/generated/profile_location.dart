/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class ProfileLocation
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ProfileLocation._({
    required this.lat,
    required this.lng,
    this.city,
  });

  factory ProfileLocation({
    required double lat,
    required double lng,
    String? city,
  }) = _ProfileLocationImpl;

  factory ProfileLocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileLocation(
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      city: jsonSerialization['city'] as String?,
    );
  }

  /// Latitude
  double lat;

  /// Longitude
  double lng;

  /// City name
  String? city;

  /// Returns a shallow copy of this [ProfileLocation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProfileLocation copyWith({
    double? lat,
    double? lng,
    String? city,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileLocation',
      'lat': lat,
      'lng': lng,
      if (city != null) 'city': city,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileLocation',
      'lat': lat,
      'lng': lng,
      if (city != null) 'city': city,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileLocationImpl extends ProfileLocation {
  _ProfileLocationImpl({
    required double lat,
    required double lng,
    String? city,
  }) : super._(
         lat: lat,
         lng: lng,
         city: city,
       );

  /// Returns a shallow copy of this [ProfileLocation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProfileLocation copyWith({
    double? lat,
    double? lng,
    Object? city = _Undefined,
  }) {
    return ProfileLocation(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      city: city is String? ? city : this.city,
    );
  }
}
