//
//  AppDelegate.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 29/07/21.
//
///*
import UIKit
import UserNotifications
import Firebase
import FirebaseCore
//import LocalAuthentication
import FirebaseFirestore
import WidgetKit
var kDeviceToken = ""
var kFCMToken = ""

/// The access token that we want to store or read.
struct Credentials {
    var email: String
    var accestoken: String
}
/// The server we are accessing with the credentials.
let server = kBaseUrl
/// Keychain errors we might encounter.
struct KeychainError: Error {
    var status: OSStatus

    var localizedDescription: String {
        return SecCopyErrorMessageString(status, nil) as String? ?? "Unknown error."
    }
}
@main
class AppDelegate: UIResponder, UIApplicationDelegate {
var isAlertShown = false
    var window: UIWindow?
    var firebaseToken: String = ""
    var isUpdateNeeded = false
    var extCommunityuuid = ""
    var accesstoken = ""
    var deviceSn = ""
    var appId = ""
    let faceIdAuth = BiometricIDAuth()
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        if UserDefaults.standard.value(forKey:kCountrySelected) != nil{
            //print(UserDefaults.standard.value(forKey: kCountrySelected))
            let country =  UserDefaults.standard.value(forKey: kCountrySelected) as! String
            countrySelected = country == "MY" ? .malaysia : .singapore
        }
        else{
            countrySelected = .singapore
        }
        //create the notificationCenter
        let center  = UNUserNotificationCenter.current()
            center.delegate = self
        if #available(iOS 10.0, *) {
         // For iOS 10 display notification (sent via APNS)

