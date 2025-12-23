//
//  OTPViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 05/08/21.
//

import UIKit
//import LocalAuthentication
class OTPViewController: BaseViewController {
    //Outlets
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var txt_Otp: UITextField!
    var userEmail: String!
    var authtoken = ""
    var userId: Int!
    var isToSetPassword: Bool!
   let faceIdAuth = BiometricIDAuth()
    override func viewDidLoad() {
        super.viewDidLoad()
       
        // Do any additional setup after loading the view.
        if #available(iOS 12.0, *) {
            txt_Otp.textContentType = .oneTimeCode
           }
    }
    //MARK: UIButton Action
    @IBAction func actionResend(_ sender: Any?){
        self.resendOTP()
    }
    @IBAction func actionVerify(_ sender: Any?){
       // kAppDelegate.setHome()
        self.view.endEditing(true)
        if txt_Otp.text!.count > 0 {
            
           
            
            self.verifyOTP()
          
            
        }
        else{
            displayErrorAlert(alertStr: "Please enter the otp send to your email", title: "")
        }
    }
    //MARK: ******  PARSING *********
    func verifyOTP(){
        ActivityIndicatorView.show("Loading")
        let params =  ["email":userEmail!,"verificationcode":txt_Otp.text!, "auth_token": self.authtoken]
        //self.isToSetPassword ? ["email":userEmail!,"verificationcode":txt_Otp.text!] : ["email":userEmail!,"verificationcode":txt_Otp.text!, "auth_token": self.authtoken]
        ApiService.verify_otp(parameters: params as [String : Any]) { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let otpBase = (result as? OTPValidateModal){
                    if otpBase.response == 1{
                        if self.isToSetPassword  == false{
                            /*kAccessToken = otpBase.access_token
                           // UserDefaults.standard.setValue("\(self.userId!)", forKey: "UserId")
                          //  UserDefaults.standard.synchronize()*/
                            kAccessToken = otpBase.access_token
                            UserDefaults.standard.setValue("\(self.userId!)", forKey: "UserId")
                            UserDefaults.standard.setValue("\(self.userEmail!)", forKey: "UserEmail")
                            UserDefaults.standard.setValue("\(kAccessToken)", forKey: "AccessToken")
                            UserDefaults.standard.synchronize()
                            kAppDelegate.updateLogStatus()
                            kAppDelegate.setHome()
                            
                           //rrr self.checkBiometricauthentication(userId: "\(self.userId!)")
                           
                        }
                        else{
                            let signinVC = self.storyboard?.instantiateViewController(identifier: "SetPasswordViewController") as! SetPasswordViewController
                                signinVC.email = self.userEmail
                                signinVC.accessToken = otpBase.access_token
                              self.navigationController?.pushViewController(signinVC, animated: true)
                        }
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: otpBase.message)
                    }
                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
    }
    func resendOTP(){
        ActivityIndicatorView.show("Loading")
        ApiService.resendOtp_User(parameters: ["email": userEmail!]) { (status, result, error) in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let otpBase = (result as? VerifyEmailModal){
                    if otpBase.response == 1{
                        self.displayErrorAlert(alertStr: "", title: otpBase.message)
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: otpBase.message)
                    }
                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
    }
    
 /*   func deleteFaceId(){
        do {
            try deleteCredentials(server: server)
          
            self.addCredentials()
        } catch {
            if let error = error as? KeychainError {
               
          
            }
        }
    }
    */
   
    func checkBiometricauthentication(userId: String){
       
            let faceEnabled = self.faceIdAuth.canEvaluatePolicy()
            if faceEnabled {
                self.faceIdAuth.authenticateUser() { [weak self] message in
                  if let message = message {
                    // if the completion is not nil show an alert
                      DispatchQueue.main.async {
                          self?.displayToastMessage(message)
                          
                        UserDefaults.standard.setValue(userId, forKey: "UserId")
                        UserDefaults.standard.setValue("\(kAccessToken)", forKey: "AccessToken")
                        UserDefaults.standard.synchronize()
                        kAppDelegate.updateLogStatus()
                        kAppDelegate.setHome()
                      }
                    
                     
                    
                  } else {
                      UserDefaults.standard.setValue(true, forKey: kBiometricEnabled)
                      UserDefaults.standard.synchronize()
                      UserDefaults.standard.setValue("\(kAccessToken)", forKey: "AccessToken")
                    UserDefaults.standard.synchronize()
                    kAppDelegate.updateLogStatus()
                    kAppDelegate.setHome()
                      
                     // self?.checkdataExists()
                  }
                }
                
            }
            else{
                self.displayToastMessage("Face Id disabled. Please enable it in settings.")
                UserDefaults.standard.setValue(false, forKey: kBiometricEnabled)
                UserDefaults.standard.setValue(userId, forKey: "UserId")
                UserDefaults.standard.setValue("\(kAccessToken)", forKey: "AccessToken")
                UserDefaults.standard.synchronize()
                kAppDelegate.updateLogStatus()
                kAppDelegate.setHome()
            }
        
        
        
        
        
      
        
    }
    
  /*  func checkdataExists(){
        do {
            let credentials = try readCredentials(server: server)
            self.deleteFaceId()
            
        } catch {
            self.addCredentials()
        }
        
    }
    func addCredentials(){
        let credentials = Credentials(email: self.userEmail, accestoken: kAccessToken)

        do {
            try addCredentials(credentials, server: server)
            UserDefaults.standard.setValue(true, forKey: kBiometricEnabled)
            UserDefaults.standard.synchronize()
            UserDefaults.standard.setValue("\(kAccessToken)", forKey: "AccessToken")
                                    UserDefaults.standard.synchronize()
                                      kAppDelegate.updateLogStatus()
                                      kAppDelegate.setHome()
           // show(status: "Added credentials.")
        } catch {
            if let error = error as? KeychainError {
                DispatchQueue.main.async {
                    self.displayErrorAlert(alertStr: error.localizedDescription, title: "Error")
                }
            }
        }
      
        
       
    }
   */

}
extension OTPViewController: UITextFieldDelegate{
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        //textField.resignFirstResponder()
        self.actionVerify( nil)
        return false
    }
   /*
    // MARK: - Keychain Access

    /// Stores credentials for the given server.
    func addCredentials(_ credentials: Credentials, server: String) throws {
        // Use the username as the account, and get the password as data.
        let account = credentials.email
        let password = credentials.accestoken.data(using: String.Encoding.utf8)!

        // Create an access control instance that dictates how the item can be read later.
        let access = SecAccessControlCreateWithFlags(nil, // Use the default allocator.
                                                     kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly,
                                                     .userPresence,
                                                     nil) // Ignore any error.

        // Allow a device unlock in the last 10 seconds to be used to get at keychain items.
        let context = LAContext()
        context.touchIDAuthenticationAllowableReuseDuration = 10

        // Build the query for use in the add operation.
        let query: [String: Any] = [kSecClass as String: kSecClassInternetPassword,
                                    kSecAttrAccount as String: account,
                                    kSecAttrServer as String: server,
                                    kSecAttrAccessControl as String: access as Any,
                                    kSecUseAuthenticationContext as String: context,
                                    kSecValueData as String: password]

        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else { throw KeychainError(status: status) }
    }

    /// Reads the stored credentials for the given server.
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

    /// Deletes credentials for the given server.
    func deleteCredentials(server: String) throws {
        let query: [String: Any] = [kSecClass as String: kSecClassInternetPassword,
                                    kSecAttrServer as String: server]

        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess else { throw KeychainError(status: status) }
    }
    */
}
