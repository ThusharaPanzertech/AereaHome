//
//  InboxTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 02/08/21.
//

import UIKit
import DropDown
class InboxTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let simpleAlert: SimpleAlert = SimpleAlert.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    @IBOutlet weak var table_Inbox: UITableView!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    
    @IBOutlet weak var view_Background: UIView!
    var tableHeight: CGFloat = 0
    var heightSet = false
    var dataSource = DataSource_Inbox()
    var array_Inbox = [InboxMessage]()
    var inboxType: NSDictionary!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        table_Inbox.dataSource = dataSource
        table_Inbox.delegate = dataSource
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
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo?.last_name ?? ""
         self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
        let profilePic = UserInfoModalBase.currentUser?.data.moreInfo?.profile_picture ?? ""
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
   
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        self.tableHeight = self.table_Inbox.contentSize.height
        if self.tableHeight > 0 && heightSet == false{
        DispatchQueue.main.async {
            self.tableView.reloadData()
            self.heightSet = true
        }
       }
        
    }
    //MARK: ******  PARSING *********
    func getInboxMessages(){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_Inbox(parameters: ["user_id":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? InboxModalBase){
                    self.array_Inbox = response.data.inboxMessage
                    self.inboxType = response.data.inboxType
                    self.dataSource.array_InboxMessages = self.array_Inbox
                    self.dataSource.parentVc  = self
                    self.dataSource.inboxType = self.inboxType
                    if self.array_Inbox.count == 0{
                        self.lbl_NoRecords.isHidden = false
                    }
                    else{
                        self.lbl_NoRecords.isHidden = true
                    }
                   
                    self.table_Inbox.reloadData()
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
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.getInboxMessages()
        lbl_NoRecords.isHidden = true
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.default_bg ?? ""
        return imgdefault
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            var rowHt = 0
            for inbox in array_Inbox{
                let title = inbox.title
                var labelHeight = self.heightForView(text:title, font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width:kScreenSize.width - 95 )
                
                labelHeight = labelHeight > 17 ? labelHeight + 65 : 75
                rowHt = rowHt + Int(labelHeight)
            }
            return CGFloat(rowHt > 0 ?  CGFloat(rowHt + 210) :  super.tableView(tableView, heightForRowAt: indexPath))
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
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
         
    }
    @IBAction func actionBookings(_ sender: UIButton){
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: BookingsSummaryTableViewController.self) {
                controller = cntroller
                break
            }
        }
        if controller != nil{
            self.navigationController!.popToViewController(controller, animated: true)
        }
        else{
            
            let bookingsTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "BookingsSummaryTableViewController") as! BookingsSummaryTableViewController
            self.navigationController?.pushViewController(bookingsTVC, animated: true)
        }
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
         //   UserDefaults.standard.removeObject(forKey: "AccessToken")
      //      UserDefaults.standard.set(nil, forKey: kUserDetails)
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
class DataSource_Inbox: NSObject, UITableViewDataSource, UITableViewDelegate {
    var parentVc: UIViewController!
  var array_InboxMessages = [InboxMessage]()
  var inboxType: NSDictionary!
  var array_Inbox = ["Feedback is submitted: Landscape", "You have booked an appointment for Defect Inspection on 11/08/2021 at 11:00 AM.", "Defects list submitted.", "You have booked an appointment for Key Collection on 05/08/2021 at 10:00 AM."]

    
    