         let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
         UNUserNotificationCenter.current().requestAuthorization(
             options: authOptions,
             completionHandler: {_, _ in })
     } else {
         let settings: UIUserNotificationSettings =
             UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
         application.registerUserNotificationSettings(settings)
     }
     application.registerForRemoteNotifications()
        self.getThinmooAccessToken()

       
        
        LibDevModel.initBluetooth()
        LibDevModel.onBluetoothStateOver { state in
            print(state)
        
        }
      //tt1
        self.doVersionCheck()
        
      
        UserDefaults.standard.setValue(false, forKey: kBiometricEnabled)
        
        if UserDefaults.standard.value(forKey: "MapShown") == nil{
            
                self.setMapScreen()
            
        }
        else{
            
            if UserDefaults.standard.value(forKey: "ConsentShown") != nil{
                
                if UserDefaults.standard.value(forKey: "Loaded") != nil{
                  //mm
                    /*
                    if UserDefaults.standard.value(forKey: kBiometricEnabled) == nil{
                        UserDefaults.standard.setValue(false, forKey: kBiometricEnabled)
                        UserDefaults.standard.synchronize()
                        //rrr
                        self.setInitialScreen()
                    }
                    else{
                        let  biometricEnabled = UserDefaults.standard.value(forKey: kBiometricEnabled) as! Bool
                        if biometricEnabled {
                            var isLoggedOut = false
                            if  UserDefaults.standard.value(forKey: kLogout) == nil{
                                isLoggedOut = false
                            }
                            else{
                                let  islogout = UserDefaults.standard.value(forKey: kLogout) as! Bool
                                if islogout {
                                    isLoggedOut = true
                                }
                                else{
                                    isLoggedOut = false
                                }
                            }
                            if isLoggedOut{
                                let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SignINWithAuthViewController") as! SignINWithAuthViewController
                                kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
                            }
                            else{
                               // self.authenticateFaceId()
                                self.readCredentials()
                            }
                        }
                        else{
                            //rrr
                            
                        self.setInitialScreen()
                            
                        }
                        
                    }
                    
                 //mm
                    */
                  /*tt
                   if UserDefaults.standard.value(forKey: "UserId") != nil{
                       
                        self.setHome()
                    }
                    else{
                        self.setLogin()
                    }
                    */
                    if UserDefaults.standard.value(forKey: "AccessToken") != nil{
                        kAccessToken = UserDefaults.standard.value(forKey: "AccessToken") as! String
                        self.setHome()
                    }
                    else{
                        self.setLogin()
                    }
//                        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SignInViewController") as! SignInViewController
//                        kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
                   //mm }
                }
                else{
                    //rrr
                   
                   self.setInitialScreen()
                }
            }
            else{
                self.setMapScreen()
            }
        }
        
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
        Messaging.messaging().isAutoInitEnabled = true
       // let db = Firestore.firestore()
        UIApplication.shared.applicationIconBadgeNumber = 0
       
      //  connectThinmooCall()
       
        if UserDefaults.standard.value(forKey:KMarketPlace_TermsShown) == nil{
            UserDefaults.standard.setValue(false, forKey: KMarketPlace_TermsShown)
        }
        if UserDefaults.standard.value(forKey:KShortcutInfoShown) == nil{
            UserDefaults.standard.setValue(false, forKey: KShortcutInfoShown)
        }
      
        
        return true
    }
    func authenticateFaceId(){
        let faceEnabled = self.faceIdAuth.canEvaluatePolicy()
        if faceEnabled {
            self.faceIdAuth.authenticateUser() { [weak self] message in
              if let message = message {
                // if the completion is not nil show an alert
                  DispatchQueue.main.async {
                      self?.displayToastMessage(message)
//
                      let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
                      kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
                  }
                
                 
                
              } else {
                  self?.readCredentials()
                  
                
              }
            }
            
        }
        else{
            self.displayToastMessage("Face Id disabled. Please enable it in settings.")
            let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
            kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
        }
    }
    func readCredentials(){
        if UserDefaults.standard.value(forKey: "AccessToken") != nil{
            kAccessToken = UserDefaults.standard.value(forKey: "AccessToken") as! String
            self.setHome()
        }
        else{
            let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SignInViewController") as! SignInViewController
            kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
        }
        
      /*  do {
            let credentials = try readCredentials(server: server)
            print(credentials.accestoken)
            kAccessToken = credentials.accestoken
            self.setHome()
        } catch {
            let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SignInViewController") as! SignInViewController
            kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)

        }*/
    }
    /// Reads the stored credentials for the given server.
    ///
    ///
     /*
    func readCredentials(server: String) throws -> Credentials {
        let context = LAContext()
        context.localizedReason = "Access your password on the keychain"
        let query: [String: Any] = [kSecClass as String: kSecClassInternetPassword,
                                    kSecAttrServer as String: server,
                                    kSecMatchLimit as String: kSecMatchLimitOne,
                                    kSecReturnAttributes as String: true,
                                    kSecUseAuthenticationContext as String: context,
                                    kSecReturnData as String: true]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess else { throw KeychainError(status: status) }

        guard let existingItem = item as? [String: Any],
            let passwordData = existingItem[kSecValueData as String] as? Data,
            let password = String(data: passwordData, encoding: String.Encoding.utf8),
            let account = existingItem[kSecAttrAccount as String] as? String
            else {
                throw KeychainError(status: errSecInternalError)
        }

        return Credentials(email: account, accestoken: password)
    }
    */
    func updateLogStatus(){
//        Model : Apple Phone 11 Pro
//        Os: IOS 14.8
        let modelName = UIDevice.modelName
        let systemVersion = UIDevice.current.systemVersion
        let device_info = "Model : \(modelName)\nOS : \(systemVersion)"
        let userId =   UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        ApiService.loginHistoryLogs(parameters: ["user_id": userId, "login_from": "1", "device_info": device_info, "device_token" : kDeviceToken, "fcm_token"  : kFCMToken, "app_version": "IOS : \(self.getAppInfo())" ]) { status, result, error in
            if status  && result != nil{
            }
        
            else if error != nil{
               
            }
            else{
              
            }
        }
      
    }
    func getAppInfo()->String {
        let dictionary = Bundle.main.infoDictionary!
        let version = dictionary["CFBundleShortVersionString"] as! String
        let build = dictionary["CFBundleVersion"] as! String
        return version + "." + build
    }
    func updateLogoutLogs(){
        switchCount = 0
            timer_switch.invalidate()
        var isBiometric = 0
        
        if UserDefaults.standard.value(forKey: kBiometricEnabled) == nil{
            isBiometric = 0
        }
        else{
            let  biometricEnabled = UserDefaults.standard.value(forKey: kBiometricEnabled) as! Bool
            if biometricEnabled {
                isBiometric = 1
            }
            else{
                isBiometric = 0
            }
        }
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        //UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
//        UserDefaults.standard.setValue(true, forKey: kLogout)
//        UserDefaults.standard.synchronize()
//        
        
        UserDefaults.standard.removeObject(forKey: "AccessToken")
        UserDefaults.standard.set(nil, forKey: kUserDetails)
        
       
        
        self.removeLocallySavedInfo()
        
        
        ApiService.logoutHistoryLogs(parameters: ["user_id": userId, "login_from": "1", "fcm_token"  : kFCMToken, "biometric_enabled" : "\(isBiometric)" ]) { status, result, error in
            if status  && result != nil{
            }
        
            else if error != nil{
               
            }
            else{
              
            }
        }
    }
    func removeLocallySavedInfo(){
        UserDefaults.standard.removeObject(forKey: "remote")
        UserDefaults.standard.removeObject(forKey: "BLUETOOTH_INFO")
        UserDefaults.standard.removeObject(forKey: "REMOTE_INFO")
        UserDefaults.standard.removeObject(forKey: "BLUETOOTH_EXPIRY")
        UserDefaults.standard.removeObject(forKey: "REMOTE_EXPIRY")
        UserDefaults.standard.removeObject(forKey: "USER_INFO")
        UserDefaults.standard.removeObject(forKey: "UNIT_INFO")
        
        guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
            // Handle error
            return
        }
        sharedDefaults.removeObject(forKey: ALLDEVICES_INFO)
        
        sharedDefaults.removeObject(forKey: "userId")
        
        WidgetCenter.shared.reloadAllTimelines()
    }
    func getThinmooAccessToken(){
       // ActivityIndicatorView.show("Loading")
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.getThinmooAccessToken(parameters: ["property":propertyId ]) { status, result, error in
        //    ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? ThinmooTokenBase){
                    
                    self.accesstoken = response.token
                    self.connectThinmooCall()
                    
                }
                
                
            }
            
        
            else if error != nil{
               
            }
            else{
              
            }
        }
    }
    
    func applicationDidBecomeActive(_ application: UIApplication){
        
        if self.isUpdateNeeded && self.isAlertShown == false{
            self.isAlertShown = true

            let alert = UIAlertController(title: "A newer version of Aerea Home is now available. Kindly update the app to the latest version before proceeding to use the app.", message: "", preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: "Update", style: .default, handler: { action in
                if let url = URL(string: "itms-apps://itunes.apple.com/app/id" + APP_ID ),
                    UIApplication.shared.canOpenURL(url){
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    self.isAlertShown = false
                }else{
                  self.isAlertShown = false
                    //Just check it on phone not simulator!
                    print("Can not open")
                }
            }))
            alert.addAction(UIAlertAction(title: "Not Now", style: .cancel, handler: { action in
                UIControl().sendAction(#selector(URLSessionTask.suspend), to: UIApplication.shared, for: nil)
                 Thread.sleep(forTimeInterval: 2.0)
              //  self.isAlertShown = false
                exit(0)
            }))
            self.window?.rootViewController?.present(alert, animated: true, completion: nil)
        }
         
    }
    
    func isUpdateAvailable(completion: @escaping (Bool?, Error?) -> Void) throws -> URLSessionDataTask {
   /*     guard let info = Bundle.main.infoDictionary,
            let currentVersion = info["CFBundleShortVersionString"] as? String,
            let identifier = info["CFBundleIdentifier"] as? String,
            let url = URL(string: "https://itunes.apple.com/lookup?bundleId=\(identifier)") else {
                throw VersionError.invalidBundleInfo
        }
        
    
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.cachePolicy = .reloadIgnoringLocalAndRemoteCacheData

        
        
        
        let configuration = URLSessionConfiguration.ephemeral
        let session = URLSession(configuration: configuration)
            let task = session.dataTask(with: request) { (data, response, error) in
            do {
                if let error = error { throw error }
                guard let data = data else { throw VersionError.invalidResponse }
                let json = try JSONSerialization.jsonObject(with: data, options: [.allowFragments]) as? [String: Any]
                guard let result = (json?["results"] as? [Any])?.first as? [String: Any], let version = result["version"] as? String else {
                    throw VersionError.invalidResponse
                }
               // completion(version != currentVersion, nil)
                completion(version > currentVersion, nil)
            } catch {
                completion(nil, error)
            }
        }
        task.resume()
        return task */
        
        guard
            let info = Bundle.main.infoDictionary,
            let currentVersion = info["CFBundleShortVersionString"] as? String,
            let url = URL(string: "\(kBaseUrl)getiosversion") else {
                throw VersionError.invalidBundleInfo
        }
    
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.cachePolicy = .reloadIgnoringLocalAndRemoteCacheData

        
        
        
        let configuration = URLSessionConfiguration.ephemeral
        let session = URLSession(configuration: configuration)
            let task = session.dataTask(with: request) { (data, response, error) in
            do {
                if let error = error { throw error }
                guard let data = data else { throw VersionError.invalidResponse }
                let json = try JSONSerialization.jsonObject(with: data, options: [.allowFragments]) as? [String: Any]
                guard let result = json?["data"]  as? [String: Any], let version = result["version_code"] as? String else {
                    throw VersionError.invalidResponse
                }
               // completion(version != currentVersion, nil)
                completion(version > currentVersion, nil)
            } catch {
                completion(nil, error)
            }
        }
        task.resume()
        return task
    }
