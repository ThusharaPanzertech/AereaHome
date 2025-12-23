//
//  PulsatingView.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 16/01/23.
//

import UIKit
import Pulsator

class PulsatingView: UIView {

    @IBOutlet weak var view_Background: UIView!
    
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var img_Icon: UIImageView!
    fileprivate var parentView: UIView?
    var delegate: AlertViewDelegate!
    
    class var getInstance: PulsatingView{
        
        let obj = Bundle.main.loadNibNamed("PulsatingView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! PulsatingView
    }
    open func showInView(_ view: UIView?){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
       
        let pulsator = Pulsator()
       
        img_Icon.layer.addSublayer(pulsator)
        img_Icon.superview?.layer.insertSublayer(pulsator, below: img_Icon.layer)
        pulsator.position = img_Icon.center
        pulsator.numPulse = 5
        pulsator.radius = 200.0
        pulsator.animationDuration = 5
        pulsator.backgroundColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1).cgColor
        pulsator.start()
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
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


}
