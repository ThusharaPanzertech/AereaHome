//
//  MenuView.swift
//  JUI Residence
//
//  Created by Thushara Harish on 29/07/21.
//
/*
import Foundation
import UIKit

protocol MenuViewDelegate {
    func onMenuClicked(_ sender: UIButton)
    func onCloseClicked(_ sender: UIButton)
}

let dict_Images = [kAnnouncement:"announcemenmt",kUnitTakeOver:"appointment_unit_takeover",kDefect:"defects_list",kJointInspection:"appointment_jointinspection",kFacilities:"facility_booking",kFeedback:"feedback", kCondoDocuments: "condo", kResidentsFileUpload: "residents", kVisitorManagement: "VisitorManagement", kEFormSubmissions: "residents", kFacialRecognition: "face_recognition",kBluetooth: "open_door", kDoorOpen: "open_door"]
let cellIdentifier = "cellIdentifier"
class MenuView: UIView {

    fileprivate var parentView: UIView?
    fileprivate var overlayView: UIView?
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var img_arrow: UIImageView!
    @IBOutlet weak var collection_MenuView: UICollectionView!
    var delegate: MenuViewDelegate?
    var isExpanded = false
    var array_Permissions = [PermissionModal]()
    var array_Modules = [ModulesModal]()
    var dataSource = DataSource_Menu()
    class var getInstance: MenuView{
        
        let obj = Bundle.main.loadNibNamed("MenuView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! MenuView
    }
    func showSubscriptionAlert(title:String){
        if self.parentView!.parentViewController != nil{
            self.parentView!.parentViewController!.displayErrorAlert(alertStr: "\(title) is currently not available in your subscription. Please contact us to find out more on how to unlock this function for your property.", title: "")
        }
    }
    func loadCollection(array_Permissions:[PermissionModal], array_Modules: [ModulesModal]){
        
        self.collection_MenuView.register(UINib(nibName:"MenuCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: cellIdentifier)
           //or if you use class:
           // self.collection_MenuView.register(MenuCollectionViewCell.self, forCellWithReuseIdentifier: cellIdentifier)
        self.array_Permissions = array_Permissions
        self.array_Modules = array_Modules
        dataSource.array_Permissions = array_Permissions
        dataSource.array_Modules = array_Modules
        dataSource.menu = self
            self.collection_MenuView.delegate = dataSource
            self.collection_MenuView.dataSource = dataSource
        
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width)/CGFloat(4.0)
        let size = CGSize(width: cellWidth, height: 70)
        layout.itemSize = size
        collection_MenuView.collectionViewLayout = layout
        DispatchQueue.main.async {
            self.collection_MenuView.reloadData()
        }
    }
    func expandMenu(){
        isExpanded = true
        let count = dataSource.array_Permissions.count + 5
        let ht_Menu = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) ) * 70 + 75
        UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseOut, animations: { [self] in
            // rotation
            img_arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(M_PI))
            // used triangle image below
            self.frame = CGRect(x: 0, y: Int(self.parentView!.frame.size.height) - ht_Menu, width: Int((self.parentView!.frame.size.width)), height: ht_Menu)
        }, completion: { finished in
        
        })
        
      
        
       
       
    }
    func contractMenu(){
        isExpanded = false
        let count = dataSource.array_Permissions.count + 5
        let ht_Menu = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) ) * 70 + 75
        
        UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseOut, animations: { [self] in
            img_arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
            self.frame = CGRect(x: 0, y: self.parentView!.frame.size.height - 100, width: (self.parentView!.frame.size.width), height: CGFloat(ht_Menu))
        }, completion: { finished in
        
        })
        
       
        
    }
    open func showInView(_ view: UIView?, title: String, message: String){
        let count = dataSource.array_Permissions.count + 5
        let ht_Menu = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) ) * 70 + 75
        
        self.parentView = view
        self.layer.cornerRadius = 25
        view_Background.layer.cornerRadius = 10.0
        view_Background.layer.masksToBounds = true
        /*overlayView = UIView(frame: view!.frame)
        overlayView!.backgroundColor = UIColor.black
        overlayView!.alpha = 0.8
        view!.addSubview(overlayView!)
        */
        
        var frameRect = self.frame
        frameRect.origin.x = view!.frame.size.width/2 - self.frame.size.width/2
        frameRect.origin.y = view!.frame.size.height/2 - self.frame.size.height/2
        self.frame = frameRect
        
        //Open wall menu
        let transition = CATransition()
        transition.duration = 0.5
        transition.type = CATransitionType.moveIn
        transition.subtype = CATransitionSubtype.fromTop
        
        self.frame = CGRect(x: 0, y: view!.frame.size.height - 100, width: (view?.frame.size.width)!, height: CGFloat(ht_Menu))
            //CGRect(x: 0, y: 120, width: (view?.frame.size.width)!, height: (view?.frame.size.height)!)
        
        self.isHidden = true
        //view!.addSubview(self)
        //view!.bringSubviewToFront(self)
        let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
        kAppDelegate.window!.addSubview(self)
      //  self.layer.add(transition, forKey: kCATransition)
        self.isHidden = false
        
        
    }
    @IBAction func onExpand(_ sender: UIButton) {
        if self.isExpanded == false{
            isExpanded = true
            self.expandMenu()
        }
        else{
            isExpanded = false
        self.contractMenu()
        }
    }
    
    @IBAction func onClose(_ sender: UIButton) {
        if let delegate = self.delegate{
            delegate.onCloseClicked(sender)
        }
        removeView()
    }
    @IBAction func onMenu(_ sender: UIButton) {
        if sender.tag <= 4 || sender.tag == 11 ||  sender.tag == 18 {
            if let delegate = self.delegate{
                delegate.onMenuClicked(sender)
            }
        }
        else{
            let moduleId = self.getModuleId(tag: sender.tag)
            let permission = self.array_Permissions.first(where:{ $0.module_id == "\(moduleId)"})
            if permission != nil{
        let permissionVal = permission!.permission
        let module = self.array_Modules.first(where:{ $0.id == Int(permission!.module_id)})
        if permissionVal == 2{
            if  module != nil{
            self.showSubscriptionAlert(title:module!.name)
            }
        }
        else{
            
        
        if let delegate = self.delegate{
            delegate.onMenuClicked(sender)
        }
        }
        }
        }
    }
    func getModuleId(tag: Int) -> Int{
        var id = 0
        switch tag {
        case 5:
            id = 1
        case  6:
            id = 2
        case 7:
            id = 3
        case 8:
            id = 4
        case 9:
            id = 5
        case 10:
            id = 6
        case 12:
            id = 32
        case 13:
            id = 33
        case 11:
            id = 0
        case 14:
            id = 34
        case 15:
            id = 50
        case 16:
            id = 47
        case 17:
            id = 56
       
        default:
            id = 0
        }
        return id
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
   //         self.overlayView!.removeFromSuperview()
            self.removeFromSuperview()
        }
    }
    
    fileprivate func delay(_ delay:Double, closure:@escaping ()->()) {
        DispatchQueue.main.asyncAfter(
            deadline: DispatchTime.now() + Double(Int64(delay * Double(NSEC_PER_SEC))) / Double(NSEC_PER_SEC), execute: closure)
    }
}
class DataSource_Menu: NSObject, UICollectionViewDataSource, UICollectionViewDelegate {
    var  menu: MenuView!
    var array_Permissions =  [PermissionModal]()
    var parentVc: UIViewController!
    var array_Modules = [ModulesModal]()
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return array_Permissions.count + 2
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath) as! MenuCollectionViewCell
        if indexPath.row < array_Permissions.count{
        let obj = self.array_Permissions[indexPath.item]
        let module = self.array_Modules.first(where:{ $0.id == Int(obj.module_id)})
       // cell.lbl_Heading.text = module?.name
            if module?.name == "Key Collection"{
                cell.lbl_Heading.text = "Key Collection"
            }
            else  if module?.name == "Defect Inspection"{
                cell.lbl_Heading.text = "Defect Inspection"
            }
            else  if module?.id == 47{
                cell.lbl_Heading.text = kEFormSubmissions
            }
            else  if module?.id == 52 || module?.id == 56{
                cell.lbl_Heading.text = "Door Open"
            }
            else  if (module?.name.trimmingTrailingSpaces)! == kDefect{
                cell.lbl_Heading.text = "Defects"
            }
            else{
                cell.lbl_Heading.text = module?.name
            }
            let name = module?.id == 47 ? kEFormSubmissions : module?.name
        if module != nil{
            let img = dict_Images[(module?.name.trimmingTrailingSpaces)!]
            cell.img_Icon.image = UIImage(named: img ?? "announcement")
        }
        else{
            cell.img_Icon.image = UIImage(named:"announcement")
        }
           
            cell.btn_Icon.tag = self.getTag(title: name ?? "")
            if module?.id == 47{
                let img = dict_Images[kEFormSubmissions]
                cell.img_Icon.image = UIImage(named: img ?? "announcement")
          }
            cell.view_Outer.tag = indexPath.item
                //indexPath.item
        }
