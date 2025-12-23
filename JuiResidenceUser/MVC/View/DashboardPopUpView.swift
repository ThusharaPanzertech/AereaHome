//
//  DashboardPopUpView.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 03/01/23.
//

import UIKit
protocol DashboardPopUpMenuDelegate {
    func onDashboardPopUpMenuClicked(_ sender: UIButton)
    func onDashboardCloseClicked(_ sender: UIButton)
}
class DashboardPopUpView: UIView {

  
    fileprivate var parentView: UIView?
    fileprivate var overlayView: UIView?
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var collection_MenuView: UICollectionView!
    @IBOutlet weak var height_View: NSLayoutConstraint!
    var delegate: DashboardPopUpMenuDelegate?
    var array_Permissions = [PermissionModal]()
    var array_Modules = [ModulesModal]()
    var array_DashboardInfo = [DashboardInfo]()
    var dataSource = DataSource_DashboardPopUpMenu()
    class var getInstance: DashboardPopUpView{
        
        let obj = Bundle.main.loadNibNamed("DashboardPopUpView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! DashboardPopUpView
    }
    func showSubscriptionAlert(title:String){
        if self.parentView!.parentViewController != nil{
            self.parentView!.parentViewController!.displayErrorAlert(alertStr: "\(title) is currently not available in your subscription. Please contact us to find out more on how to unlock this function for your property.", title: "")
        }
    }
    //DashboardInfo
    func setDashboardInfo(array:[DashboardInfo]){
        self.array_DashboardInfo = array
        dataSource.array_DashboardInfo = array
    }
    func loadCollection(array_Permissions:[PermissionModal], array_Modules: [ModulesModal]){
        
        self.collection_MenuView.register(UINib(nibName:"MenuCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: cellIdentifier)
         
        self.array_Permissions = array_Permissions
        self.array_Modules = array_Modules
        dataSource.array_Permissions = array_Permissions
        dataSource.array_Modules = array_Modules
        dataSource.menu = self
            self.collection_MenuView.delegate = dataSource
            self.collection_MenuView.dataSource = dataSource
        if IS_IPAD{
            let layout =  UICollectionViewFlowLayout()
            layout.minimumLineSpacing = 14
            layout.minimumInteritemSpacing = 14
            layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
            let cellWidth = (kScreenSize.width - 142)/CGFloat(4.0)
            let size = CGSize(width: cellWidth, height: cellWidth * 0.92)
            layout.itemSize = size
            collection_MenuView.collectionViewLayout = layout
        }
        else{
            let layout =  UICollectionViewFlowLayout()
            layout.minimumLineSpacing = 14
            layout.minimumInteritemSpacing = 14
            layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
            let cellWidth = (kScreenSize.width - 128)/CGFloat(3.0)
            let size = CGSize(width: cellWidth, height: cellWidth * 0.92)
            layout.itemSize = size
            collection_MenuView.collectionViewLayout = layout
        }
        DispatchQueue.main.async {
            self.collection_MenuView.reloadData()
        }
    }
   
    open func showInView(_ view: UIView?, title: String, message: String){
        let count = dataSource.array_Permissions.count + 1
        
        let cellHeight =   (kScreenSize.width - 128)/CGFloat(3.0)
        let rowCount = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) )
        let ht_Menu = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) ) * Int(cellHeight) + 75 + ((rowCount - 1) * 15)
        let maxHeight = 0.75 * kScreenSize.height
        
