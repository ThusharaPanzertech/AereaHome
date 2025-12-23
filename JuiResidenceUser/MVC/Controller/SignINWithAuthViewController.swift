//
//  SignINWithAuthViewController.swift
//  JuiResidenceUser
//
//  Created by apple on 21/05/25.
//

import UIKit


import LocalAuthentication

class SignINWithAuthViewController: BaseViewController {
    
    //Outlets
    @IBOutlet weak var scrollView: UIScrollView!
    
    /// An authentication context stored at class scope so it's available for use during UI updates.
    var context = LAContext()
    
    /// The available states of being logged in or not.
    enum AuthenticationState {
        case loggedin, loggedout
    }
    let faceIdAuth = BiometricIDAuth()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        self.navigationController?.isNavigationBarHidden = true
        // Do any additional setup after loading the view.
    }
    
    //MARK: UIButton Action
    @IBAction func actionSignIn(_ sender: Any?){
        UserDefaults.standard.setValue(false, forKey: kLogout)
        UserDefaults.standard.synchronize()
       //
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
                  kAppDelegate.readCredentials()
                  
                
              }
            }
            
        }
        else{
            self.displayToastMessage("Face Id disabled. Please enable it in settings.")
            let homeVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
            kAppDelegate.window?.rootViewController = UINavigationController(rootViewController: homeVC)
        }
    
    
    
    
    
        
    }
    
    
}


