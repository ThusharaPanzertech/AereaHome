//
//  TermsView.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 23/10/23.
//

import UIKit
protocol TermsViewDelegate {
    
    func onSubmitClicked(isChecked: Bool)
}
class TermsView: UIView {

    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var btn_Submit: UIButton!
    @IBOutlet weak var btn_Check: UIButton!
    @IBOutlet weak var txtView_Terms: UITextView!
    fileprivate var parentView: UIView?
    var delegate: TermsViewDelegate!
    class var getInstance: TermsView{
        
        let obj = Bundle.main.loadNibNamed("TermsView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! TermsView
    }
    
    open func showInView(_ view: UIView?, title: String){
        self.parentView = view
        
       
        let htmlData = NSString(string:title).data(using: String.Encoding.unicode.rawValue)
         
         let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
         
         let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
         
         attributedString.addAttribute(NSAttributedString.Key.font,
                                       value: UIFont(name: "Helvetica", size: 15.0)!,
                                       range: NSRange(location: 0, length: attributedString.length))
         attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                       value: UIColor.black,
                                       range: NSRange(location: 0, length: attributedString.length))
         
        if isValidHtmlString(title) == true{
            txtView_Terms.attributedText = attributedString

        }
        else{
            txtView_Terms.text = title
           
        }
        
        
        
       

       
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Submit.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Submit.layer.cornerRadius = 8.0
        
       
        
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)

        kAppDelegate.window!.addSubview(self)
    }
    func isValidHtmlString(_ value: String) -> Bool {
        if value.isEmpty {
            return false
        }
        return (value.range(of: "<(\"[^\"]*\"|'[^']*'|[^'\">])*>", options: .regularExpression) != nil)
    }
    @IBAction func actionSubmit(_ sender: UIButton) {
       
        self.delegate.onSubmitClicked(isChecked: self.btn_Check.isSelected)
        
    }
    @IBAction func actionCheck(_ sender: UIButton) {
       
        sender.isSelected  = !sender.isSelected
        
    }
}
