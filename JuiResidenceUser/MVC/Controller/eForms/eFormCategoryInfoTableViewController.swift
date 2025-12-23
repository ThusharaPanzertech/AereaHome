//
//  eFormCategoryInfoTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 19/01/22.
//

import UIKit
import DropDown
class eFormCategoryInfoTableViewController: NewBaseTableViewController {
    
    var eForm : eFormList!//String!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    
     //Outlets
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_eFormInfo: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_SubTitle: UILabel!
    @IBOutlet weak var btn_Next: UIButton!
  //  @IBOutlet weak var btn_SubmittedList: UIButton!
     @IBOutlet weak var view_Background: UIView!
    
     @IBOutlet weak var imgView_Profile: UIImageView!
     var unitsData = [String: String]()
    var eFormDetail: eFormDetailModalBase!
     override func viewDidLoad() {
         super.viewDidLoad()
       let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
       let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
       let role =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
       let roleName =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
       view_SwitchProperty.layer.borderColor = themeColor.cgColor
        view_SwitchProperty.layer.borderWidth = 1.0
        view_SwitchProperty.layer.cornerRadius = 10.0
        view_SwitchProperty.layer.masksToBounds = true
        lbl_SwitchProperty.textAlignment = .center
       lbl_SwitchProperty.lineBreakMode = .byWordWrapping
        lbl_SwitchProperty.numberOfLines = 1
        lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
        if kCurrentUnit != nil{
            self.lbl_SwitchProperty.text =  "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
            var height = self.heightForView(text:"\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)", font:UIFont(name: "Lato-Bold", size: 16.0)!, width:kScreenSize.width - 270)
            height = height < 18 ? 18 : height
             let ht = height + 12
                         //ht_SwitchView.constant = ht > 30 ?  51 : 30
                         self.lbl_SwitchProperty.numberOfLines = 1
        lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
        }
         imgView_Profile.addborder(radius: 25.0)
      
       let profilePic = UserInfoModalBase.currentUser?.data.moreInfo.profile_picture ?? ""
       if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
           self.imgView_Profile.af_setImage(
                       withURL: url1,
                       placeholderImage: UIImage(named: "avatar"),
                       filter: nil,
                       imageTransition: .crossDissolve(0.2)
                   )
       }
       else{
           self.imgView_Profile.image = UIImage(named: "avatar")
       }
         let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
         if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
             self.imgView_Logo.af_setImage(withURL: url)
               
         }
        
  //      btn_SubmittedList.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
  //      btn_SubmittedList.layer.cornerRadius = 8.0
        btn_Next.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        btn_Next.layer.cornerRadius = 8.0
         view_Background.layer.cornerRadius = 25.0
         view_Background.layer.masksToBounds = true
        
        var title = ""
        var subtitle = ""
        switch eForm.form.gettype.name {
        case kMovingInOut:
            title = kMovingInOut.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident & appointed mover)"
            break
        case kRenovationWork:
            title = kRenovationWork.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident & appointed contractor)"
            break
        case kResidentAccessCard:
            title = kResidentAccessCard.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by owner)"
            break
        case kVehicleRegistration:
            title = kVehicleRegistration.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by owner)"
        case kChangeMail:
            title = kChangeMail.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident)"
            break
        case kUpdateParticulars:
            title = kUpdateParticulars.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident)"
            break
        default:
            break
        }
        self.lbl_Title.text = title
        self.lbl_SubTitle.text = subtitle
        
        let htmlData = NSString(string:eForm.form.general_info).data(using: String.Encoding.unicode.rawValue)
         
         let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
         
         let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
         
         attributedString.addAttribute(NSAttributedString.Key.font,
                                       value: UIFont(name: "Helvetica", size: 15.0)!,
                                       range: NSRange(location: 0, length: attributedString.length))
         attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                       value: UIColor.black,
                                       range: NSRange(location: 0, length: attributedString.length))
         
        //lbl_eFormInfo.text = eForm.form.general_info
        var height: CGFloat!
        if isValidHtmlString(eForm.form.general_info) == true{
            lbl_eFormInfo.attributedText = attributedString
            height =  attributedString.height(containerWidth: kScreenSize.width - 80)
        }
        else{
            lbl_eFormInfo.text = eForm.form.general_info
            height = self.heightForView(text:"\(eForm.form.general_info)", font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 70)
        }
        
     }
   

     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       if indexPath.row == 1{
        var height: CGFloat!
        let htmlData = NSString(string:eForm.form.general_info).data(using: String.Encoding.unicode.rawValue)
         
         let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
         
         let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
         
         attributedString.addAttribute(NSAttributedString.Key.font,
                                       value: UIFont(name: "Helvetica", size: 15.0)!,
                                       range: NSRange(location: 0, length: attributedString.length))
         attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                       value: UIColor.black,
                                       range: NSRange(location: 0, length: attributedString.length))
       
        if isValidHtmlString(eForm.form.general_info) == true{
            height =  attributedString.height(containerWidth: kScreenSize.width - 80)
        }
        else{
            height = self.heightForView(text:"\(eForm.form.general_info)", font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 70)
        }
           return height + 300
       }
       return super.tableView(tableView, heightForRowAt: indexPath)
    }
     override func viewWillAppear(_ animated: Bool) {
         super.viewWillAppear(animated)
         lbl_SwitchProperty.text = kCurrentUnitName
        getEFormDetail()
         self.showBottomMenu()
     }
     override func viewWillDisappear(_ animated: Bool) {
         super.viewWillDisappear(animated)
         
         self.closeMenu()
     }
     func showBottomMenu(){
         
          menu.delegate = self
        popUpMenu.delegate = self
         menu.showInView(self.view, title: "", message: "")
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
     }
     func closeMenu(){
         menu.removeView()
     }
     override func getBackgroundImageName() -> String {
         let imgdefault = ""//UserInfoModalBase.currentUser?.data.property.defect_bg ?? ""
         return imgdefault
     }
     //MARK: ******  PARSING *********
    func getEFormDetail(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        let typeId = eForm.form.gettype.id
        ApiService.get_eformDetail(parameters: ["property":propertyId, "id" : typeId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? eFormDetailModalBase){
                    self.eFormDetail = response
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
   
     //MARK: UIBUTTON ACTIONS
   
    @IBAction func actionSwitchUnit(_ sender:UIButton) {
        if switchCount > 4{
            self.displayErrorAlert(alertStr: "Unfortunately, you have reached the limit to switch unit. Kindly try switching again after a minute..", title: "")
        }
        else{
            let dropDown_Unit = DropDown()
            dropDown_Unit.anchorView = sender // UIView or UIBarButtonItem
            dropDown_Unit.dataSource = kArrayUnits.map { "\($0.property),\($0.building),#\($0.unit)" }// Array(unitsData.values)
            dropDown_Unit.show()
            dropDown_Unit.selectionAction = { [unowned self] (index: Int, item: String) in
                lbl_SwitchProperty.text = item
                kCurrentUnitName = item
                lbl_SwitchProperty.text = kCurrentUnitName
                kCurrentUnitId = "\(kArrayUnits[index].id)"
                kCurrentUnit_Id = "\(kArrayUnits[index].unit_id)"
                
                self.switchUnitForUser()
                
                self.navigationController?.popToRootViewController(animated: true)
            }
        }
    }
    @IBAction func actionSubmittedList(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        infoVC.formName = eForm.form.gettype.name
        infoVC.unitsData = self.unitsData
        infoVC.eForm = self.eForm
        infoVC.eFormDetail = self.eFormDetail
       
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionNext(_ sender: UIButton){
        switch eForm.form.gettype.name {
        case kMovingInOut:
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "MoveInOutTableViewController") as! MoveInOutTableViewController
            infoVC.eForm = eForm.form.gettype.name
            infoVC.eFormDetail = self.eFormDetail
            self.navigationController?.pushViewController(infoVC, animated: true)
        case kRenovationWork:
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "RenovationTableViewController") as! RenovationTableViewController
            infoVC.eForm = eForm.form.gettype.name
            infoVC.eFormDetail = self.eFormDetail
            self.navigationController?.pushViewController(infoVC, animated: true)
        case kResidentAccessCard:
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "ResidentAccessCardTableViewController") as! ResidentAccessCardTableViewController
            infoVC.eForm = eForm.form.gettype.name
            infoVC.eFormDetail = self.eFormDetail
            self.navigationController?.pushViewController(infoVC, animated: true)
        case kVehicleRegistration:
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "VehicleIUTableViewController") as! VehicleIUTableViewController
            infoVC.eForm = eForm.form.gettype.name
            infoVC.eFormDetail = self.eFormDetail
            self.navigationController?.pushViewController(infoVC, animated: true)
        case kChangeMail:
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "MailingAddressTableViewController") as! MailingAddressTableViewController
            infoVC.eForm = eForm.form.gettype.name
            infoVC.eFormDetail = self.eFormDetail
            self.navigationController?.pushViewController(infoVC, animated: true)
        case kUpdateParticulars:
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateParticularsTableViewController") as! UpdateParticularsTableViewController
            infoVC.eForm = eForm.form.gettype.name
            infoVC.eFormDetail = self.eFormDetail
            self.navigationController?.pushViewController(infoVC, animated: true)
        default:
            break
        }
       
        
    }
     //MARK: MENU ACTIONS
    @IBAction func actionNotification(_ sender: UIButton){
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: NotificationsTableViewController.self) {
                controller = cntroller
                break
            }
        }
        if controller != nil{
            self.navigationController!.popToViewController(controller, animated: true)
        }
        else{
            let inboxTVC = kStoryBoardMain.instantiateViewController(identifier: "NotificationsTableViewController") as! NotificationsTableViewController
            self.navigationController?.pushViewController(inboxTVC, animated: true)
        }
    }
    @IBAction func actionMore(_ sender: UIButton){
        self.popUpMenu.showInView(self.view, title: "", message: "")
    }
    @IBAction func actionInvoiceSummary(_ sender: UIButton){
        let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceSummaryTableViewController") as! InvoiceSummaryTableViewController
        self.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
      
    }
    @IBAction func actionInbox(_ sender: UIButton){
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: InboxTableViewController.self) {
                controller = cntroller
                break
            }
        }
        if controller != nil{
            self.navigationController!.popToViewController(controller, animated: true)
        }
        else{
            let inboxTVC = kStoryBoardMain.instantiateViewController(identifier: "InboxTableViewController") as! InboxTableViewController
            self.navigationController?.pushViewController(inboxTVC, animated: true)
        }
   }
    @IBAction func actionBookings(_ sender: UIButton){
        let bookingsTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "BookingsSummaryTableViewController") as! BookingsSummaryTableViewController
        self.navigationController?.pushViewController(bookingsTVC, animated: true)
    }
    @IBAction func actionChat(_ sender: UIButton){
        let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ChatSummaryTableViewController") as! ChatSummaryTableViewController
        self.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
    }
    
    @IBAction func actionMarketPlace(_ sender: UIButton){
        let marketPlaceTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MarketPlaceTableViewController") as! MarketPlaceTableViewController
        self.navigationController?.pushViewController(marketPlaceTVC, animated: true)
    }
    @IBAction func actionMagazine(_ sender: UIButton){
        let magazineTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MagazineSummaryTableViewController") as! MagazineSummaryTableViewController
        self.navigationController?.pushViewController(magazineTVC, animated: true)
    }
    @IBAction func actionUserGuide(_ sender: UIButton){
       getUserGuideList()
    }
    @IBAction func actionLogout(_ sender: UIButton){
       let alert = UIAlertController(title: "Are you sure you want to logout?", message: "", preferredStyle: UIAlertController.Style.alert)
       alert.addAction(UIAlertAction(title: "Logout", style: .default, handler: { action in
            UserDefaults.standard.removeObject(forKey: "UserId")
        //    UserDefaults.standard.removeObject(forKey: "AccessToken")
       //    UserDefaults.standard.set(nil, forKey: kUserDetails)
           kAppDelegate.updateLogoutLogs()
           kAppDelegate.setLogin()
       }))
       alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { action in
          
       }))
       self.present(alert, animated: true, completion: nil)
   }
   @IBAction func actionAnnouncement(_ sender: UIButton){
       let announcementTVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementTableViewController") as! AnnouncementTableViewController
       self.navigationController?.pushViewController(announcementTVC, animated: true)
   }
   @IBAction func actionAppointmemtUnitTakeOver(_ sender: UIButton){
       self.checkAppointmentStatus(type: .unitTakeOver)
   }
   @IBAction func actionDefectList(_ sender: UIButton){
       let defectListTVC = kStoryBoardMain.instantiateViewController(identifier: "DefectsSummaryTableViewController") as! DefectsSummaryTableViewController
       self.navigationController?.pushViewController(defectListTVC, animated: true)
   }
   @IBAction func actionAppointmentJointInspection(_ sender: UIButton){
       self.checkAppointmentStatus(type: .jointInspection)
   }
   @IBAction func actionFacilityBooking(_ sender: UIButton){
       let facilityBookingTVC = kStoryBoardMain.instantiateViewController(identifier: "FacilitySummaryTableViewController") as! FacilitySummaryTableViewController
       self.navigationController?.pushViewController(facilityBookingTVC, animated: true)
   }
   @IBAction func actionFeedback(_ sender: UIButton){
       let feedbackTVC = kStoryBoardMain.instantiateViewController(identifier: "FeedbackSummaryTableViewController") as! FeedbackSummaryTableViewController
       self.navigationController?.pushViewController(feedbackTVC, animated: true)
   }
   @IBAction func actionFAQ(_ sender: UIButton){
       let faqTVC = kStoryBoardMain.instantiateViewController(identifier: "FAQListTableViewController") as! FAQListTableViewController
       self.navigationController?.pushViewController(faqTVC, animated: true)
   }
   @IBAction func actionCondo(_ sender: UIButton){
    var controller: UIViewController!
    for cntroller in self.navigationController!.viewControllers as Array {
        if cntroller.isKind(of: CondoDocListTableViewController.self) {
            controller = cntroller
            break
        }
    }
    if controller != nil{
        self.navigationController!.popToViewController(controller, animated: true)
    }
    else{
        self.navigationController?.popViewController(animated: true)
    }
   }
   @IBAction func actionResidents(_ sender: UIButton){
       let condoTVC = kStoryBoardMain.instantiateViewController(identifier: "FileSummaryTableViewController") as! FileSummaryTableViewController
       self.navigationController?.pushViewController(condoTVC, animated: true)
     }
   @IBAction func actionVisitorSummary(_ sender: UIButton){
       let visitorsSummaryTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorsSummaryTableViewController") as! VisitorsSummaryTableViewController
       self.navigationController?.pushViewController(visitorsSummaryTVC, animated: true)
     
   }
    @IBAction func actionSubmittedEForms(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
   @IBAction func actionFaceRecognition(_ sender: UIButton){
       let faceRecognitionTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ViewFacesTableViewController") as! ViewFacesTableViewController
       self.navigationController?.pushViewController(faceRecognitionTVC, animated: true)
     
   }
   func goToSettings(){
       let settingsTVC = kStoryBoardMain.instantiateViewController(identifier: "SettingsTableViewController") as! SettingsTableViewController
       self.navigationController?.pushViewController(settingsTVC, animated: true)
   }
    func getThinmooDevices(){
        let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "Options_OpenDoorTableViewController") as! Options_OpenDoorTableViewController
        self.navigationController?.pushViewController(deviceTVC, animated: true)
    }
   func checkAppointmentStatus(type: Appointment){
       ActivityIndicatorView.show("Loading")
       let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
       ApiService.check_Appointment(type: type,parameters: ["user":userId], completion: { status, result, error in
          
           ActivityIndicatorView.hiding()
           if status  && result != nil{
               if let response = (result as? AppointmentModalBase){
                   if response.data ==  nil{
                       let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentUnitTakeOverTableViewController") as! AppointmentUnitTakeOverTableViewController
                       appointmentTVC.appointment = type
                       self.navigationController?.pushViewController(appointmentTVC, animated: true)
                   }
                   else{
                       let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentDetailsTableViewController") as! AppointmentDetailsTableViewController
                       appointmentTVC.appointment = type
                       appointmentTVC.appointmentData = response.data
                       appointmentTVC.notes = type == .unitTakeOver ? response.data.property.takeover_notes :
                           response.data.property.inspection_notes
                       self.navigationController?.pushViewController(appointmentTVC, animated: true)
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
extension eFormCategoryInfoTableViewController: PopUpMenuDelegate{
    func onCloseClicked(_ sender: UIButton) {
        self.popUpMenu.closeAlert()
    }
    
    func onPopUpMenuClicked(_ sender: UIButton) {
        switch sender.tag {
        case 6:
             
            self.actionAnnouncement(sender)
            break
        case 7:
             
            self.actionAppointmemtUnitTakeOver(sender)
            break
        case 8:
             
            self.actionDefectList(sender)
            break
        case 9:
             
            self.actionAppointmentJointInspection(sender)
            break
        case 10:
             
            self.actionFacilityBooking(sender)
            break
        case 11:
             
            self.actionFeedback(sender)
            break
        case 19:
             
            self.actionFAQ(sender)
        case 12:
             
            self.actionCondo(sender)
            break
        case 13:
             
            self.actionResidents(sender)
            break
        case 14:
             
            self.actionVisitorSummary(sender)
            break
        case 15:
             
            self.actionFaceRecognition(sender)
            break
        case 16:
             
            self.actionSubmittedEForms(sender)
        case 17:
             
            self.getThinmooDevices()
        case 18:
            self.actionInvoiceSummary(sender)
            
            break
        case 20:
             
            self.goToSettings()
        case 21:
             
            self.actionLogout(sender )
        case 22:
            self.actionChat(sender)
        case 23:
            self.actionMarketPlace(sender)
        case 24:
            self.actionMagazine(UIButton())
        case 25:
            self.actionUserGuide(UIButton())
       
        default:
            break
        }
    }
    }
extension eFormCategoryInfoTableViewController: MenuViewDelegate{
   func onMenuClicked(_ sender: UIButton) {
       switch sender.tag {
       case 1:
            
           self.navigationController?.popToRootViewController(animated: true)
           break
       case 2:
           actionNotification(sender)
           
           break
       case 3:
            
           self.actionMore(sender)
           break
       case 4:
            
           actionBookings(sender)
           break
       case 5:
            
          actionInbox(sender)
           break
   
       default:
           break
       }
   }
   
  
   
   
}
