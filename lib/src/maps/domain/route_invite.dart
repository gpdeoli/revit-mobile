class RouteInvite {
  final int routeId;
  final RouteInviteDestination destination;
  final RouteInviteInviter inviter;

  const RouteInvite({
    required this.routeId,
    required this.destination,
    required this.inviter,
  });

  factory RouteInvite.fromJson(Map<String, dynamic> json) {
    return RouteInvite(
      routeId: json['routeId'] as int,
      destination: RouteInviteDestination.fromJson(
        json['destination'] as Map<String, dynamic>,
      ),
      inviter: RouteInviteInviter.fromJson(
        json['inviter'] as Map<String, dynamic>,
      ),
    );
  }
}

class RouteInviteDestination {
  final double lat;
  final double long;

  const RouteInviteDestination({
    required this.lat,
    required this.long,
  });

  factory RouteInviteDestination.fromJson(Map<String, dynamic> json) {
    return RouteInviteDestination(
      lat: (json['lat'] as num).toDouble(),
      long: (json['long'] as num).toDouble(),
    );
  }
}

class RouteInviteInviter {
  final String inviterName;
  final String? inviterProfilePic;

  const RouteInviteInviter({
    required this.inviterName,
    this.inviterProfilePic,
  });

  factory RouteInviteInviter.fromJson(Map<String, dynamic> json) {
    return RouteInviteInviter(
      inviterName: json['inviterName'] as String,
      inviterProfilePic: json['inviterProfilePic'] as String?,
    );
  }
}


