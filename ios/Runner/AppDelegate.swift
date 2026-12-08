import Flutter
import Security
import UIKit
import UserNotifications
#if canImport(FirebaseCore)
import FirebaseCore
#endif
#if canImport(FirebaseMessaging)
import FirebaseMessaging
#endif

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var pendingApnsDeviceToken: Data?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    clearKeychainIfFreshInstall()

    #if canImport(FirebaseCore)
    if FirebaseApp.app() == nil,
       Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil {
      FirebaseApp.configure()
    }
    #endif

    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // Registrar notificaciones remotas DESPUÉS de registrar plugins para que
    // FLTFirebaseMessagingPlugin reciba el APNs device token sin condición de carrera.
    DispatchQueue.main.async {
      UIApplication.shared.registerForRemoteNotifications()
      if let token = self.pendingApnsDeviceToken {
        self.forwardApnsTokenToFirebase(token)
        self.pendingApnsDeviceToken = nil
      }
    }
  }

  override func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    forwardApnsTokenToFirebase(deviceToken)
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    NSLog("[PyrosFit] Error registrando APNs remote notifications: %@", error.localizedDescription)
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  private func forwardApnsTokenToFirebase(_ deviceToken: Data) {
    #if canImport(FirebaseCore) && canImport(FirebaseMessaging)
    if FirebaseApp.app() != nil {
      Messaging.messaging().apnsToken = deviceToken
    } else {
      pendingApnsDeviceToken = deviceToken
    }
    #endif
  }

  /// En iOS, desinstalar la app no borra el Keychain.
  /// UserDefaults sí se borra al desinstalar, así que usamos una bandera
  /// para limpiar datos residuales del Keychain en el primer arranque tras una instalación limpia.
  private func clearKeychainIfFreshInstall() {
    let key = "pyrosfit_has_launched_before"
    let defaults = UserDefaults.standard
    if !defaults.bool(forKey: key) {
      let secItemClasses = [
        kSecClassGenericPassword,
        kSecClassInternetPassword,
        kSecClassCertificate,
        kSecClassKey,
        kSecClassIdentity,
      ]
      for itemClass in secItemClasses {
        let query: [String: Any] = [kSecClass as String: itemClass]
        SecItemDelete(query as CFDictionary)
      }
      defaults.set(true, forKey: key)
    }
  }
}
