//
//  ReportView.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 13/09/23.
//

import UIKit
protocol ReportViewDelegate {
    
    func onYesClicked(remark:String)
    func onReportBackClicked()
}

class ReportView: UIView {

    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var topSpace: NSLayoutConstraint!
    @IBOutlet weak var btn_Ok: UIButton!
    @IBOutlet weak var btn_Back: UIButton!
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var lbl_RemTitle: UILabel!
    @IBOutlet weak var txtView_Remark: UITextView!
    @IBOutlet weak var img_Icon: UIImageView!
    fileprivate var parentView: UIView?
    var placeholder = ""
    var delegate: ReportViewDelegate!
    class var getInstance: ReportView{
        
        let obj = Bundle.main.loadNibNamed("ReportView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! ReportView
    }
    @objc func tapGestureHandler() {
        topSpace.constant = 110
        self.endEditing(true)
    }
    @objc func done(){
        topSpace.constant = 110
        self.txtView_Remark.resignFirstResponder()
        self.endEditing(true)
    }
    open func showInView(_ view: UIView?, title: String, remtitle: String){
        self.parentView = view
        txtView_Remark.delegate = self
        placeholder = remtitle == "" ? "Please enter remarks" : "Please enter \(String(describing: remtitle.lowercased()))"
        txtView_Remark.text = placeholder
        txtView_Remark.textColor = placeholderColor
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tapGestureHandler))
        self.addGestureRecognizer(tapGesture)

        let toolbar = UIToolbar();
        toolbar.sizeToFit()
         
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        txtView_Remark.inputAccessoryView = toolbar
        
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Ok.layer.cornerRadius = 8.0
        
        btn_Back.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Back.layer.cornerRadius = 8.0
        
        txtView_Remark.layer.cornerRadius = 10.0
        if title != ""{
            lbl_Message.text = title
        }
        if remtitle != ""{
            lbl_RemTitle.text = remtitle
        }
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        kAppDelegate.window!.addSubview(self)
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
    @IBAction func actionBack(_ sender: UIButton) {
        
            self.closeAlert()
        
    }
    @IBAction func actionYes(_ sender: UIButton) {
        
        if txtView_Remark.text == "" || txtView_Remark.textColor == placeholderColor{
            self.displayToastMessage(placeholder)
        }
        else{
           
            self.delegate.onYesClicked(remark: txtView_Remark.text!)
           
        }
        
    }
    func displayToastMessage(_ message : String) {
        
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
extension ReportView: UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        topSpace.constant = 30
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        topSpace.constant = 110
        if textView.text.isEmpty {
               textView.text = "Please enter remarks"
               textView.textColor = placeholderColor
           }
        else{
        }
    }
}