        height_View.constant = Int(ht_Menu) < Int(maxHeight) ? CGFloat(ht_Menu) : maxHeight
        self.parentView = view
        self.layer.cornerRadius = 25
       
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
       
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
        kAppDelegate.window!.addSubview(self)
        
        
    }
    
    
   
    @IBAction func onMenu(_ sender: UIButton) {
        self.closeAlert()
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
                        delegate.onDashboardPopUpMenuClicked(sender)
                    }
                }
                
            }
        else{
            if let delegate = self.delegate{
                delegate.onDashboardPopUpMenuClicked(sender)
            }
        }
        
    }
    func getModuleId(tag: Int) -> Int{
        var id = 0
        switch tag {
        case 6:
            id = 1
        case  7:
            id = 2
        case 8:
            id = 3
        case 9:
            id = 4
        case 10:
            id = 5
        case 11:
            id = 6
        case 12:
            id = 32
        case 13:
            id = 33
        
        case 14:
            id = 34
        case 15:
            id = 50
        case 16:
            id = 47
        case 17:
            id = 56
        case 18:
            id = 61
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
    func closeAlert(){
        self.removeFromSuperview()
    }
    @IBAction func actionClose(_ sender: UIButton) {
        self.removeFromSuperview()
    }
    fileprivate func delay(_ delay:Double, closure:@escaping ()->()) {
        DispatchQueue.main.asyncAfter(
            deadline: DispatchTime.now() + Double(Int64(delay * Double(NSEC_PER_SEC))) / Double(NSEC_PER_SEC), execute: closure)
    }
}
class DataSource_DashboardPopUpMenu: NSObject, UICollectionViewDataSource, UICollectionViewDelegate {
    var  menu: DashboardPopUpView!
    var array_Permissions =  [PermissionModal]()
    var parentVc: UIViewController!
    var array_Modules = [ModulesModal]()
    var array_DashboardInfo = [DashboardInfo]()
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return array_Permissions.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath) as! MenuCollectionViewCell
     //   if indexPath.row < array_Permissions.count{
        let obj = self.array_Permissions[indexPath.item]
        let module = self.array_Modules.first(where:{ $0.id == Int(obj.module_id)})
        if IS_IPAD{
            cell.lbl_Heading.font = UIFont(name: "Helvetica", size: 15.0)!
        }
        else{
            cell.lbl_Heading.font = UIFont(name: "Helvetica", size: 11.0)!
        }
            let module_added = self.array_DashboardInfo.first(where:{ $0.id == Int(obj.module_id)})
            cell.view_Outer.backgroundColor = module_added == nil ?
            UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0) :
            UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
            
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
            let img = dict_Images["\(module!.id ?? 1)"]
           
            cell.img_Icon.image = UIImage(named: img!)
        }
        else{
           
            cell.img_Icon.image = UIImage(named:"announcement")
        }
           let tag = self.getTag(title: "\(module!.id ?? 0)")
        print(module!)
        //self.getTag(title: name ?? "")
            cell.btn_Icon.tag = self.getModuleId(tag: tag)
            
            cell.view_Outer.tag = indexPath.item
                //indexPath.item
            /*  }

        else if indexPath.row == array_Permissions.count{
             
               cell.btn_Icon.tag =   self.getTag(title: kFAQ)
               cell.view_Outer.tag = indexPath.item
               cell.lbl_Heading.text = kFAQ
               cell.img_Icon.image = UIImage(named:"faq")
           }
         else if indexPath.row == array_Permissions.count + 1{
               cell.btn_Icon.tag =   self.getTag(title: kSettings)
               cell.view_Outer.tag = indexPath.item
               cell.lbl_Heading.text = kSettings
               cell.img_Icon.image = UIImage(named:"settings_new")
           }
           else if indexPath.row == array_Permissions.count + 2{
               cell.btn_Icon.tag =   self.getTag(title: kLogout)
               cell.view_Outer.tag = indexPath.item
               cell.lbl_Heading.text = kLogout
               cell.img_Icon.image = UIImage(named:"logout")
           }*/
        if module_added == nil{
            cell.btn_Icon.addTarget(self, action: #selector(self.actionIcon(_:)), for: .primaryActionTriggered)
            let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
            cell.view_Outer.addGestureRecognizer(tap)
        }
        return cell
    }
    
  /*  func getTag(title: String) -> Int{
        var tag = 0
        switch title.trimmingTrailingSpaces {
        case kAnnouncement:
            tag = 6
        case kUnitTakeOver:
            tag = 7
        case kDefect:
            tag = 8
        case kJointInspection:
            tag = 9
        case kFacilities:
            tag = 10
        case kFeedback:
            tag = 11
        case kCondoDocuments:
            tag = 12
        case kResidentsFileUpload:
            tag = 13
       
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
        case kFAQ:
            tag = 19
        case kSettings:
            tag = 20
        case kLogout:
            tag = 21
        default:
            tag = 0
        }
        return tag
    }*/
    func getTag(title: String) -> Int{
        var tag = 0
        switch title.trimmingTrailingSpaces {
        case "1":
            tag = 6
        case "2":
            tag = 7
        case "3":
            tag = 8
        case "4":
            tag = 9
        case "5":
            tag = 10
        case "6":
            tag = 11
        case "32":
            tag = 12
        case "33":
            tag = 13
       
        case "34":
            tag = 14
        case "50":
            tag = 15
        case "47":
            tag = 16
        case "52", "56":
            tag = 17
        case "61":
            tag = 18
        case kFAQ:
            tag = 19
        case kSettings:
            tag = 20
        case kLogout:
            tag = 21
        case "76":
            tag = 22
        case "77":
            tag = 23
        case "80":
            tag = 24
        case "81":
            tag = 25
        default:
            tag = 0
        }
        return tag
    }
   
    
    func getModuleId(tag: Int) -> Int{
        var id = 0
        switch tag {
        case 6:
            id = 1
        case  7:
            id = 2
        case 8:
            id = 3
        case 9:
            id = 4
        case 10:
            id = 5
        case 11:
            id = 6
        case 12:
            id = 32
        case 13:
            id = 33
        
        case 14:
            id = 34
        case 15:
            id = 50
        case 16:
            id = 47
        case 17:
            id = 56
        case 18:
            id = 61
        case 22:
            id = 76
        case 23:
            id = 77
        case 24:
            id = 80
        case 25:
            id = 81
        default:
            id = 0
        }
        return id
    }
    @IBAction func actionAnnouncement(_ sender: UIButton){
        let announcementTVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementTableViewController") as! AnnouncementTableViewController
        self.parentVc.navigationController?.pushViewController(announcementTVC, animated: true)
    }
    @objc @IBAction func actionIcon(_ sender: UIButton){
        self.menu.onMenu(sender)
     
     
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
  

