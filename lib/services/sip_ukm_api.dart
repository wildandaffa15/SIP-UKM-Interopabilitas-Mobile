import 'activity_service.dart';
import 'api_client.dart';
import 'auth_service.dart';
import 'membership_service.dart';
import 'profile_service.dart';
import 'ticket_service.dart';
import 'ukm_service.dart';

/// Facade agar halaman Flutter cukup memakai satu objek API.
class SipUkmApi {
  SipUkmApi({ApiClient? client}) : client = client ?? ApiClient() {
    auth = AuthService(this.client);
    ukm = UkmService(this.client);
    activities = ActivityService(this.client);
    memberships = MembershipService(this.client);
    tickets = TicketService(this.client);
    profile = ProfileService(this.client);
  }

  final ApiClient client;
  late final AuthService auth;
  late final UkmService ukm;
  late final ActivityService activities;
  late final MembershipService memberships;
  late final TicketService tickets;
  late final ProfileService profile;

  Future<void> initialize() => client.loadToken();
  void dispose() => client.close();
}
