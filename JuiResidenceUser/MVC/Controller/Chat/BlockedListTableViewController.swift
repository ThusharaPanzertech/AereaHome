//
//  BlockedListTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 19/09/23.
//

import UIKit
import DropDown
class BlockedListTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_BlockedList: UITableView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var view_Background: UIView!
    var dataSource = DataSource_BlockedList()
    var array_BlockedLists = [ChatterboxBlockedData]()
    var array_MarketPlaceBlockedLists = [MarketPlaceBlockedData]()
    var userIdToUnblock = 0
    var isFromChatterBox : Bool!
  //  var array_AnnouncementViewStatus = [ViewStatusList]()
    var tableHeight: CGFloat = 0
    var heightSet = false
    override func viewDidLoad() {
        super.viewDidLoad()
        
        lbl_Title.text = isFromChatterBox ? "ResiChat - Blocked List" : "Market Place - Blocked List"
        
        table_BlockedList.backgroundColor = .clear
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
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
        table_BlockedList.dataSource = dataSource
        table_BlockedList.delegate = dataSource
        dataSource.parentVc = self
        dataSource.isFromChatterBox = self.isFromChatterBox
        //   self.table_Announcement.addObserver(self, forKeyPath: "contentSize", options: NSKeyValueObservingOptions.new, context: nil)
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
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.lbl_NoRecords.isHidden = true
        if isFromChatterBox == true{
            self.getUserList()
        }
        else{
            getMarketPlaceBlockedList()
        }
        self.showBottomMenu()
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    func showBottomMenu(){
        
         menu.delegate = self
        popUpMenu.delegate = self
        menu.showInView(self.view, title: "", message: "")
    }
    func closeMenu(){
        menu.removeView()
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.announcement_bg ?? ""
        return imgdefault
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)

        
       }
        
    
    //MARK: ******  PARSING *********
    
    func getMarketPlaceBlockedList(){
        self.array_MarketPlaceBlockedLists.removeAll()
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        //
        ApiService.get_MarketPlaceBlockedList(parameters: ["user_id":userId ?? "0"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? MarketPlaceBlockedListBase){
                    
                    self.array_MarketPlaceBlockedLists = response.data
                    self.dataSource.array_MarketPlaceBlockedLists = self.array_MarketPlaceBlockedLists
                     
                     if self.array_MarketPlaceBlockedLists.count == 0{
                         self.lbl_NoRecords.isHidden = false
                     }
                     else{
                         self.lbl_NoRecords.isHidden = true
                     }
                    self.table_BlockedList.reloadData()
                    self.tableView.reloadData()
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
   
    func getUserList(){
        self.array_BlockedLists.removeAll()
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        //
        ApiService.get_BlockedList(parameters: ["user_id":userId ?? "0"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ChatterboxBlockedListBase){
                    let array_Users = response.data
                    if(array_Users.count > 0){
                        for data in array_Users{
                            if data.block_status == 1{
                                self.array_BlockedLists.append(data)
                            }
                        }
                       
                          //  self.array_Announcements = self.array_Announcements.sorted(by: { $0.view_status < $1.view_status })
                        
                    }
                   // self.array_AnnouncementViewStatus = response.lists
                    self.dataSource.array_BlockedLists = self.array_BlockedLists
                 //   self.dataSource.array_AnnouncementViewStatus = self.array_AnnouncementViewStatus
                     if self.array_BlockedLists.count == 0{
                         self.lbl_NoRecords.isHidden = false
                     }
                     else{
                         self.lbl_NoRecords.isHidden = true
                     }
                    self.table_BlockedList.reloadData()
                    self.tableView.reloadData()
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
   
    func unblockUser(){
        ActivityIndicatorView.show("Loading")
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        if isFromChatterBox{
            ApiService.unblock_ChatterboxUser(parameters: ["user_id": userId,"block_user_id": self.userIdToUnblock,"remark": "not spam"], completion: { status, result, error in
                
                ActivityIndicatorView.hiding()
                if status  && result != nil{
                    if let response = (result as? FaceUpdateModal){
                        if response.response == 1{
                            
                            DispatchQueue.main.async {
                                self.alertView_message.delegate = self
                                self.alertView_message.showInView(self.view_Background, title: "User has been Unblocked", okTitle: "Home", cancelTitle: "View Blocked List")
                            }
                        }
                        else{
                            self.displayErrorAlert(alertStr: "", title: response.message)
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
        else{
            ApiService.unblock_MarketPlaceUser(parameters: ["user_id": userId,"blocked_user_id": self.userIdToUnblock], completion: { status, result, error in
                
                ActivityIndicatorView.hiding()
                if status  && result != nil{
                    if let response = (result as? FaceUpdateModal){
                        if response.response == 1{
                            
                            DispatchQueue.main.async {
                                self.alertView_message.delegate = self
                                self.alertView_message.showInView(self.view_Background, title: "User has been Unblocked", okTitle: "Home", cancelTitle: "View Blocked List")
                            }
                        }
                        else{
                            self.displayErrorAlert(alertStr: "", title: response.message)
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
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2{
            let count  =  isFromChatterBox ?   array_BlockedLists.count : array_MarketPlaceBlockedLists.count
            return CGFloat((count * 100) + 300)
           // return tableHeight > 0 ?  tableHeight + 230 :  super.tableView(tableView, heightForRowAt: indexPath)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    func showUnblockAlert(name : String){
        let msg = IS_IPAD ? "Are you sure you want to unblock \(name)?" : "Are you sure you want to\n unblock \(name)?"
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    //MARK: MENU ACTIONS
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
     @IBAction func actionMore(_ sender: UIButton){
        self.popUpMenu.showInView(self.view, title: "", message: "")
    }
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
       
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: ChatSummaryTableViewController.self) {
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
           // UserDefaults.standard.removeObject(forKey: "AccessToken")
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
class DataSource_BlockedList: NSObject, UITableViewDataSource, UITableViewDelegate {

    var array_BlockedLists =  [ChatterboxBlockedData]()
    var array_MarketPlaceBlockedLists = [MarketPlaceBlockedData]()
    var parentVc: UIViewController!
    var isFromChatterBox : Bool!
        //["The wait is over!", "How to safeguard yourself from COVID 19?", "Dos and Donts for renovations."]

func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return  isFromChatterBox ?   array_BlockedLists.count : array_MarketPlaceBlockedLists.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "blockedCell") as! BlockedUserTableViewCell
        
        if isFromChatterBox{
            let data = array_BlockedLists[indexPath.row]
            let profilePic = data.profile_picture
            cell.lbl_Username.text = "\(data.first_name) \(data.last_name)"
            if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                cell.imgView_User.af_setImage(
                    withURL: url1,
                    placeholderImage: UIImage(named: "avatar"),
                    filter: nil,
                    imageTransition: .crossDissolve(0.2)
                )
            }
            else{
                cell.imgView_User.image = UIImage(named: "avatar")
            }
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yyyy HH:mm"
            let date = formatter.date(from: data.blocked_date)
            formatter.dateFormat = "dd/MM/yy hh:mm a"
            if date != nil{
                cell.lbl_Time.text = "Blocked On: \(formatter.string(from: date ?? Date()))"
            }
            else{
                cell.lbl_Time.text = "Blocked On: -"
            }
        }
        else{
            let data = array_MarketPlaceBlockedLists[indexPath.row]
            cell.lbl_Username.text = "\(data.first_name) \(data.last_name)"
            let profilePic = data.profile_picture
            if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                cell.imgView_User.af_setImage(
                    withURL: url1,
                    placeholderImage: UIImage(named: "avatar"),
                    filter: nil,
                    imageTransition: .crossDissolve(0.2)
                )
            }
            else{
                cell.imgView_User.image = UIImage(named: "avatar")
            }
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yyyy HH:mm"
            let date = formatter.date(from: data.blocked_date)
            formatter.dateFormat = "dd/MM/yy hh:mm a"
            if date != nil{
                cell.lbl_Time.text = "Blocked On: \(formatter.string(from: date ?? Date()))"
            }
            else{
                cell.lbl_Time.text = "Blocked On: -"
            }
        }
        
        
        
        cell.btn_Unblock.tag = indexPath.row
        cell.btn_Unblock.addTarget(self, action: #selector(self.actionUnblock(_:)), for: .touchUpInside)
        cell.selectionStyle = .none
        cell.imgView_User.addborder(radius: 30.0)
      
       
       
            cell.view_Outer.layer.cornerRadius = 10.0
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
      
            return cell
      
    }
    @IBAction func actionUnblock(_ sender: UIButton){
        if self.isFromChatterBox == true{
            let data = array_BlockedLists[sender.tag]
            let name = "\(data.first_name) \(data.last_name)"
            (self.parentVc as! BlockedListTableViewController).userIdToUnblock = array_BlockedLists[sender.tag].user_id
            (self.parentVc as! BlockedListTableViewController).showUnblockAlert(name: name)
        }
        else{
            
            let data = array_MarketPlaceBlockedLists[sender.tag]
            let name = "\(data.first_name) \(data.last_name)"
            (self.parentVc as! BlockedListTableViewController).userIdToUnblock = array_MarketPlaceBlockedLists[sender.tag].id
            (self.parentVc as! BlockedListTableViewController).showUnblockAlert(name: name)
      
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
    
        
        return 100
    }
  
  
    
    @IBAction func actionSelect(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
      
    }
}
extension BlockedListTableViewController: PopUpMenuDelegate{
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
             
            self.goToSettings()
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
extension BlockedListTableViewController: MenuViewDelegate{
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
extension BlockedListTableViewController: AlertViewDelegate{
    func onBackClicked() {
       
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        self.unblockUser()
    }
    
    
}
extension BlockedListTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
    DispatchQueue.main.async {
        if self.isFromChatterBox{
            self.getUserList()
        }
        else{
            self.getMarketPlaceBlockedList()
        }
    }
    
}


}
