//
//  FacilityPaymentConsenntView.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 27/11/24.
//

import UIKit
protocol BookingDelegate {
    func onAcceptClicked()
   
}
class FacilityPaymentConsenntView: UIView {
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var btn_Check: UIButton!
    @IBOutlet weak var btn_Ok: UIButton!
    @IBOutlet weak var btn_Cancel: UIButton!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_Msg: UILabel!
    var delegate: BookingDelegate!
    fileprivate var parentView: UIView?
    class var getConsentInstance: FacilityPaymentConsenntView{
        
        let obj = Bundle.main.loadNibNamed("FacilityPaymentConsenntView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! FacilityPaymentConsenntView
    }
    open func showInView(_ view: UIView?, cutOff: String, event: String){
        self.parentView = view
        btn_Ok.isSelected = false
        lbl_Msg.text = "I acknowledge and confirm that the deposit will be withhold on my card \(cutOff) days before the event."
        lbl_Title.text = "Please note that deposit will be charged to your card \(cutOff) days before the event date \(event)."
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Ok.layer.cornerRadius = 8.0
        
        btn_Ok.isEnabled = false
        btn_Ok.alpha = 0.6
        
        
        btn_Cancel.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        btn_Cancel.layer.cornerRadius = 8.0
        
       
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        kAppDelegate.window!.addSubview(self)
    }
    func closeAlert(){
        self.removeFromSuperview()
       // self.removeView()
    }
    @IBAction func actionClose(_ sender: UIButton) {
        
            self.closeAlert()
        
    }
    @IBAction func actionAgree(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
        if sender.isSelected == true{
            btn_Ok.isEnabled = true
            btn_Ok.alpha = 1.0
        }
        else{
            btn_Ok.isEnabled = false
            btn_Ok.alpha = 0.6
        }
    }

    @IBAction func actionContinue(_ sender: UIButton){
       
        self.delegate.onAcceptClicked()
        self.closeAlert()
        
    }
}