//        else  if indexPath.row == array_Permissions.count{
//            cell.btn_Icon.tag =   self.getTag(title: kEFormSubmissions)
//            cell.view_Outer.tag = indexPath.item
//            cell.lbl_Heading.text = kEFormSubmissions
//            cell.img_Icon.image = UIImage(named:"residents")
//        }
//        else  if indexPath.row == array_Permissions.count + 1{
//            cell.btn_Icon.tag =   self.getTag(title: kBluetooth)
//            cell.view_Outer.tag = indexPath.item
//            cell.lbl_Heading.text = kBluetooth
//            cell.img_Icon.image = UIImage(named:"bluetooth")
//        }
        else if indexPath.row == array_Permissions.count{
            cell.btn_Icon.tag =   self.getTag(title: kPayment)
            cell.view_Outer.tag = indexPath.item
            cell.lbl_Heading.text = kPayment
            cell.img_Icon.image = UIImage(named:"payment_menu")
        }
        else{
            cell.btn_Icon.tag =   self.getTag(title: kFAQ)
            cell.view_Outer.tag = indexPath.item
            cell.lbl_Heading.text = kFAQ
            cell.img_Icon.image = UIImage(named:"faq")
        }
           /* else  if indexPath.row == array_Permissions.count + 1{
                cell.btn_Icon.tag =   self.getTag(title: kFacialRecognition)
                cell.view_Outer.tag = indexPath.item
                cell.lbl_Heading.text = kFacialRecognition
                cell.img_Icon.image = UIImage(named:"face_recognition")
        }
            else{
                cell.btn_Icon.tag =   self.getTag(title: kFAQ)
                cell.view_Outer.tag = indexPath.item
                cell.lbl_Heading.text = kFAQ
                cell.img_Icon.image = UIImage(named:"faq")
            }
       */
       
        cell.btn_Icon.addTarget(self, action: #selector(self.actionIcon(_:)), for: .primaryActionTriggered)
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        return cell
    }
    func getTag(title: String) -> Int{
        var tag = 0
        switch title.trimmingTrailingSpaces {
        case kAnnouncement:
            tag = 5
        case kUnitTakeOver:
            tag = 6
        case kDefect:
            tag = 7
        case kJointInspection:
            tag = 8
        case kFacilities:
            tag = 9
        case kFeedback:
            tag = 10
        case kCondoDocuments:
            tag = 12
        case kResidentsFileUpload:
            tag = 13
        case kFAQ:
            tag = 11
        case kVisitorManagement:
            tag = 14
        case kFacialRecognition:
            tag = 15
        case kEFormSubmissions:
            tag = 16
        case kBluetooth, kDoorOpen:
            tag = 17
        case kPayment:
            tag = 18
       
        default:
            tag = 0
        }
        return tag
    }
   
    
    @IBAction func actionAnnouncement(_ sender: UIButton){
        let announcementTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "AnnouncementTableViewController") as! AnnouncementTableViewController
        self.parentVc.navigationController?.pushViewController(announcementTVC, animated: true)
    }
    @objc @IBAction func actionIcon(_ sender: UIButton){
        self.menu.onMenu(sender)
      /*  self.parentVc.view.endEditing(true)
        let permission = array_Permissions[sender.tag]
        let module = self.array_Modules.first(where:{ $0.id == Int(permission.module_id)})
        if module != nil{
            switch module?.name.trimmingTrailingSpaces {
            case kAnnouncement:
                self.actionAnnouncement(UIButton())
            case kUnitTakeOver:
                break
               // self.actionAppointmemtUnitTakeOver(UIButton())
            case kDefect:
                break
                //self.actionDefectList(UIButton())
            case kJointInspection:
                break
               // self.actionAppointmentJointInspection(UIButton())
            case kFacilities:
                break
             //   self.actionFacilityBooking(UIButton())
            case kFeedback:
                break
                //self.actionFeedback(UIButton())
            default:
                break
            }
            
            
            
        }*/
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        self.parentVc.view.endEditing(true)
        let permission = array_Permissions[(sender! as UITapGestureRecognizer).view!.tag]
        let module = self.array_Modules.first(where:{ $0.id == Int(permission.module_id)})
        let permissionVal = permission.permission
        if permissionVal == 2{
            if module != nil{
            self.showSubscriptionAlert(title:module!.name)
            }
       }
        else{
        if module != nil{
            switch module?.name.trimmingTrailingSpaces {
            case kAnnouncement:
                self.actionAnnouncement(UIButton())
            case kUnitTakeOver:
                break
               // self.actionAppointmemtUnitTakeOver(UIButton())
            case kDefect:
                break
              //  self.actionDefectList(UIButton())
            case kJointInspection:
                break
              //  self.actionAppointmentJointInspection(UIButton())
            case kFacilities:
                break
              //  self.actionFacilityBooking(UIButton())
            case kFeedback:
                break
             //   self.actionFeedback(UIButton())
            default:
                break
            }
        }
            
            
        }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
    func showSubscriptionAlert(title:String){
        if self.parentVc != nil{
            self.parentVc!.displayErrorAlert(alertStr: "\(title) is currently not available in your subscription. Please contact us to find out more on how to unlock this function for your property.", title: "")
        }
    }
   
}
extension UIImage {
    func imageWithBorder(width: CGFloat, color: UIColor) -> UIImage? {
        let square = CGSize(width: min(size.width, size.height) + width * 2, height: min(size.width, size.height) + width * 2)
        let imageView = UIImageView(frame: CGRect(origin: CGPoint(x: 0, y: 0), size: square))
        imageView.contentMode = .scaleAspectFit
        imageView.image = self
        imageView.layer.borderWidth = width
        imageView.layer.cornerRadius = 5.0
        imageView.layer.borderColor = color.cgColor
        UIGraphicsBeginImageContextWithOptions(imageView.bounds.size, false, scale)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        imageView.layer.render(in: context)
        let result = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return result
    }
}
extension UIView {
    var parentViewController: UIViewController? {
        // Starts from next (As we know self is not a UIViewController).
        var parentResponder: UIResponder? = self.next
        while parentResponder != nil {
            if let viewController = parentResponder as? UIViewController {
                return viewController
            }
            parentResponder = parentResponder?.next
        }
        return nil
    }
}
*/
import Foundation
import UIKit

