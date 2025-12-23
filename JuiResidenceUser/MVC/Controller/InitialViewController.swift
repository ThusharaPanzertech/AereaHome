//
//  InitialViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 17/08/21.
//

import UIKit

class InitialViewController: BaseViewController {
    //Outlets
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var btn_ChangeCountry: UIButton!
    @IBOutlet weak var btn_Back : UIButton!
    var showBackBtn = false
    let connsentAlert: SimpleAlert = SimpleAlert.getConsentInstance
    override func viewDidLoad() {
        super.viewDidLoad()
        txt_Email.delegate = self
        self.navigationController?.isNavigationBarHidden = true
       
        if UserDefaults.standard.value(forKey: "UserEmail") != nil{
           let email = UserDefaults.standard.value(forKey: "UserEmail")as? String ?? ""
            self.txt_Email.text = email
        }
        
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if showBackBtn == true{
            btn_Back.isHidden = false
        }
        else{
            btn_Back.isHidden = true
        }
        if UserDefaults.standard.value(forKey: "ConsentShown") == nil{
            self.connsentAlert.delegate_Consent = self
            self.connsentAlert.showConnsentInView(self.view)
        }
             let img = countrySelected == .singapore ? UIImage(named: "singapore") : UIImage(named: "malaysia")
                btn_ChangeCountry.setImage(img, for: .normal)
            }
            //MARK: UIButton Action
            @IBAction func actionChangeCountry(_ sender: UIButton){
               // kAppDelegate.setInitialScreen()
                let countryVC = kStoryBoardMain.instantiateViewController(withIdentifier: "CountrySelectViewController") as! CountrySelectViewController
                countryVC.isFromStart = false
                self.navigationController?.pushViewController(countryVC, animated: true)
           
            }
    @IBAction func actionVerify(_ sender: Any?){
        self.view.endEditing(true)
        guard txt_Email.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter the registered email", title: "")
            return
        }
        guard txt_Email.text!.isValidEmail() == true else {
            displayErrorAlert(alertStr: "Please enter a valid email address", title: "")
            return
        }
        self.retrieveInfo()
        }
    
    //MARK: ******  PARSING *********
    func retrieveInfo(){
        ActivityIndicatorView.show("Loading")
        ApiService.retrieve_User_Info(email: txt_Email.text!, completion: { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let loginBase = (result as? VerifyEmailModal){
                   /* if loginBase.response == 1{
                        let otpVC = self.storyboard?.instantiateViewController(identifier: "OTPViewController") as! OTPViewController
                        otpVC.userEmail = self.txt_Email.text!
                        otpVC.userId = 0
                        otpVC.isToSetPassword = true
                        self.navigationController?.pushViewController(otpVC, animated: true)
                       
                    }
                    else if loginBase.response == 400{
                        let signinVC = self.storyboard?.instantiateViewController(identifier: "SignInViewController") as! SignInViewController
                        signinVC.email = self.txt_Email.text!
                        self.navigationController?.pushViewController(signinVC, animated: true)
                    }
                    else if loginBase.response == 200{
                        self.view.endEditing(true)
                        self.displayErrorAlert(alertStr: "", title: loginBase.message)
                    }
                    else{
                        self.view.endEditing(true)
                        self.displayErrorAlert(alertStr: "", title: loginBase.message)
                                            
                    }*/
                    if loginBase.response == 1{
                        let signinVC = self.storyboard?.instantiateViewController(identifier: "SignInViewController") as! SignInViewController
                        signinVC.email = self.txt_Email.text!
                        self.navigationController?.pushViewController(signinVC, animated: true)
                    }
                    
                    else  if loginBase.response == 2{
                        let otpVC = self.storyboard?.instantiateViewController(identifier: "OTPViewController") as! OTPViewController
                        otpVC.userEmail = self.txt_Email.text!
                        otpVC.userId = 0
                        otpVC.isToSetPassword = true
                        otpVC.authtoken = loginBase.auth_token
                        self.navigationController?.pushViewController(otpVC, animated: true)
                                            
                    }
                    else{
                            self.view.endEditing(true)
                            self.displayErrorAlert(alertStr: "", title: loginBase.message)
                        
                    }
 
                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        
        })
          
    }

}
extension InitialViewController: UITextFieldDelegate{
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        //textField.resignFirstResponder()
        self.actionVerify( nil)
        return false
    }
}
extension InitialViewController: ConsentDelegate{
    func onLinkClicked(type: String) {
        let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
                  privacyPolicyVC.type = type
                  self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
    }
    
    
}
