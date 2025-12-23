//
//  SimpleAlert.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 04/08/23.
//

import UIKit

protocol VisitorAlertDelegate {
    func onDownloadClicked()
    func onShareClicked()
   
}
protocol ConsentDelegate {
    func onLinkClicked(type: String)
   
}
protocol SimpleDelegate {
    func onOkbuttonClicked()
   
}
class SimpleAlert: UIView , UITextViewDelegate{
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var btn_Ok: UIButton!
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var img_Icon: UIImageView!
    fileprivate var parentView: UIView?
    @IBOutlet weak var btn_Download: UIButton!
    @IBOutlet weak var btn_Share: UIButton!
    @IBOutlet weak var btn_Download1: UIButton!
    @IBOutlet weak var btnContinue: UIButton!
    @IBOutlet weak var btn_Check: UIButton!
    @IBOutlet weak var txtView: UITextView!
    @IBOutlet weak var btn_Share1: UIButton!
    @IBOutlet weak var lbl_VisitorTitle: UILabel!
    @IBOutlet weak var lbl_VisitorMessage: UILabel!
    @IBOutlet weak var image_QR: UIImageView!
    var delegate: VisitorAlertDelegate!
    var simpledelegate: SimpleDelegate!
    var delegate_Consent: ConsentDelegate!
    class var getInstance: SimpleAlert{
        
        let obj = Bundle.main.loadNibNamed("SimpleAlert",
                                           owner: self,
                                           options: nil)
        return obj![0] as! SimpleAlert
    }
    class var getVisitorInstance: SimpleAlert{
        
        let obj = Bundle.main.loadNibNamed("SimpleAlert",
                                           owner: self,
                                           options: nil)
        return obj![1] as! SimpleAlert
    }
    class var getQRInstance: SimpleAlert{
        
        let obj = Bundle.main.loadNibNamed("SimpleAlert",
                                           owner: self,
                                           options: nil)
        return obj![2] as! SimpleAlert
    }
    class var getConsentInstance: SimpleAlert{
        
        let obj = Bundle.main.loadNibNamed("SimpleAlert",
                                           owner: self,
                                           options: nil)
        return obj![3] as! SimpleAlert
    }
    class var getWarningInstance: SimpleAlert{
        
        let obj = Bundle.main.loadNibNamed("SimpleAlert",
                                           owner: self,
                                           options: nil)
        return obj![4] as! SimpleAlert
    }
    open func showInView(_ view: UIView?, title: String, btnTitle: String){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Ok.layer.cornerRadius = 8.0
        
        if title != ""{
            lbl_Message.text = title
        }
        if btnTitle != ""{
            btn_Ok.setTitle(btnTitle, for: .normal)
        }
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        kAppDelegate.window!.addSubview(self)
    }
    open func showSuccessInView(_ view: UIView?, title: String, btnTitle: String){
        self.parentView = view
        self.img_Icon.image = UIImage(named: "moveIOsuccess")
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Ok.layer.cornerRadius = 8.0
        
        if title != ""{
            lbl_Message.text = title
        }
        if btnTitle != ""{
            btn_Ok.setTitle(btnTitle, for: .normal)
        }
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        kAppDelegate.window!.addSubview(self)
    }
    open func showWarningInView(_ view: UIView?, title: String, message: String, buttonTitle: String){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Ok.layer.cornerRadius = 8.0
        
        if title != ""{
            lbl_Title.text = title
        }
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        let mes = "Hi  \(fname) \(lname),<br>" + message + "\nYours sincerely,<br>Aerea Home Team"
        let htmlData = NSString(string:mes).data(using: String.Encoding.unicode.rawValue)
         
         let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
         
         let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
         
         attributedString.addAttribute(NSAttributedString.Key.font,
                                       value: UIFont(name: "Helvetica", size: 16.0)!,
                                       range: NSRange(location: 0, length: attributedString.length))
         attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                       value: UIColor.black,
                                       range: NSRange(location: 0, length: attributedString.length))
      
        if isValidHtmlString(message) == true{
            lbl_Message.attributedText = attributedString
        }
        else{
            lbl_Message.text = message
             }
       