//    func getAppstoreVersion(){
//        ApiService.get_AppstoreVersion(completion:{ status, result, error in
//        //    ActivityIndicatorView.hiding()
//            if status  && result != nil{
//                if let infoBase = (result as? AppstoreInfoModalBase){
//                    if infoBase.
//                }
//            }
//        })
//
//    }
    func showUpdateAlert(){
        self.isAlertShown = true
      //  if UserDefaults.standard.value(forKey: "UserId") != nil{
       //  UserDefaults.standard.removeObject(forKey: "UserId")
          //  UserDefaults.standard.removeObject(forKey: "AccessToken")
       // }
//        if UserDefaults.standard.value(forKey: "AccessToken") != nil{
//                    UserDefaults.standard.removeObject(forKey: "UserId")
//                   UserDefaults.standard.removeObject(forKey: "AccessToken")
//            UserDefaults.standard.setValue(false, forKey: kBiometricEnabled)
//                  }
        let alert = UIAlertController(title: "A newer version of Aerea Home is now available. Kindly update the app to the latest version before proceeding to use the app.", message: "", preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "Update", style: .default, handler: { action in
            if let url = URL(string: "itms-apps://itunes.apple.com/app/id" + APP_ID ),
                UIApplication.shared.canOpenURL(url){
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
                self.isAlertShown = false
            }else{
               self.isAlertShown = false
                //Just check it on phone not simulator!
                print("Can not open")
            }
        }))
        alert.addAction(UIAlertAction(title: "Not Now", style: .cancel, handler: { action in
            UIControl().sendAction(#selector(URLSessionTask.suspend), to: UIApplication.shared, for: nil)
        //     Thread.sleep(forTimeInterval: 2.0)
          //  self.isAlertShown = false
            exit(0)
        }))
        self.window?.rootViewController?.present(alert, animated: true, completion: nil)
    }
    //MARK: VERSION CHECK
    func doVersionCheck(){
        _ = try? isUpdateAvailable { (needsupdate, error) in
            if let error = error {
                print(error)
            } else if let update = needsupdate {
                print(update)
                self.isUpdateNeeded = needsupdate!
                if needsupdate == true{
                    print("Update needed")
                    DispatchQueue.main.async {
                        self.showUpdateAlert()
                    }
                    }
               // }
            }
        }
    }
    func minimiseApp(){
        let alert = UIAlertController(title: "Account has been deactivated", message: "", preferredStyle: UIAlertController.Style.alert)
    
        alert.addAction(UIAlertAction(title: "Ok", style: .cancel, handler: { action in
//            UIControl().sendAction(#selector(URLSessionTask.suspend), to: UIApplication.shared, for: nil)
//             Thread.sleep(forTimeInterval: 2.0)
//          //  self.isAlertShown = false
//            exit(0)
            
             UserDefaults.standard.removeObject(forKey: "UserId")
            UserDefaults.standard.removeObject(forKey: "AccessToken")
            self.updateLogoutLogs()
            self.setLogin()
            
            
        }))
        self.window?.rootViewController?.present(alert, animated: true, completion: nil)
    }
    func setHome(){
        /*if (UserDefaults.standard.object(forKey: kUserDetails) != nil){
            let decoder = JSONDecoder()
            do {
                let data = (UserDefaults.standard.object(forKey: kUserDetails) as! Data)
                let responseData = try decoder.decode(UserInfoModalBase.self, from: data)
                UserInfoModalBase.currentUser = responseData
               
            }catch let error {
                print(error)
            }
        }
        */
        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "HomeTableViewController") as! HomeTableViewController
        kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
    }
    func setInitialScreen(){
     //   UserDefaults.standard.setValue(true, forKey: "ConsentShown")
        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SigninOptionsViewController") as! SigninOptionsViewController
        kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
   
//        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
//        kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
    }
    func setMapScreen(){
     //   UserDefaults.standard.setValue(true, forKey: "ConsentShown")
        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "CountrySelectViewController") as! CountrySelectViewController
        homeVC.isFromStart = true
        kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
    }
    func setLogin(){
        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
            kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
     
//        let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SigninOptionsViewController") as! SigninOptionsViewController
//        kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
        /*
        if UserDefaults.standard.value(forKey: kBiometricEnabled) == nil{
           
            let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
            kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
      
          
        }
        else{
            let  biometricEnabled = UserDefaults.standard.value(forKey: kBiometricEnabled) as! Bool
            if biometricEnabled {
                let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "SignINWithAuthViewController") as! SignINWithAuthViewController
                kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
            }
            else{
                let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
                kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
            }
            
        }
        
      */

    }

    func convertStringToDictionary(text: String) -> [String:Any]? {
                      if let data = text.data(using: .utf8) {
                          do {
                              let json = try JSONSerialization.jsonObject(with: data, options: .allowFragments) as? [String:Any]
                              return json
                          } catch {
                              print("Something went wrong")
                          }
                      }
                      return nil
                  }
}

enum VersionError: Error {
    case invalidResponse, invalidBundleInfo
}



// Push Notificaion
extension AppDelegate {
func registerForPushNotifications() {
    if #available(iOS 10.0, *) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) {
            [weak self] (granted, error) in
            print("Permission granted: \(granted)")

            guard granted else {
                print("Please enable \"Notifications\" from App Settings.")
                self?.showPermissionAlert()
                return
            }

            self?.getNotificationSettings()
        }
    } else {
        let settings = UIUserNotificationSettings(types: [.alert, .sound, .badge], categories: nil)
        UIApplication.shared.registerUserNotificationSettings(settings)
        UIApplication.shared.registerForRemoteNotifications()
    }
}

