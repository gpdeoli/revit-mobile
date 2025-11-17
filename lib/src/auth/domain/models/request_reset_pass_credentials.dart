import 'package:revit_mobile/src/auth/domain/models/login_credentials.dart';

class RequestResetPassCredentials {
  const RequestResetPassCredentials({
    required this.identifier,
    required this.identifierType,
  });

  final String identifier;
  final IdentifierType identifierType;

  Map<String, String> toJson() {
    return {"identifier": identifier, "identifierType": identifierType.name};
  }
}
