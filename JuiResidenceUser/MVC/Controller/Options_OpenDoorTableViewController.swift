//
//  Options_OpenDoorTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 13/06/22.
//

import UIKit
import DropDown
class Options_OpenDoorTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_tableOuter: UIView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    var deviceData: DeviceListModalBase!
    var remoteDeviceData: RemoteDeviceListModalBase!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet  var arr_Views: [UIView]!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.isNavigationBarHidden = true
        if UserInfoModalBase.currentUser == nil
        {
            if let loadedObjects = loadUserInfo(forKey: USER_INFO) {
            UserInfoModalBase.currentUser = loadedObjects
            
        }
        }
        // Check the current status
        if NetworkMonitor.shared.isNetworkConnected {
            // Perform network-depetndent actions
        } else {
            print("No internet connection.")
           
            if let loadedUnitList = loadUnitListInfo(forKey: UNIT_INFO) {
                self.loadUnitInfoLocally(response: loadedUnitList)
            }
            if let loadedObjects = loadUserInfo(forKey: USER_INFO) {
                UserInfoModalBase.currentUser = loadedObjects
                self.loadUserInfoLocally()
            }
        }
        
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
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
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
         self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
        let profilePic = UserInfoModalBase.currentUser?.data.moreInfo.profile_picture ?? ""
        if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
           // self.imgView_Profile.af_setImage(withURL: url1)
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
      
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        for vw in arr_Views{
            vw.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            
            vw.layer.cornerRadius = 10.0
            vw.layer.masksToBounds = true
        }
     
    }
    func loadUserInfo(forKey key: String) -> UserInfoModalBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(UserInfoModalBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
    func loadUserInfoLocally(){
        if UserInfoModalBase.currentUser != nil{
            DispatchQueue.main.async{
                let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
                if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
                    self.imgView_Logo.af_setImage(withURL: url)
                }
               
            }
           
            let fname = UserInfoModalBase.currentUser?.data.user.name.capitalized ?? ""
            let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name.capitalized ?? ""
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
            
           let roleuser =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
            
            self.lbl_UserName.text = "\(fname) \(lname)"
            let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
            self.lbl_UserRole.text = roleNameuser
            
            
            
            
        }
    }
    func loadUnitListInfo(forKey key: String) -> UnitListBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(UnitListBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
    func loadUnitInfoLocally(response: UnitListBase){
       
            kArrayUnits = response.data.sorted(by: { $0.property < $1.property})
            kCurrentUnit = response.currentUnit
            kCurrentUnitId = "\(response.currentUnit.unit_id)"
            kCurrentUnit_Id = "\(response.currentUnit.unit_id)"
            kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
            UserDefaults.standard.setValue("\(response.currentUnit.unit_id)", forKey: "UnitId")
            UserDefaults.standard.synchronize()
            if kCurrentUnit != nil{
                self.lbl_SwitchProperty.text =  "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                var height = self.heightForView(text:"\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)", font:UIFont(name: "Lato-Bold", size: 16.0)!, width:kScreenSize.width - 270)
                height = height < 18 ? 18 : height
                //
                
                self.lbl_SwitchProperty.numberOfLines = 1
                self.lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
            }
        
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.default_bg ?? UserInfoModalBase.currentUser?.data.property.default_bg
        
        return imgdefault ?? ""
    }
   
    
    
    //MARK: BUTTON ACTIONS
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
    @IBAction func actionRemoteOpen(_ sender: UIButton){
       // getThinmooDevicesList(isBluetooth: false)
        let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
        deviceTVC.isBluetooth = false
        self.navigationController?.pushViewController(deviceTVC, animated: true)
      
    }
    @IBAction func actionBluetoothOpen(_ sender: UIButton){
        //getThinmooDevicesList(isBluetooth: true)
        let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
        deviceTVC.isBluetooth = true
        self.navigationController?.pushViewController(deviceTVC, animated: true)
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
        self.navigationController?.popViewController(animated: true)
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
    //MARK: ******  PARSING *********
   /*
    func getThinmooDevicesList(isBluetooth: Bool){
        ActivityIndicatorView.show("Loading")
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_AuthorizedDevices(isBluetooth: isBluetooth, parameters: ["user_id": userId, "property":propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                
                if isBluetooth{
                if let response = (result as? DeviceListModalBase){
                    
                    self.deviceData = response
                    let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
                    deviceTVC.isBluetooth = isBluetooth
                    deviceTVC.deviceData = response
                    self.navigationController?.pushViewController(deviceTVC, animated: true)
                }
                }
                else{
                    if let response = (result as? RemoteDeviceListModalBase){
                        self.remoteDeviceData = response
                        let deviceTVC = kStoryBoardMain.instantiateViewController(identifier: "ThinmooDeviceListTableViewController") as! ThinmooDeviceListTableViewController
                        deviceTVC.isBluetooth = isBluetooth
                        deviceTVC.remoteDeviceData = response
                        self.navigationController?.pushViewController(deviceTVC, animated: true)
                    }
                }
                 
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
        })
    }
    */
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

    
extension Options_OpenDoorTableViewController: PopUpMenuDelegate{
    func onCloseClicked(_ sender: UIButton) {
        self.popUpMenu.closeAlert()
    }
    
    func onPopUpMenuClicked(_ sender: UIButton) {
        switch sender.tag {
        case 6:
             
            self.actionAnnouncement(sender)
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
             break
        case 18:
            self.actionInvoiceSummary(sender)
            
            break
        case 20:
             
            self.goToSettings()
        case 21:
             actionLogout(sender)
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
extension Options_OpenDoorTableViewController: MenuViewDelegate{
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