@available(iOS 10.0, *)
func getNotificationSettings() {

    UNUserNotificationCenter.current().getNotificationSettings { (settings) in
        print("Notification settings: \(settings)")
        guard settings.authorizationStatus == .authorized else { return }
        DispatchQueue.main.async {
            let settings = UIUserNotificationSettings(types: [.alert, .sound, .badge], categories: nil)
            UIApplication.shared.registerUserNotificationSettings(settings)
            UIApplication.shared.registerForRemoteNotifications()
        }
    }
}
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {

        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print(token)
        kDeviceToken = token
        Messaging.messaging().apnsToken = deviceToken
    }
    func connectThinmooCall(){
        var topcontroller : UIViewController!
        if let topController = UIApplication.topViewController() {
            topcontroller = topController
        }
       
//        let appId = UserDefaults.standard.value(forKey: kThinmooAppId) as? String ?? ""
//        let devSn = UserDefaults.standard.value(forKey: kThinmooDeviceSn) as? String ?? ""
//        let devName = UserDefaults.standard.value(forKey: kThinmooDeviceName) as? String ?? ""
        let userId =  UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
        
//tt1
     print(self.appId)
        
        DispatchQueue.main.async{
            
            TMRTCModule.getRecentCall("", appId: self.appId, userId: Int32(userId) ?? 0, viewcontroller: topcontroller!) { result in
                
                
                print(result)
                if result == 1{
                    self.executeDoorOpening()
                }
            } onResult: { errCode, msg in
                
                print("error : \(errCode), Message : \(msg) ")
                self.displayToastMessage("Proximity error. Please use the door open function to open the door.")
                self.insertThinmooRecord(status: 0)
                // self.displayToastMessage("error : \(errCode), Message : \(msg) ")
            }
        }
        //tt1
      //  executeDoorOpening()
//        TMRTCModule.callEnterRoom("", appId: appId, userId:  Int32(userId) ?? 0, devSn: devSn, name: devName) { result in
//            print(result)
//        } onResult: { errCode, msg in
//            print("error : \(errCode), Message : \(msg) ")
//        }

        //tmrt
//        if provider != nil{
//        provider.reportCall(with: self.callUUID, endedAt: Date(), reason: .remoteEnded)
//        }
        
    }
    func insertThinmooRecord(status: Int){
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let insertDate = formatter.string(from:  Date())
       
        
        ApiService.insert_callUnitThinmooRecord(parameters: ["user_id": userId, "property_id":propertyId, "devSn": self.deviceSn,  "status": "\(status)", "call_date_time": "\(insertDate)", "action_type": 0], completion: { status, result, error in
        
        
           
         //   ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? ThinmooRecordBase){
                   //Success
                }
        }
            else if error != nil{
             //   self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    
    func executeDoorOpening(){
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
       
       
        
        ApiService.openRemoteDoor(parameters: ["user_id": userId, "property":propertyId, "devSn": self.deviceSn], completion: { status, result, error in
        
        
           
         //   ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? RemoteDoorOpenBase){
                    let msg = response.message
                    let code = response.code
                    if msg == "成功" || code == 0{
                        DispatchQueue.main.async {
                           // self.displayToastMessage("Success")
                            self.displayToastMessage("Success")
                            self.insertThinmooRecord(status: 1)
                        }
                       
                    }
                     else if code == 99999{
                         self.getThinmooAccessToken()
                        }
                        else if msg == "设备离线，操作失败"
                        {
                            
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                        else if msg == "设备离线，操作失败"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                        else if msg == "缺少accessToken参数"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                        else if msg == "Invalid token"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                        else if msg == "设备序列号不能为空"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door. Device SN not found. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                        else if msg == "设备不存在"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door. Device not found. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                        else if msg == "extCommunityId和extCommunityUuid不能同时为空"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door due to property not found. Please try again.", title: "")
                                self.insertThinmooRecord(status: 0)
                            }
                        }
                    
                    
                    
                    
                   //Success
                }
        }
            else if error != nil{
                self.insertThinmooRecord(status: 0)
               self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.insertThinmooRecord(status: 0)
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
        
        
      /*  let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let url = URL(string: "https://api-cloud.thinmoo.com/sqDoor/extapi/remoteOpenDoor")!
        var request = URLRequest(url: url)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        let parameters: [String: Any] = [
            "accessToken": self.accesstoken,
            "extCommunityUuid": self.extCommunityuuid,
            "devSn": self.deviceSn,
            "delay":"5",
            "empUuid": userId
        ]
        request.httpBody = parameters.percentEncoded()

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data,
                let response = response as? HTTPURLResponse,
                error == nil else {                                              // check for fundamental networking error
                print("error", error ?? "Unknown error")
                return
            }

            guard (200 ... 299) ~= response.statusCode else {                    // check for http errors
                print("statusCode should be 2xx, but is \(response.statusCode)")
                print("response = \(response)")
              //  self.displayToastMessage("Response: \(response)")
                return
            }

            let responseString = String(data: data, encoding: .utf8)
           // let str = "{\"code\":0,\"msg\":\"成功\",\"time\":\"50ms\",\"data\":0}"
            let jsonDict = self.convertStringToDictionary(text: responseString!)
            if jsonDict != nil{
                let msg = jsonDict!["msg"] as? String
                let code = jsonDict!["code"] as? Int
                if msg != nil && code != nil{
                if msg == "成功" || code == 0{
                    self.displayToastMessage("Success")
                }
                    else if code == 99999{
                        self.getThinmooAccessToken()
                    }
                    
                    else if msg == "设备离线，操作失败"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                        }
                    }
                    else if msg == "设备离线，操作失败"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                        }
                    }
                    else if msg == "缺少accessToken参数"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                        }
                    }
                    else if msg == "Invalid token"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                        }
                    }
                    else if msg == "设备序列号不能为空"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door. Device SN not found. Please try again.", title: "")
                        }
                    }
                    else if msg == "设备不存在"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door. Device not found. Please try again.", title: "")
                        }
                    }
                    else if msg == "extCommunityId和extCommunityUuid不能同时为空"
                    {
                        DispatchQueue.main.async{
                            self.displayErrorAlert(alertStr: "Unable to open the door due to property not found. Please try again.", title: "")
                        }
                    }
                    
                    
                }
            }
           // self.displayToastMessage("Response: \(responseString!)")
          
            print("responseString = \(responseString)")
        }

        task.resume()*/
//    var request = URLRequest(url: url)
//    request.httpMethod = "POST"
//    request.cachePolicy = .reloadIgnoringLocalAndRemoteCacheData
//
//
//
//
//    let configuration = URLSessionConfiguration.ephemeral
//    let session = URLSession(configuration: configuration)
//        let task = session.dataTask(with: request) { (data, response, error) in
//        do {
//            if let error = error { throw error }
//            guard let data = data else { return }
//            let json = try JSONSerialization.jsonObject(with: data, options: [.allowFragments]) as? [String: Any]
//            guard let result = json?["data"]  as? [String: Any], let version = result["version_code"] as? String else {
//               return
//            }
//           // completion(version != currentVersion, nil)
//
//        } catch {
//           print(error)
//        }
//    }
//    task.resume()
    }
    func displayErrorAlert(alertStr : String , title : String) {
        if let topController = UIApplication.topViewController() {
            let alert = UIAlertController(title: title, message: alertStr, preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil))
            topController.present(alert, animated: true, completion: nil)
        }
        
    }
    
func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
    print("Failed to register: \(error)")
}
    //MARK: WIDGET REDIRECTION ******************************
