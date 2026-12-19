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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'verification_status.dart' as _i6gc4kpj;

/// Student user profile stored in PostgreSQL.
abstract class User
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  User._({
    this.id,
    required this.name,
    required this.email,
    required this.college,
    this.profileImage,
    required this.verificationStatus,
    required this.rating,
    required this.createdAt,
  });

  factory User({
    int? id,
    required String name,
    required String email,
    required String college,
    String? profileImage,
    required _i6gc4kpj.VerificationStatus verificationStatus,
    required double rating,
    required DateTime createdAt,
  }) = _UserImpl;

  factory User.fromJson(Map<String, dynamic> jsonSerialization) {
    return User(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      college: jsonSerialization['college'] as String,
      profileImage: jsonSerialization['profileImage'] as String?,
      verificationStatus: _i6gc4kpj.VerificationStatus.fromJson(
        (jsonSerialization['verificationStatus'] as String),
      ),
      rating: (jsonSerialization['rating'] as num).toDouble(),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String email;

  String college;

  String? profileImage;

  _i6gc4kpj.VerificationStatus verificationStatus;

  double rating;

  DateTime createdAt;

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  User copyWith({
    int? id,
    String? name,
    String? email,
    String? college,
    String? profileImage,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    double? rating,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'User',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'college': college,
      if (profileImage != null) 'profileImage': profileImage,
      'verificationStatus': verificationStatus.toJson(),
      'rating': rating,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'User',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'college': college,
      if (profileImage != null) 'profileImage': profileImage,
      'verificationStatus': verificationStatus.toJson(),
      'rating': rating,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserImpl extends User {
  _UserImpl({
    int? id,
    required String name,
    required String email,
    required String college,
    String? profileImage,
    required _i6gc4kpj.VerificationStatus verificationStatus,
    required double rating,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         email: email,
         college: college,
         profileImage: profileImage,
         verificationStatus: verificationStatus,
         rating: rating,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [User]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  User copyWith({
    Object? id = _Undefined,
    String? name,
    String? email,
    String? college,
    Object? profileImage = _Undefined,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    double? rating,
    DateTime? createdAt,
  }) {
    return User(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      college: college ?? this.college,
      profileImage: profileImage is String? ? profileImage : this.profileImage,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
