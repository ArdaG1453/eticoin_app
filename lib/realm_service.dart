// lib/realm_service.dart

// ignore: library_prefixes
import 'dart:js_interop' as Credentials;

import 'package:eticoin_app/r_e_a_l_m__a_p_p__i_d.dart';
import 'package:flutter/foundation.dart';
// ignore: depend_on_referenced_packages

// Realm bağlantısını tutacak değişken (uygulama boyunca erişim için)
Realm? realmInstance;

Future<Realm?> initializeRealm() async {
  try {
    final app = App(AppConfiguration(REALM_APP_ID)); 
    
    // Anonim olarak giriş yapmayı deneme
    final user = await app.logIn(Credentials.anonymous); 
    
    // Konfigürasyon ve Realm şemasını belirtme
    // ⚠️ Model şeması olarak EtiketlemeGorevi.schema'yı kullanabilmeniz için 
    // önce Model dosyasını oluşturmanız gerekir. Şimdilik boş liste [] kullanabiliriz.
    // ignore: non_constant_identifier_names, prefer_typing_uninitialized_variables
    var Configuration;
    final config = Configuration.flexibleSync(user, []); // [EtiketlemeGorevi.schema]

    // Realm'i açma
    // ignore: non_constant_identifier_names, prefer_typing_uninitialized_variables
    var Realm;
    realmInstance = await Realm.open(config);
    if (kDebugMode) {
      print("Realm başarılı bir şekilde başlatıldı ve anonim kullanıcı giriş yaptı.");
    }
    
    return realmInstance;
  } catch (e) {
    if (kDebugMode) {
      print("Realm başlatılırken hata oluştu: $e");
    }
    return null;
  }
}

class Realm {
}

class App {
  App(AppConfiguration appConfiguration);

  Future logIn(anonymous) async {}
}

class AppConfiguration {
  // ignore: non_constant_identifier_names
  AppConfiguration(realm_app_id);
}