protocol MenuViewDelegate {
    func onMenuClicked(_ sender: UIButton)
   
}

let dict_Images = ["1":"announcemenmt","2":"appointment_unit_takeover","3":"defects_list","4":"appointment_jointinspection","5":"facility_booking","6":"feedback", "32": "condo", "33": "residents", "34": "VisitorManagement", "47": "residents", "50": "face_recognition","52": "open_door", "56": "open_door", "61": "payment_menu", "76": "chat_icon",  "77": "market_place",   "80": "magazine",  "81": "user_guide"]
let cellIdentifier = "cellIdentifier"
class MenuView: UIView {

    fileprivate var parentView: UIView?
    fileprivate var overlayView: UIView?
    @IBOutlet weak var view_Background: UIView!
    var delegate: MenuViewDelegate?
   
    class var getInstance: MenuView{
        
        let obj = Bundle.main.loadNibNamed("MenuView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! MenuView
    }
    
   
    open func showInView(_ view: UIView?, title: String, message: String){
        DispatchQueue.main.async {
            
        
        self.parentView = view
        self.layer.cornerRadius = 25
            self.view_Background.layer.cornerRadius = 10.0
            self.view_Background.layer.masksToBounds = true
        
        self.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.blue, radius: 3.0, opacity: 0.35)
        
        
        var frameRect = self.frame
        frameRect.origin.x = view!.frame.size.width/2 - self.frame.size.width/2
        frameRect.origin.y = view!.frame.size.height/2 - self.frame.size.height/2
        self.frame = frameRect
        
        //Open wall menu
        let transition = CATransition()
        transition.duration = 0.5
        transition.type = CATransitionType.moveIn
        transition.subtype = CATransitionSubtype.fromTop
        
        self.frame = CGRect(x: 0, y: view!.frame.size.height - 100, width: (view?.frame.size.width)!, height: 100)
        
        self.isHidden = true
        let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
        kAppDelegate.window!.addSubview(self)
        self.isHidden = false
    }
        
        
    }
  
    
    @IBAction func onClose(_ sender: UIButton) {
        if let delegate = self.delegate{
          
        }
        removeView()
    }
    @IBAction func onMenu(_ sender: UIButton) {
       
            if let delegate = self.delegate{
                delegate.onMenuClicked(sender)
            }
        
        
       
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

extension UIImage {
    func imageWithBorder(width: CGFloat, color: UIColor) -> UIImage? {
        let square = CGSize(width: min(size.width, size.height) + width * 2, height: min(size.width, size.height) + width * 2)
        let imageView = UIImageView(frame: CGRect(origin: CGPoint(x: 0, y: 0), size: square))
        imageView.contentMode = .scaleAspectFit
        imageView.image = self
        imageView.layer.borderWidth = width
        imageView.layer.cornerRadius = 5.0
        imageView.layer.borderColor = color.cgColor
        UIGraphicsBeginImageContextWithOptions(imageView.bounds.size, false, scale)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        imageView.layer.render(in: context)
        let result = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return result
    }
}
extension UIView {
    var parentViewController: UIViewController? {
        // Starts from next (As we know self is not a UIViewController).
        var parentResponder: UIResponder? = self.next
        while parentResponder != nil {
            if let viewController = parentResponder as? UIViewController {
                return viewController
            }
            parentResponder = parentResponder?.next
        }
        return nil
    }
}