//    func application(_ application: UIApplication, open url: URL, sourceApplication: String?, annotation: Any) -> Bool {
//        
//    }
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        print("Received URL: \(url.absoluteString)")
        if url.scheme == "aereahome"{
            if url.host == "details"{
            guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
                  let id = components.queryItems?.first(where: { $0.name == "id" })?.value else {
                return false
            }
            // Open the correct screen based on the ID
            let isBluetooth = id == "Bluetooth"
                if UserDefaults.standard.value(forKey: "AccessToken") != nil{
                    kAccessToken = UserDefaults.standard.value(forKey: "AccessToken") as! String
                    let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
                    deviceTVC.isBluetooth = isBluetooth
                    
                    var topController : UIViewController!
                    if let topcontroller = UIApplication.topViewController() {
                        topController = topcontroller
                    }
                    if topController is ThinmooDeviceListTableViewController{
                        (topController as! ThinmooDeviceListTableViewController).refreshData(isBluetooth: isBluetooth)
                    }
                    else{
                        if topController.navigationController != nil{
                            topController.navigationController?.pushViewController(deviceTVC, animated: true)
                        }
                    }
                }
                
                
                
            }
            
            else if url.host == "openDoors"{
           
                if UserDefaults.standard.value(forKey: "AccessToken") != nil{
                    kAccessToken = UserDefaults.standard.value(forKey: "AccessToken") as! String
                    
                    let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "Options_OpenDoorTableViewController") as! Options_OpenDoorTableViewController
                   
                    
                    var topController : UIViewController!
                    if let topcontroller = UIApplication.topViewController() {
                        topController = topcontroller
                    }
                    if topController is Options_OpenDoorTableViewController{
                        
                    }
                    else{
                        if topController.navigationController != nil{
                            topController.navigationController?.pushViewController(deviceTVC, animated: true)
                        }
                    }
                }
                
                
                
            }
            else if url.host == "bluetooth"{
                guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
                      let devSn = components.queryItems?.first(where: { $0.name == "devSn" })?.value,
                      let devMac = components.queryItems?.first(where: { $0.name == "devMac" })?.value,
                      let appEkey = components.queryItems?.first(where: { $0.name == "appEkey" })?.value,
                      let deviceModelValue = components.queryItems?.first(where: { $0.name == "deviceModelValue" })?.value
                else {
                    return false
                }
                if UserDefaults.standard.value(forKey: "AccessToken") != nil{
                    kAccessToken = UserDefaults.standard.value(forKey: "AccessToken") as! String
                    let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
                    deviceTVC.isBluetooth = true
                    
                    deviceTVC.devSn = devSn
                    deviceTVC.devMac = devMac
                    deviceTVC.appEkey = appEkey
                    deviceTVC.deviceModelValue = deviceModelValue
                    deviceTVC.isToOpenDoor = true
                    
                    var topController : UIViewController!
                    if let topcontroller = UIApplication.topViewController() {
                        topController = topcontroller
                    }
                    if topController is ThinmooDeviceListTableViewController{
                        (topController as! ThinmooDeviceListTableViewController).refreshData(isBluetooth: true)
                    }
                    else{
                        if topController.navigationController != nil{
                            topController.navigationController?.pushViewController(deviceTVC, animated: true)
                        }
                    }
                }
                
                
            }
            else if url.host == "remote"{
                guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
                      let devSn = components.queryItems?.first(where: { $0.name == "devSn" })?.value
                else {
                    return false
                }
                if UserDefaults.standard.value(forKey: "AccessToken") != nil{
                    kAccessToken = UserDefaults.standard.value(forKey: "AccessToken") as! String
                    let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
                    deviceTVC.isBluetooth = false
                    
                    deviceTVC.devSn = devSn
                   
                    deviceTVC.isToOpenDoor = true
                    
                    var topController : UIViewController!
                    if let topcontroller = UIApplication.topViewController() {
                        topController = topcontroller
                    }
                    if topController is ThinmooDeviceListTableViewController{
                        (topController as! ThinmooDeviceListTableViewController).refreshData(isBluetooth: false)
                    }
                    else{
                        if topController.navigationController != nil{
                            topController.navigationController?.pushViewController(deviceTVC, animated: true)
                        }
                    }
                }
                
            }
            else{
                
            }
            
        }
        
        return true
    }
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
       // print("didReceiveRemoteNotification \(userInfo)")
        
       
        let aps = userInfo["aps"] as? [String: Any]
        let alert = aps?["alert"] as? [String: String]
        let title = alert?["title"] ?? ""
        let body = alert?["body"] ?? ""
        print("title   \(title)")
        print("body   \(body)")
        if title.lowercased() == "Call Notification".lowercased() || body.lowercased().contains("Call Notification".lowercased()){
            var unitId = ""
            if let id = userInfo["unitId"]{
                unitId = id as! String
            }
            var currentunit = ""
            var switch_id = ""
            if UserDefaults.standard.value(forKey: "UnitId") != nil{
                currentunit =  UserDefaults.standard.value(forKey: "UnitId")as? String ?? "0"
            }
            let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
            ApiService.get_SwitchId(parameters: ["user":userId, "unit_id": unitId], completion: { status, result, error in
                if status  && result != nil{
                     if let response = (result as? GetSwitchIdBase){
                         switch_id = "\(response.data.switch_id ?? 0)"
                         if "\(unitId)" == currentunit || "\(unitId)" == ""{
                            
                             self.connectThinmooCall()
                         }
                         else{
                             self.connectThinmooCall()
                             let userId = UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
                             ApiService.switch_Unit(parameters: ["user":userId, "id": switch_id], completion: { status, result, error in
                                 if status  && result != nil{
                                     
                                     self.getUnitListForUser(needNavigation: false)
                                     self.updateLogStatus()
                                     
                                 }
                                 else if error != nil{
                                 }
                                 else{
                                 }
                             })
                         }
                    }
                    else{
                        self.connectThinmooCall()
                    }
            }
                else if error != nil{
                    self.connectThinmooCall()
                }
                else{
                    self.connectThinmooCall()
                }
            })
           
        }
        else{
            if UserDefaults.standard.value(forKey: "UserId") != nil{
                if let topController = UIApplication.topViewController() {
                    var unit = ""
                    var currentunit = ""
                    var switch_id = ""
                    var type = ""
                    if UserDefaults.standard.value(forKey: "UnitId") != nil{
                        currentunit =  UserDefaults.standard.value(forKey: "UnitId")as? String ?? "0"
                    }
                    let additional = userInfo["gcm.notification.additional"] as? String
                    let switchid = userInfo["switch_id"] as? String ?? ""
                    let unitno = userInfo["unit_no"] as? String  ?? ""
                    let typestr = userInfo["type"] as? String ?? ""

                    if additional != nil{
                        let jsonDict = self.convertStringToDictionary(text: additional!)
                        if jsonDict != nil{
                            if jsonDict!["unit_no"] != nil{
                                unit =  "\(jsonDict!["unit_no"]  as! Int)"
                                switch_id =  "\(jsonDict!["switch_id"]  as! Int)"
                            }
                            if jsonDict!["type"] != nil{
                                type =  "\(jsonDict!["type"]  as! String)"
                            }
                        }
                    }
                    else{
                        unit = unitno
                        switch_id = switchid
                        type = typestr
                    }
                    if type == "New Release"{
                        self.openAppStore()
                    }
                    else{
                        if unit == currentunit || unit == ""{
                            let maintenanceVC = kStoryBoardMain.instantiateViewController(withIdentifier: "NotificationsTableViewController") as! NotificationsTableViewController
                            if topController.navigationController != nil{
                                topController.navigationController?.pushViewController(maintenanceVC, animated: false)
                            }
                        }
                        else{
                            let userId = UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
                            ApiService.switch_Unit(parameters: ["user":userId, "id": switch_id], completion: { status, result, error in
                                if status  && result != nil{
                                    
                                    self.getUnitListForUser(needNavigation: true)
                                    self.updateLogStatus()
                                    
                                }
                                else if error != nil{
                                }
                                else{
                                }
                            })
                        }
                    }
                }
            }
            else{
                var type = ""
                let additional = userInfo["gcm.notification.additional"] as? String
                let switchid = userInfo["switch_id"] as? String ?? ""
                let unitno = userInfo["unit_no"] as? String  ?? ""
                let typestr = userInfo["type"] as? String ?? ""

                if additional != nil{
                    let jsonDict = self.convertStringToDictionary(text: additional!)
                    if jsonDict != nil{
                        
                        if jsonDict!["type"] != nil{
                            type =  "\(jsonDict!["type"]  as! String)"
                        }
                    }
                }
                else{
                   
                    type = typestr
                }
                if type == "New Release"{
                    if let url = URL(string: "itms-apps://itunes.apple.com/app/id" + APP_ID ),
                       UIApplication.shared.canOpenURL(url){
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                        
                        
                        
                    }
                }
            }
        }
        
      //  connectThinmooCall()
        
        //let jsonDict = self.convertStringToDictionary(text: "\(userInfo["content"] as! String)")
        let msg =  userInfo["body"] as? String
      //  self.incomingCall()
        if msg != nil{
                  //  print(jsonDict)
           
        }
        
          
    }


