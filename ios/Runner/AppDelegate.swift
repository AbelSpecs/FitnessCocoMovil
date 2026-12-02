import Flutter
import Security
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    clearKeychainIfFreshInstall()
    application.registerForRemoteNotifications()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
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
