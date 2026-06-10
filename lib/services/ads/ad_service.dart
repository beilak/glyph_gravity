import 'ad_service_base.dart';
import 'ad_service_factory_stub.dart'
    if (dart.library.io) 'ad_service_factory_mobile.dart'
    as platform_factory;

export 'ad_service_base.dart';

AdService createAdService() => platform_factory.createPlatformAdService();