        if buttonTitle != ""{
            btn_Ok.setTitle(buttonTitle, for: .normal)
        }
        
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        kAppDelegate.window!.addSubview(self)
    }
    func isValidHtmlString(_ value: String) -> Bool {
        if value.isEmpty {
            return false
        }
        return (value.range(of: "<(\"[^\"]*\"|'[^']*'|[^'\">])*>", options: .regularExpression) != nil)
    }
    func closeAlert(){
        self.removeFromSuperview()
       // self.removeView()
    }
    func removeView(){
        var frameRect = self.frame
        
        if let parent = parentView{
            frameRect.origin.y = parent.frame.origin.y - self.frame.height
        }
        
        self.frame = frameRect
        
        //Close wall menu
        let transition = CATransition()
        transition.duration = 0.5
        transition.type = CATransitionType.push
        transition.subtype = CATransitionSubtype.fromBottom
        
        self.layer.add(transition,
                       forKey: kCATransition)
        
        self.delay(0.5) {
            self.removeFromSuperview()
        }
    }
    
    fileprivate func delay(_ delay:Double, closure:@escaping ()->()) {
        DispatchQueue.main.asyncAfter(
            deadline: DispatchTime.now() + Double(Int64(delay * Double(NSEC_PER_SEC))) / Double(NSEC_PER_SEC), execute: closure)
    }
    @IBAction func actionOk(_ sender: UIButton) {
        
            self.closeAlert()
        if simpledelegate != nil{
            simpledelegate.onOkbuttonClicked()
        }
        
    }
    open func showVisitorInstanceInView(_ view: UIView?, title: String, message: String){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Download.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Download.layer.cornerRadius = 8.0
        
        btn_Share.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Share.layer.cornerRadius = 8.0
        
        if title != ""{
            lbl_VisitorTitle.text = title
        }
        if message != ""{
            lbl_VisitorMessage.text = title
        }
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
      
        kAppDelegate.window!.addSubview(self)
    }
    open func showQRInstanceInView(_ view: UIView?, url: String){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
       
        
        btn_Download.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Download.layer.cornerRadius = 8.0
        
        btn_Share.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Share.layer.cornerRadius = 8.0
        
        if let url1 = URL(string: "\(url)" ) {
            
            image_QR.af_setImage(
                withURL: url1,
                placeholderImage: UIImage(named: "loader"),
                filter: nil,
                imageTransition: .crossDissolve(0.2)
            )
        }
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
      
        kAppDelegate.window!.addSubview(self)
    }
    
    open func showConnsentInView(_ view: UIView?){
       
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btnContinue.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btnContinue.layer.cornerRadius = 8.0
        
        btnContinue.isEnabled = false
        btnContinue.alpha = 0.6
        
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        updateTerms()
        kAppDelegate.window!.addSubview(self)
        
    }
    func updateTerms(){
        txtView.text = ""
        
        let text = NSMutableAttributedString(string: "Please read the ")
        text.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Helvetica", size: 16)!,
                          range: NSRange(location: 0, length: text.length))
        text.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0), range: NSRange(location: 0, length: text.length))

        
        
        let interactableText = NSMutableAttributedString(string: "Terms & Conditions")
        interactableText.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Helvetica-Bold", size: 16)!,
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
                          value: UIFont(name: "Helvetica", size: 16)!,
                          range: NSRange(location: 0, length: text3.length))
        text3.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0), range: NSRange(location: 0, length: text3.length))
      
        // Adding it all together
        text.append(text3)
        
        let interactableText2 = NSMutableAttributedString(string: "Privacy Policy")
        interactableText2.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Helvetica-Bold", size: 16)!,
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
                          value: UIFont(name: "Helvetica", size: 16)!,
                          range: NSRange(location: 0, length: text4.length))
        text4.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.white, range: NSRange(location: 0, length: text4.length))
        // Adding it all together
        text.append(text4)
        text.addAttribute(NSAttributedString.Key.foregroundColor,
                           value: UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0),
                           range: NSRange(location: 0, length: text.length))
        // Set the text view to contain the attributed text
        txtView.attributedText = text
        txtView.linkTextAttributes = [NSAttributedString.Key.foregroundColor: themeColor]

        
        // Disable editing, but enable selectable so that the link can be selected
        txtView.isEditable = false
        txtView.isSelectable = true
        txtView.delegate = self
    }
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange) -> Bool {
        if (URL.absoluteString == "privacylink"){
            self.closeAlert()
            self.delegate_Consent.onLinkClicked(type: "privacy")
//            let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
//            privacyPolicyVC.type = "privacy"
//            self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
        }
        else if  (URL.absoluteString == "termslink"){
            self.closeAlert()
            self.delegate_Consent.onLinkClicked(type: "terms")
//            let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
//            privacyPolicyVC.type = "terms"
//            self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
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
        UserDefaults.standard.setValue(true, forKey: "ConsentShown")
        self.closeAlert()
        //kAppDelegate.setInitialScreen()
    }
    
    @IBAction func actionDownload(_ sender: UIButton) {
        
            self.closeAlert()
        self.delegate.onDownloadClicked()
    }
    @IBAction func actionShare(_ sender: UIButton) {
        
            self.closeAlert()
        self.delegate.onShareClicked()
    }
    @IBAction func actionClose(_ sender: UIButton) {
        
            self.closeAlert()
       
    }
}
extension String {
    var htmlToAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8) else { return nil }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue], documentAttributes: nil)
        } catch {
            return nil
        }
    }
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
}
