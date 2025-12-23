//
//  NotificationSettingsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 22/01/24.
//

import UIKit
import DropDown
class NotificationSettingsTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
   
    @IBOutlet weak var view_Background: UIView!
   
    @IBOutlet weak var switch_Anouncement: UISwitch!
    @IBOutlet weak var switch_Facilities: UISwitch!
    @IBOutlet weak var switch_Feedback: UISwitch!
    @IBOutlet weak var switch_DigitalAccess: UISwitch!
    @IBOutlet weak var switch_VisitorMgmt: UISwitch!
    @IBOutlet weak var switch_ResidentMgmt: UISwitch!
    @IBOutlet weak var switch_Eforms: UISwitch!
    @IBOutlet weak var switch_KeyCollection: UISwitch!
    @IBOutlet weak var switch_Defect: UISwitch!
    @IBOutlet weak var switch_FileUpload: UISwitch!
//tt  
    @IBOutlet weak var switch_ResiChat: UISwitch!
 // 
    @IBOutlet weak var switch_MarketPlace: UISwitch!
    
    
    let alertView: AlertView = AlertView.getInstance
    
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
         self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
        let profilePic = UserInfoModalBase.currentUser?.data.moreInfo.profile_picture ?? ""
       
        let role = UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
        let roleName =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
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
      
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        
        
       
    }
   
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.showBottomMenu()
        getNoficationSettings()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let rowHt =  super.tableView(tableView, heightForRowAt: indexPath)
        
        switch indexPath.row {
        case 1:
            let obj = global_array_Permissions.first(where: {$0.module_id == "1"})
            return obj == nil ? 0 : rowHt
        case 2:
            let obj = global_array_Permissions.first(where: {$0.module_id == "2"})
            return obj == nil ? 0 : rowHt
        
        case 3:
            let obj = global_array_Permissions.first(where: {$0.module_id == "3"})
            return obj == nil ? 0 : rowHt
        case 4:
            let obj = global_array_Permissions.first(where: {$0.module_id == "6"})
            return obj == nil ? 0 : rowHt
        case 5:
            let obj = global_array_Permissions.first(where: {$0.module_id == "5"})
            return obj == nil ? 0 : rowHt
        case 6:
            let obj = global_array_Permissions.first(where: {$0.module_id == "61"})
            return obj == nil ? 0 : rowHt
        case 7:
            let obj = global_array_Permissions.first(where: {$0.module_id == "34"})
            return obj == nil ? 0 : rowHt
        case 8:
            let obj = global_array_Permissions.first(where: {$0.module_id == "50"})
            return obj == nil ? 0 : rowHt
        case 9:
            let obj = global_array_Permissions.first(where: {$0.module_id == "33"})
            return obj == nil ? 0 : rowHt
        case 10:
            let obj = global_array_Permissions.first(where: {$0.module_id == "47"})
            return obj == nil ? 0 : rowHt
        case 11:
            let obj = global_array_Permissions.first(where: {$0.module_id == "76"})
            return obj == nil ? 0 : rowHt
        case 12:
            let obj = global_array_Permissions.first(where: {$0.module_id == "77"})
            return obj == nil ? 0 : rowHt
        
        
        default:
            return super.tableView(tableView, heightForRowAt: indexPath)
       
        }
        
        //return super.tableView(tableView, heightForRowAt: indexPath)
   
        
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.default_bg ?? ""
        return imgdefault
    }
    //MARK: ******  PARSING *********
    func getNoficationSettings(){
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let userInfoId = UserInfoModalBase.currentUser?.data.user.userinfo.id ?? 0
       // ActivityIndicatorView.show("Loading")
        ApiService.getNotificationSettings(parameters: ["user": userId,"user_info_id":userInfoId], completion: { status, result, error in
            
       
          //  ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let loginBase = (result as? NotificationSettingsModal){
                    if loginBase.response == 1{
                        let data = loginBase.data
                        self.switch_Anouncement.isOn = data?.announcement == 1
                        self.switch_Defect.isOn = data?.defect == 1
                        self.switch_Eforms.isOn = data?.eforms == 1
                        self.switch_Feedback.isOn = data?.feedback == 1
                        self.switch_Facilities.isOn = data?.facility == 1
                        self.switch_FileUpload.isOn = data?.resident_file_upload == 1
                        self.switch_VisitorMgmt.isOn = data?.visitor_management == 1
                        self.switch_ResidentMgmt.isOn = data?.resident_management == 1
                        self.switch_DigitalAccess.isOn = data?.face_id_upload == 1
                        self.switch_KeyCollection.isOn = data?.key_collection == 1
                   //tt   
                        self.switch_MarketPlace.isOn = data?.marketplace == 1
                        self.switch_ResiChat.isOn = data?.resichat == 1
                    }
                    else{
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    
    func updateNoficationSettings(){
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let userInfoId = UserInfoModalBase.currentUser?.data.user.userinfo.id ?? 0
        let accId =  UserInfoModalBase.currentUser?.data.user.account_id ?? 0
        let announcement = switch_Anouncement.isOn ? 1 : 0
        let key_collection = switch_KeyCollection.isOn ? 1 : 0
        let defect = switch_Defect.isOn ? 1 : 0
        let feedback = switch_Feedback.isOn ? 1 : 0
        let facility = switch_Facilities.isOn ? 1 : 0
        let resident_management = switch_ResidentMgmt.isOn ? 1 : 0
        let visitor_management = switch_VisitorMgmt.isOn ? 1 : 0
        let face_id_upload = switch_DigitalAccess.isOn ? 1 : 0
        let resident_file_upload = switch_FileUpload.isOn ? 1 : 0
        let eforms = switch_Eforms.isOn ? 1 : 0
     //tt 
        let resichat = switch_ResiChat.isOn ? 1 : 0
     // 
        let marketplace = switch_MarketPlace.isOn ? 1 : 0
       // ActivityIndicatorView.show("Loading")
        ApiService.updateNotificationSettings(parameters: ["user": userId,"user_info_id":userInfoId,
                                                           "account_id": accId,
                                                           "announcement": announcement,
                                                           "key_collection": key_collection,
                                                           "defect": defect,
                                                           "feedback": feedback,
                                                           "facility": facility,
                                                           "resident_management" : resident_management,
                                                           "visitor_management" : visitor_management,
                                                           "face_id_upload" : face_id_upload,
                                                           "resident_file_upload" : resident_file_upload,
                                                           "eforms" : eforms,
                                                           "resichat" : resichat,
                                                           "marketplace" : marketplace
                                                           
                                                          
                                                          ], completion: { status, result, error in
            
       
          //  ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let loginBase = (result as? NotificationSettingsModal){
                    if loginBase.response == 1{
                        let data = loginBase.data
                       
                    }
                    else{
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    //MARK: UIButton Action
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
                kCurrentUnitId = "\(kArrayUnits[index].id)"
                kCurrentUnit_Id = "\(kArrayUnits[index].unit_id)"
                
                self.switchUnitForUser()
                
                self.navigationController?.popToRootViewController(animated: true)
            }
        }
    }
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionSettings(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
//        alertView.delegate = self
//        alertView.showInView(self.view_Background, title: "Are you sure you want to\n leave this page?\nYour changes would not\n be saved.", okTitle: "Back", cancelTitle: "Yes")
//
    }
    @IBAction func actionChangeSwitch(_ sender: UISwitch){
       // sender.isOn = !sender.isOn
        self.updateNoficationSettings()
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
          //  UserDefaults.standard.set(nil, forKey: kUserDetails)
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
        let condoTVC = kStoryBoardMain.instantiateViewController(identifier: "CondoDocListTableViewController") as! CondoDocListTableViewController
        self.navigationController?.pushViewController(condoTVC, animated: true)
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

extension NotificationSettingsTableViewController: PopUpMenuDelegate{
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
            break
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
             
            self.popUpMenu.closeAlert()
        case 21:
             
            self.actionLogout(sender)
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
extension NotificationSettingsTableViewController: MenuViewDelegate{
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
extension NotificationSettingsTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