func showPermissionAlert() {
    let alert = UIAlertController(title: "WARNING", message: "Please enable access to Notifications in the Settings app.", preferredStyle: .alert)

    let settingsAction = UIAlertAction(title: "Settings", style: .default) {[weak self] (alertAction) in
        self?.gotoAppSettings()
    }

    let cancelAction = UIAlertAction(title: "Cancel", style: .default, handler: nil)

    alert.addAction(settingsAction)
    alert.addAction(cancelAction)

    DispatchQueue.main.async {
        self.window?.rootViewController?.present(alert, animated: true, completion: nil)
    }
}

private func gotoAppSettings() {

    guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
        return
    }

    if UIApplication.shared.canOpenURL(settingsUrl) {
        UIApplication.shared.openURL(settingsUrl)
    }
}
}

extension AppDelegate : MessagingDelegate{
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
      print("Firebase registration token: \(String(describing: fcmToken))")
        kFCMToken =  fcmToken ?? ""
      let dataDict: [String: String] = ["token": fcmToken ?? ""]
      NotificationCenter.default.post(
        name: Notification.Name("FCMToken"),
        object: nil,
        userInfo: dataDict
      )
        updateLogStatus()
    }

}
@available(iOS 10, *)
extension AppDelegate : UNUserNotificationCenterDelegate {
    
    // Receive displayed notifications for iOS 10 devices.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("Handle push from foreground")
       // self.incomingCall()
         // custom code to handle push while app is in the foreground
         print("\(notification.request.content.userInfo)")
        completionHandler(UNNotificationPresentationOptions.banner)
         extCommunityuuid = "0"
         accesstoken = ""
         deviceSn = "0"
         appId = ""
        if let communityuuid = notification.request.content.userInfo["extCommunityuuid"]{
            extCommunityuuid = communityuuid as! String
        }
        if let token = notification.request.content.userInfo["accessToken"]{
            accesstoken = token as! String
        }
        if let sn = notification.request.content.userInfo["devSn"]{
            deviceSn = sn as! String
        }
        if let id = notification.request.content.userInfo["appId"]{
            appId = id as! String
        }
        let userInfo = notification.request.content.userInfo
        let aps = userInfo["aps"] as? [String: Any]
        let alert = aps?["alert"] as? [String: String]
      
        
        //App opened
        
