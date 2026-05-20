abstract class AppConfig {
  const AppConfig();
  String get googleServerClientId;
  String get authEventsCollection;
}

class ProductionConfig extends AppConfig {
  const ProductionConfig();

  @override
  String get googleServerClientId =>
      '489927761252-178dp9ihtp4s2sr7qg55acdhfq11iqtv.apps.googleusercontent.com';

  @override
  String get authEventsCollection => 'auth_events';
}