 /*   func getAnnouncementDetails(id: String){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        ApiService.get_AnnouncementDetails(parameters: ["user_id":userId ?? "0", "id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AnnouncementDetailModalBase){
                    let announcement = response.data.anouncement
                    let announcementDetailsVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
                    announcementDetailsVC.announcement = announcement
                    self.parentVc.navigationController?.pushViewController(announcementDetailsVC, animated: true)
                }
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }*/
    //MARK: Parsing
    func getFacilityDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_FacilityDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FacilityDetailModalBase){
                    let facility = response.data.bookings
                    let facilityVC = kStoryBoardMain.instantiateViewController(identifier: "FacilityDetailsTableViewController") as! FacilityDetailsTableViewController
                    facilityVC.facility = facility
                    facilityVC.array_FacilityTypes = [response.data.types]
                    self.parentVc.navigationController?.pushViewController(facilityVC, animated: true)
                }
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }
    func getFeedbackDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_FeedbackDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FeedbackDetailModalBase){
                    let feedback = response.data.bookings
                    let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "FeedbackDetailsTableViewController") as! FeedbackDetailsTableViewController
                    submittedDefectsVC.feedback = feedback
                    submittedDefectsVC.filePath = kImageFilePath
                    self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)

                }
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }
    func getUnitTakeOverDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_UnitTakeOverDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AppointmentDetailBase){
                    let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentDetailsTableViewController") as! AppointmentDetailsTableViewController
                    appointmentTVC.appointment = .unitTakeOver
                    appointmentTVC.appointmentData = response.data.booking
                    appointmentTVC.notes =  response.data.booking.property.takeover_notes
                    self.parentVc.navigationController?.pushViewController(appointmentTVC, animated: true)
               

                }
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }
    func getInspectionDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_InspectionDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AppointmentDetailBase){
                    let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentDetailsTableViewController") as! AppointmentDetailsTableViewController
                    appointmentTVC.appointment = .jointInspection
                    appointmentTVC.appointmentData = response.data.booking
                    appointmentTVC.notes = response.data.booking.property.inspection_notes
                    self.parentVc.navigationController?.pushViewController(appointmentTVC, animated: true)
               

                }
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }
    func getDefectDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_DefectDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? DefectDetailModalBase){
                    var defect = response.bookings
                    var subArray =  [SubmittedDefects] ()
                   for obj in response.lists{
                    subArray.append(obj.submissions)
                    }
                   defect?.submissions = subArray
                    let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
                    submittedDefectsVC.defect = defect
                    submittedDefectsVC.filePath = kImageFilePath
                    submittedDefectsVC.lists = response.lists
                    self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
                }
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
    }
        //MARK: EFORM DETAILS
    
    func getResidentFileDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_ResidentFileDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let residentBase = (result as? ResidentFileBase){
                    let form = residentBase.result
                    //let form = array_Forms[(sender! as UITapGestureRecognizer).view!.tag]
                    let formStatusVC = kStoryBoardMain.instantiateViewController(identifier: "FormsStatusTableViewController") as! FormsStatusTableViewController
                    formStatusVC.formDetails = form
                    formStatusVC.filePath = residentBase.file_path
                    self.parentVc.navigationController?.pushViewController(formStatusVC, animated: true)
                   
                    
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func getMoveIODetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_MoveIODetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? MoveInOutSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                   
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "MoveIODetailsTableViewController") as! MoveIODetailsTableViewController
                        moveIODetailsTVC.moveInOutData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    
    func getRenovationDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_RenovationDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? RenovationSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                   
                        let renovationDetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "RenovationDetailsTableViewController") as! RenovationDetailsTableViewController
                        renovationDetailsTVC.renovationData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
                       
                    
        }
              
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    
    func getDoorAccessDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_DoorAccessDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? DoorAccessSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                   
                           
                        let doorAccessDetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "DoorAccessDetailsTableViewController") as! DoorAccessDetailsTableViewController
                        doorAccessDetailsTVC.doorAccessData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(doorAccessDetailsTVC, animated: true)
                       
                    
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func getVehicleRegDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_VehicleRegDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? VehicleRegSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                 
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "VehicleRegDetailsTableViewController") as! VehicleRegDetailsTableViewController
                        moveIODetailsTVC.vehicleRegData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    
    func getUpdateAddressDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_UpdateAddressDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? UpdateAddressSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                 
                   
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateAddressTableViewController") as! UpdateAddressTableViewController
                        moveIODetailsTVC.updateAddressData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func getVisitorDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_VisitorBookingDetail(parameters: ["user_id":userId, "book_id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let visitorBase = (result as? VisitorBookingModalBase){
                    let visitorData = visitorBase.booking
            
            
                        
                    let visitorsDetailsTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorsDetailsTableViewController") as! VisitorsDetailsTableViewController
                    visitorsDetailsTVC.visitorsData = visitorData
                    visitorsDetailsTVC.array_VisitingPurpose = visitorBase.purpose_lists
                    visitorsDetailsTVC.isToShowSuccess = false
                    visitorsDetailsTVC.filePath = visitorBase.file_path
                    visitorsDetailsTVC.property = visitorBase.property
                    self.parentVc.navigationController?.pushViewController(visitorsDetailsTVC, animated: true)
                       
                        
                   
                    
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    
    func getParticularsDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_UpdateParticularsDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? UpdateParticularsSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
            
                    
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateParticularsDetailsTableViewController") as! UpdateParticularsDetailsTableViewController
                        moveIODetailsTVC.updateParticularsData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
                    
        }
            }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
   
    func updateViewStatus(inbox: InboxMessage){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let roleId = UserInfoModalBase.currentUser?.data.property.id
        //
        ApiService.update_InboxViewStatus(parameters: ["user":userId ?? "0","property":roleId ?? "0", "id": "\(inbox.id)"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? InboxUpdateBase){
                    
                        
                    }
                 
        }
            else if error != nil{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.parentVc.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_InboxMessages.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "inboxCell") as! AnnouncementTableViewCell
        let inbox = array_InboxMessages[indexPath.row]
        cell.selectionStyle = .none
        cell.lbl_Mesage.text = inbox.title
//            cell.view_Outer.layer.borderColor =  UIColor.lightGray.cgColor
//            cell.view_Outer.layer.borderWidth = 1.0
           cell.view_Outer.layer.cornerRadius = 10.0
//            cell.view_Outer.layer.masksToBounds = true
          
        cell.view_Outer.tag = indexPath.row
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yy/MM/dd HH:mm"//"yyyy-MM-dd HH:mm:ss"
        let date = formatter.date(from: inbox.updated_at)
        formatter.dateFormat = "dd MMM yyyy"
        let dateStr = formatter.string(from: date ?? Date())
        cell.selectionStyle = .none
        formatter.dateFormat = "hh:mm a"
        let time = formatter.string(from: date ?? Date())
        cell.lbl_Date.text = "\(dateStr)"
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        
        
        
       // let unreadList = self.array_AnnouncementViewStatus.first(where:{ $0.a_id == Int(announcement.id)})
        if inbox.view_status == 0{
            cell.view_Outer.backgroundColor =  UIColor.white
            cell.lbl_Mesage.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
            cell.lbl_Date.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        }
        else{
            cell.view_Outer.backgroundColor =  UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
            cell.lbl_Mesage.textColor = UIColor(red: 141/255, green: 141/255, blue: 141/255, alpha: 1.0)
            cell.lbl_Date.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        }
        
        
            return cell
      
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        let inbox = array_InboxMessages[(sender! as UITapGestureRecognizer).view!.tag]
        
        if inbox.view_status == 0{
            self.updateViewStatus(inbox: inbox)
        }
        let type = self.inboxType.value(forKey: "\(inbox.type)" as! String) as? String
        if type != nil{
            if inbox.type == 15{
                let inboxDetailsTVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InboxDetailsTableViewController")
                as! InboxDetailsTableViewController
                
                inboxDetailsTVC.inbox = inbox
                inboxDetailsTVC.inboxType = type
                inboxDetailsTVC.inboxTypeId = "\(inbox.type)"
                self.parentVc.navigationController?.pushViewController(inboxDetailsTVC, animated: true)
            }
            else{
                if inbox.deleted == 1{
                     let msg =  "\(type ?? "Data") has been removed from the system. Please contact the property manager for clarification."
                    (self.parentVc as! InboxTableViewController).simpleAlert.showInView( (self.parentVc as! InboxTableViewController).view_Background, title: msg, btnTitle: "")
                   // let msg = inbox.deleted == 0 ? inbox.message : "\(self.inboxType ?? "Data") has been removed from the system. Please contact the property manager for clarification."
                }
                else{
                    let inboxTypeId = "\(inbox.type)"
                    if inboxTypeId == "2"{
                        self.getFeedbackDetails(id: "\(inbox.ref_id)")
                    }
                    else if inboxTypeId == "3"{
                        
                        self.getDefectDetails(id: "\(inbox.ref_id)")
                        
                    }
                    else if inboxTypeId == "7"{
                        self.getMoveIODetail(id: inbox.ref_id)
                    }
                    else if inboxTypeId == "8"{
                        self.getRenovationDetail(id: inbox.ref_id)
                    }
                    else if inboxTypeId == "9"{
                        self.getDoorAccessDetail(id: inbox.ref_id)
                    }
                    else if inboxTypeId == "10"{
                        self.getVehicleRegDetail(id: inbox.ref_id)
                    }
                    else if inboxTypeId == "11"{
                        self.getUpdateAddressDetail(id: inbox.ref_id)
                    }
                    else if inboxTypeId == "12"{
                        self.getParticularsDetail(id: inbox.ref_id)
                    }
                    else if inboxTypeId == "13"{
                        self.getResidentFileDetail(id: inbox.ref_id)
                    }
                    
                    else if inboxTypeId == "14"{
                        self.getVisitorDetail(id: inbox.ref_id)
                    }
                }
            }
        }
        
        /*
        if type == "announcement"{
            self.getAnnouncementDetails(id: "\(inbox.ref_id)")
        }
        else if type == "feedback"{
            self.getFeedbackDetails(id: "\(inbox.ref_id)")
        }
        else if type == "defects"{
            
            self.getDefectDetails(id: "\(inbox.ref_id)")
            
        }
        else if type == "unittakeover"{
            self.getUnitTakeOverDetails(id: "\(inbox.ref_id)")
        }
        else if type == "join inspection"{
            self.getInspectionDetails(id: "\(inbox.ref_id)")
        }
        else if type == "facility"{
            self.getFacilityDetails(id: "\(inbox.ref_id)")
        }
       */
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
//        let announcement = array_Announcement[indexPath.row]
//        let announcementDetailsVC = self.parentVc.storyboard?.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
//        announcementDetailsVC.announcement = announcement
//        self.parentVc.navigationController?.pushViewController(announcementDetailsVC, animated: true)
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let inbox = array_InboxMessages[indexPath.row]
        let title = inbox.title
        let labelHeight = self.heightForView(text:title, font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width:kScreenSize.width - 95 )
        
        return labelHeight > 17 ? labelHeight + 65 : 75
    }
    // let module = self.array_Modules.first(where:{ $0.id == Int(obj.module_id)})
    func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.font = font
        label.text = text
        
        label.sizeToFit()
        return label.frame.height
    }
    @IBAction func actionSelect(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
      
    }
}
extension InboxTableViewController: PopUpMenuDelegate{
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
extension InboxTableViewController: MenuViewDelegate{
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