        let title = alert?["title"] ?? ""
        let body = alert?["body"] ?? ""
        print("title   \(title)")
        print("body   \(body)")
        if title.lowercased() == "Call Notification".lowercased() || body.lowercased().contains("Call Notification".lowercased()){
            var unitId = ""
            if let id = notification.request.content.userInfo["unitId"]{
                unitId = id as! String
            }
            var currentunit = ""
            var switch_id = ""
            if UserDefaults.standard.value(forKey: "UnitId") != nil{
                currentunit =  UserDefaults.standard.value(forKey: "UnitId")as? String ?? "0"
            }
            let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
            ApiService.get_SwitchId(parameters: ["user":userId, "unit_id": unitId], completion: { status, result, error in
                if status  && result != nil{
                     if let response = (result as? GetSwitchIdBase){
                         switch_id = "\(response.data.switch_id ?? 0)"
                         if "\(unitId)" == currentunit || "\(unitId)" == ""{
                             self.connectThinmooCall()
                         }
                         else{
                             self.connectThinmooCall()
                             let userId = UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
                             ApiService.switch_Unit(parameters: ["user":userId, "id": switch_id], completion: { status, result, error in
                                 if status  && result != nil{
                                     
                                     self.getUnitListForUser(needNavigation: false)
                                     self.updateLogStatus()
                                     
                                 }
                                 else if error != nil{
                                 }
                                 else{
                                 }
                             })
                         }
                    }
                    else{
                        self.connectThinmooCall()
                    }
            }
                else if error != nil{
                    self.connectThinmooCall()
                }
                else{
                    self.connectThinmooCall()
                }
            })
           
        }
        else{
            if UserDefaults.standard.value(forKey: "UserId") != nil{
                if let topController = UIApplication.topViewController() {
                    var unit = ""
                    var currentunit = ""
                    var switch_id = ""
                    var type = ""
                    if UserDefaults.standard.value(forKey: "UnitId") != nil{
                        currentunit =  UserDefaults.standard.value(forKey: "UnitId")as? String ?? "0"
                    }
                    let additional = userInfo["gcm.notification.additional"] as? String
                    let switchid = userInfo["switch_id"] as? String ?? ""
                    let unitno = userInfo["unit_no"] as? String  ?? ""
                    let typestr = userInfo["type"] as? String ?? ""

                    if additional != nil{
                        let jsonDict = self.convertStringToDictionary(text: additional!)
                        if jsonDict != nil{
                            if jsonDict!["unit_no"] != nil{
                                unit =  "\(jsonDict!["unit_no"]  as! Int)"
                                switch_id =  "\(jsonDict!["switch_id"]  as! Int)"
                            }
                            if jsonDict!["type"] != nil{
                                type =  "\(jsonDict!["type"]  as! String)"
                            }
                        }
                    }
                    else{
                        unit = unitno
                        switch_id = switchid
                        type = typestr
                    }
                    if type == "New Release"{
                        self.openAppStore()
                    }
                    else{
                        if unit == currentunit || unit == "" {
                            if type != "firbasechat"{
                                let maintenanceVC = kStoryBoardMain.instantiateViewController(withIdentifier: "NotificationsTableViewController") as! NotificationsTableViewController
                                if topController.navigationController != nil{
                                    topController.navigationController?.pushViewController(maintenanceVC, animated: false)
                                }
                            }
                        }
                        else{
                            let userId = UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
                            ApiService.switch_Unit(parameters: ["user":userId, "id": switch_id], completion: { status, result, error in
                                if status  && result != nil{
                                    
                                    self.getUnitListForUser(needNavigation: true)
                                    self.updateLogStatus()
                                    
                                }
                                else if error != nil{
                                }
                                else{
                                }
                            })
                        }
                    }
                    
                }
            }
            else{
                var type = ""
                let additional = userInfo["gcm.notification.additional"] as? String
                let switchid = userInfo["switch_id"] as? String ?? ""
                let unitno = userInfo["unit_no"] as? String  ?? ""
                let typestr = userInfo["type"] as? String ?? ""

                if additional != nil{
                    let jsonDict = self.convertStringToDictionary(text: additional!)
                    if jsonDict != nil{
                        
                        if jsonDict!["type"] != nil{
                            type =  "\(jsonDict!["type"]  as! String)"
                        }
                    }
                }
                else{
                   
                    type = typestr
                }
                if type == "New Release"{
                    if let url = URL(string: "itms-apps://itunes.apple.com/app/id" + APP_ID ),
                       UIApplication.shared.canOpenURL(url){
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                        
                        
                        
                    }
                }
            }
        }
        
    }
    func getUnitListForUser(needNavigation: Bool){
        
        let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        ApiService.get_UnitList(parameters: ["user":userId], completion: { status, result, error in
            if status  && result != nil{
                 if let response = (result as? UnitListBase){
                     kArrayUnits = response.data.sorted(by: { $0.property < $1.property})
                     kCurrentUnit = response.currentUnit
                     kCurrentUnitId = "\(response.currentUnit.unit_id)"
                     kCurrentUnit_Id = "\(response.currentUnit.unit_id)"
                     kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                     UserDefaults.standard.setValue("\(response.currentUnit.unit_id)", forKey: "UnitId")
                     UserDefaults.standard.synchronize()
                   
                     self.getUserInfo(needNavigation: needNavigation)
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func openAppStore(){
        var userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        if userId == "0"{
            userId = "\(UserInfoModalBase.currentUser?.data.user.id ?? 0)"
        }
        ApiService.get_User_With(userId:"\(userId)" , completion: { status, result, error in
            if status  && result != nil{
                if let userBase = (result as? UserInfoModalBase){
                    if userBase.response == 1{
                        UserInfoModalBase.currentUser = userBase
                        UserDefaults.standard.setValue("\(userBase.data.property.id! )", forKey: kPropertyId)
                        UserDefaults.standard.synchronize()
                        UserDefaults.standard.setValue(userBase.data.thinmoo_appId, forKey: kThinmooAppId)
                        UserDefaults.standard.synchronize()
                        
                        var array_Permissions = [PermissionModal]()
                        let permissionarray = UserInfoModalBase.currentUser?.data.permissions
                        var array_Modules = [ModulesModal]()
                        
                        if permissionarray != nil{
                            for obj in permissionarray!{
                                if obj.view == 1 && obj.module_id != "4"{
                                    if array_allowedModulesBottomMenu.contains(obj.module_id){
                                        array_Permissions.append(obj)
                                    }
                                    
                                    
                                }
                            }
                            
                            //self.array_Permissions = permissionarray!
                            if UserInfoModalBase.currentUser?.data.modules != nil{
                                array_Modules = (UserInfoModalBase.currentUser?.data.modules)!
                            }
                            global_array_Modules =  array_Modules
                            global_array_Permissions = array_Permissions
                        }
                        
                        
                        if let url = URL(string: "itms-apps://itunes.apple.com/app/id" + APP_ID ),
                           UIApplication.shared.canOpenURL(url){
                            UIApplication.shared.open(url, options: [:], completionHandler: nil)
                            
                            
                            
                        }
                        
                    }
                }
                else if error != nil{
                    // self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
                }
                else{
                    // self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
                }
                
            }
        })
    }
                                 
    func getUserInfo(needNavigation: Bool){
       // ActivityIndicatorView.show("Loading")
        var userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        if userId == "0"{
            userId = "\(UserInfoModalBase.currentUser?.data.user.id ?? 0)"
        }
        ApiService.get_User_With(userId:"\(userId)" , completion: { status, result, error in
       //     ActivityIndicatorView.hiding()
           
          
            if status  && result != nil{
                if let userBase = (result as? UserInfoModalBase){
                    if userBase.response == 1{
                        UserInfoModalBase.currentUser = userBase
                        UserDefaults.standard.setValue("\(userBase.data.property.id! )", forKey: kPropertyId)
                        UserDefaults.standard.synchronize()
                        UserDefaults.standard.setValue(userBase.data.thinmoo_appId, forKey: kThinmooAppId)
                        UserDefaults.standard.synchronize()
                  
                        var array_Permissions = [PermissionModal]()
                        let permissionarray = UserInfoModalBase.currentUser?.data.permissions
                        var array_Modules = [ModulesModal]()
                        
                        if permissionarray != nil{
                            for obj in permissionarray!{
                                if obj.view == 1 && obj.module_id != "4"{
                                    if array_allowedModulesBottomMenu.contains(obj.module_id){
                                        array_Permissions.append(obj)
                                    }
                                    
                                    
                                }
                            }
                            
                            //self.array_Permissions = permissionarray!
                            if UserInfoModalBase.currentUser?.data.modules != nil{
                                array_Modules = (UserInfoModalBase.currentUser?.data.modules)!
                            }
                            global_array_Modules =  array_Modules
                            global_array_Permissions = array_Permissions
                        }
                       
                        if needNavigation{
                            if let topController = UIApplication.topViewController() {
                                let maintenanceVC = kStoryBoardMain.instantiateViewController(withIdentifier: "NotificationsTableViewController") as! NotificationsTableViewController
                                if topController.navigationController != nil{
                                    topController.navigationController?.pushViewController(maintenanceVC, animated: false)
                                }
                            }
                            
                        }
                         
                        
                       
                    }
                   
                }
        }
            else if error != nil{
               // self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
               // self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        
        })
          
    }
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
      //  let userInfo = response.notification.request.content.userInfo
       // self.incomingCall()
       
        print("Handle push from background or closed")
            // if you set a member variable in didReceiveRemoteNotification, you  will know if this is from closed or background
        print("\(response.notification.request.content.userInfo)")
        extCommunityuuid = "0"
        accesstoken = ""
        deviceSn = "0"
        appId = ""
       if let communityuuid = response.notification.request.content.userInfo["extCommunityuuid"]{
           extCommunityuuid = communityuuid as! String
       }
       if let token = response.notification.request.content.userInfo["accessToken"]{
           accesstoken = token as! String
       }
       if let sn = response.notification.request.content.userInfo["devSn"]{
           deviceSn = sn as! String
       }
       if let id = response.notification.request.content.userInfo["appId"]{
           appId = id as! String
       }
            print("\(response.notification.request.content.userInfo)")
        let userInfo = response.notification.request.content.userInfo
        let aps = userInfo["aps"] as? [String: Any]
        let alert = aps?["alert"] as? [String: String]
        let title = alert?["title"] ?? ""
        let body = alert?["body"] ?? ""
        print("title   \(title)")
        print("body   \(body)")
        if title.lowercased() == "Call Notification".lowercased() || body.lowercased().contains("Call Notification".lowercased()){
            var unitId = ""
            if let id = userInfo["unitId"]{
                unitId = id as! String
            }
            var currentunit = ""
            var switch_id = ""
            if UserDefaults.standard.value(forKey: "UnitId") != nil{
                currentunit =  UserDefaults.standard.value(forKey: "UnitId")as? String ?? "0"
            }
            let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
            ApiService.get_SwitchId(parameters: ["user":userId, "unit_id": unitId], completion: { status, result, error in
                if status  && result != nil{
                    if let response = (result as? GetSwitchIdBase){
                        if response.data != nil{
                        switch_id = "\(response.data.switch_id ?? 0)"
                        if "\(unitId)" == currentunit || "\(unitId)" == ""{
                            self.connectThinmooCall()
                        }
                        else{
                            self.connectThinmooCall()
                            let userId = UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
                            ApiService.switch_Unit(parameters: ["user":userId, "id": switch_id], completion: { status, result, error in
                                if status  && result != nil{
                                    
                                    self.getUnitListForUser(needNavigation: false)
                                    self.updateLogStatus()
                                    
                                }
                                else if error != nil{
                                }
                                else{
                                }
                            })
                        }
                    }
                        else{
                            self.connectThinmooCall()
                        }
                    }
                    else{
                        self.connectThinmooCall()
                    }
            }
                else if error != nil{
                    self.connectThinmooCall()
                }
                else{
                    self.connectThinmooCall()
                }
            })
           
        }
        else{
            if UserDefaults.standard.value(forKey: "UserId") != nil{
                let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "HomeTableViewController") as! HomeTableViewController
                
                kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
                var userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
                if userId == "0"{
                    userId = "\(UserInfoModalBase.currentUser?.data.user.id ?? 0)"
                }
                ApiService.get_User_With(userId:"\(userId)" , completion: { status, result, error in
                    if status  && result != nil{
                        if let userBase = (result as? UserInfoModalBase){
                            if userBase.response == 1{
                                UserInfoModalBase.currentUser = userBase
                                UserDefaults.standard.setValue("\(userBase.data.property.id! )", forKey: kPropertyId)
                                UserDefaults.standard.synchronize()
                                UserDefaults.standard.setValue(userBase.data.thinmoo_appId, forKey: kThinmooAppId)
                                UserDefaults.standard.synchronize()
                          
                                var array_Permissions = [PermissionModal]()
                                let permissionarray = UserInfoModalBase.currentUser?.data.permissions
                                var array_Modules = [ModulesModal]()
                                
                                if permissionarray != nil{
                                    for obj in permissionarray!{
                                        if obj.view == 1 && obj.module_id != "4"{
                                            if array_allowedModulesBottomMenu.contains(obj.module_id){
                                                array_Permissions.append(obj)
                                            }
                                            
                                            
                                        }
                                    }
                                    
                                    //self.array_Permissions = permissionarray!
                                    if UserInfoModalBase.currentUser?.data.modules != nil{
                                        array_Modules = (UserInfoModalBase.currentUser?.data.modules)!
                                    }
                                    global_array_Modules =  array_Modules
                                    global_array_Permissions = array_Permissions
                                }
                               
                                if let topController = UIApplication.topViewController() {
                                    var unit = ""
                                    var currentunit = ""
                                    var switch_id = ""
                                    var type = ""
                                    if UserDefaults.standard.value(forKey: "UnitId") != nil{
                                        currentunit =  UserDefaults.standard.value(forKey: "UnitId")as? String ?? "0"
                                    }
                                    let additional = userInfo["gcm.notification.additional"] as? String
                                    let switchid = userInfo["switch_id"] as? String ?? ""
                                    let unitno = userInfo["unit_no"] as? String  ?? ""
                                    let typestr = userInfo["type"] as? String ?? ""

                                    if additional != nil{
                                        let jsonDict = self.convertStringToDictionary(text: additional!)
                                        if jsonDict != nil{
                                            if jsonDict!["unit_no"] != nil{
                                                unit =  "\(jsonDict!["unit_no"]  as! Int)"
                                                switch_id =  "\(jsonDict!["switch_id"]  as! Int)"
                                            }
                                            if jsonDict!["type"] != nil{
                                                type =  "\(jsonDict!["type"]  as! String)"
                                            }
                                        }
                                    }
                                    else{
                                        unit = unitno
                                        switch_id = switchid
                                        type = typestr
                                    }
                                    if type == "New Release"{
                                        self.openAppStore()
                                    }
                                    else{
                                        if unit == currentunit || unit == ""{
                                            let maintenanceVC = kStoryBoardMain.instantiateViewController(withIdentifier: "NotificationsTableViewController") as! NotificationsTableViewController
                                            if topController.navigationController != nil{
                                                topController.navigationController?.pushViewController(maintenanceVC, animated: false)
                                            }
                                        }
                                        else{
                                            
                                            let userId = UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
                                            ApiService.switch_Unit(parameters: ["user":userId, "id": switch_id], completion: { status, result, error in
                                                
                                                if status  && result != nil{
                                                    
                                                    self.getUnitListForUser(needNavigation: true)
                                                    self.updateLogStatus()
                                                    
                                                }
                                                else if error != nil{
                                                }
                                                else{
                                                }
                                            })
                                        }
                                    }
                                    
                                }
                                 
                                
                               
                            }
                           
                        }
                }
                    else if error != nil{
                       // self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
                    }
                    else{
                       // self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
                    }
                
                })
              
            }
            else{
                var type = ""
                let additional = userInfo["gcm.notification.additional"] as? String
                let switchid = userInfo["switch_id"] as? String ?? ""
                let unitno = userInfo["unit_no"] as? String  ?? ""
                let typestr = userInfo["type"] as? String ?? ""

                
                if additional != nil{
                    let jsonDict = self.convertStringToDictionary(text: additional!)
                    if jsonDict != nil{
                        
                        if jsonDict!["type"] != nil{
                            type =  "\(jsonDict!["type"]  as! String)"
                        }
                    }
                }
                else{
                    
                    type = typestr
                }
                if type == "New Release"{
                    if let url = URL(string: "itms-apps://itunes.apple.com/app/id" + APP_ID ),
                       UIApplication.shared.canOpenURL(url){
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                        
                        
                        
                    }
                }
            }
        }
        completionHandler()
       
    }
    func displayToastMessage(_ message : String) {
        DispatchQueue.main.async {
        
        let toastView = UILabel()
        toastView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        toastView.textColor = UIColor.white
        toastView.textAlignment = .center
        toastView.font = UIFont.systemFont(ofSize: 14)
        toastView.layer.cornerRadius = 25
        toastView.layer.masksToBounds = true
        toastView.text = message
        toastView.numberOfLines = 0
        toastView.alpha = 0
        toastView.translatesAutoresizingMaskIntoConstraints = false
        
        let window = UIApplication.shared.delegate?.window!
        window?.addSubview(toastView)
        
        let horizontalCenterContraint: NSLayoutConstraint = NSLayoutConstraint(item: toastView, attribute: .centerX, relatedBy: .equal, toItem: window, attribute: .centerX, multiplier: 1, constant: 0)
        
        let widthContraint: NSLayoutConstraint = NSLayoutConstraint(item: toastView, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .width, multiplier: 1, constant: 275)
        
        let verticalContraint: [NSLayoutConstraint] = NSLayoutConstraint.constraints(withVisualFormat: "V:|-(>=200)-[loginView(==50)]-68-|", options: [.alignAllCenterX, .alignAllCenterY], metrics: nil, views: ["loginView": toastView])
        
        NSLayoutConstraint.activate([horizontalCenterContraint, widthContraint])
        NSLayoutConstraint.activate(verticalContraint)
        
        UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseIn, animations: {
            toastView.alpha = 1
        }, completion: nil)
        
        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + Double((Int64)(2 * NSEC_PER_SEC)) / Double(NSEC_PER_SEC), execute: {
            UIView.animate(withDuration: 0.5, delay: 0, options: .curveEaseIn, animations: {
                toastView.alpha = 0
            }, completion: { finished in
                toastView.removeFromSuperview()
            })
        })
    }
    }
    
}


extension Dictionary {
    func percentEncoded() -> Data? {
        return map { key, value in
            let escapedKey = "\(key)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            let escapedValue = "\(value)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            return escapedKey + "=" + escapedValue
        }
        .joined(separator: "&")
        .data(using: .utf8)
    }
}

extension CharacterSet {
    static let urlQueryValueAllowed: CharacterSet = {
        let generalDelimitersToEncode = ":#[]@" // does not include "?" or "/" due to RFC 3986 - Section 3.4
        let subDelimitersToEncode = "!$&'()*+,;="

        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "\(generalDelimitersToEncode)\(subDelimitersToEncode)")
        return allowed
    }()
}
