//
//  ConsentViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 08/09/21.
//

import UIKit

class ConsentViewController: UIViewController , UITextViewDelegate{
    @IBOutlet weak var btnCheckbox: UIButton!
    @IBOutlet weak var btnContinue: UIButton!
    @IBOutlet weak var txtView: UITextView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.navigationController?.isNavigationBarHidden = true
        btnContinue.isEnabled = false
        btnContinue.alpha = 0.6
        updateTerms()
    }
    func updateTerms(){
        txtView.text = ""
        
        let text = NSMutableAttributedString(string: "Please read the ")
        text.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Lato-Regular", size: 13)!,
                          range: NSRange(location: 0, length: text.length))
        text.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.white, range: NSRange(location: 0, length: text.length))

        
        
        let interactableText = NSMutableAttributedString(string: "Terms & Conditions")
        interactableText.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Lato-Bold", size: 13)!,
                                      range: NSRange(location: 0, length: interactableText.length))
        interactableText.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
            NSRange.init(location: 0, length: interactableText.length));
        // Adding the link interaction to the interactable text
        interactableText.addAttribute(NSAttributedString.Key.link,
                                      value: "termslink",
                                      range: NSRange(location: 0, length: interactableText.length))
        
        interactableText.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.systemBlue, range: NSRange(location: 0, length: interactableText.length))
         text.append(interactableText)
        
        let text3 = NSMutableAttributedString(string: " and  ")
        text3.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Lato-Regular", size: 13)!,
                          range: NSRange(location: 0, length: text3.length))
        text3.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.white, range: NSRange(location: 0, length: text3.length))
      
        // Adding it all together
        text.append(text3)
        
        let interactableText2 = NSMutableAttributedString(string: "Privacy Policy")
        interactableText2.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Lato-Bold", size: 13)!,
                                      range: NSRange(location: 0, length: interactableText2.length))
        interactableText2.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
            NSRange.init(location: 0, length: interactableText2.length));
        // Adding the link interaction to the interactable text
        interactableText2.addAttribute(NSAttributedString.Key.link,
                                      value: "privacylink",
                                      range: NSRange(location: 0, length: interactableText2.length))
        interactableText2.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.systemBlue, range: NSRange(location: 0, length: interactableText2.length))
        text.append(interactableText2)
        
        
        let text4 = NSMutableAttributedString(string: " before using this application.")
        text4.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Lato-Regular", size: 13)!,
                          range: NSRange(location: 0, length: text3.length))
        text4.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.white, range: NSRange(location: 0, length: text4.length))
        // Adding it all together
        text.append(text4)
        text.addAttribute(NSAttributedString.Key.foregroundColor,
                           value: UIColor.white,
                           range: NSRange(location: 0, length: text.length))
        // Set the text view to contain the attributed text
        txtView.attributedText = text
        txtView.linkTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]

        
        // Disable editing, but enable selectable so that the link can be selected
        txtView.isEditable = false
        txtView.isSelectable = true
        txtView.delegate = self
    }
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange) -> Bool {
        if (URL.absoluteString == "privacylink"){
            let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
            privacyPolicyVC.type = "privacy"
            self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
        }
        else if  (URL.absoluteString == "termslink"){
            let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
            privacyPolicyVC.type = "terms"
            self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
        }
        return false
    }
    @IBAction func actionAgree(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
        if sender.isSelected == true{
            btnContinue.isEnabled = true
            btnContinue.alpha = 1.0
        }
        else{
            btnContinue.isEnabled = false
            btnContinue.alpha = 0.6
        }
    }

    @IBAction func actionContinue(_ sender: UIButton){
       // kAppDelegate.setInitialScreen()
        let countryVC = kStoryBoardMain.instantiateViewController(withIdentifier: "CountrySelectViewController") as! CountrySelectViewController
        countryVC.isFromStart = true
        self.navigationController?.pushViewController(countryVC, animated: true)
   
    }

}
