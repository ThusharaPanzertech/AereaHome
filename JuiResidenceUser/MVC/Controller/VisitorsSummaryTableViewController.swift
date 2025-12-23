//
//  VisitorsSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 27/10/21.
//

import UIKit
import DropDown
class VisitorsSummaryTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var array_VisitorSummary = [VisitorsModal]()
    var array_VisitingPurpose = [VisitingPurpose]()
   // @IBOutlet weak var btn_AddNew: UIButton!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
  
    @IBOutlet weak var view_Invite: UIView!
    
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var table_VisitorsSummary: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var view_CancelInvitation: UIView!
    @IBOutlet weak var view_CancelContent: UIView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
        //  @IBOutlet weak var txt_Reason: UITextView!


    var selectedInvitationId = ""
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    var dataSource = DataSource_VisitorsSummary()
    var filePath = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        //view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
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
        imgView_Profile.layer.borderWidth = 1.0
        imgView_Profile.layer.borderColor = themeColor.cgColor
        
//        btn_AddNew.layer.cornerRadius = 8.0
//        btn_AddNew.layer.masksToBounds = true
//        btn_AddNew.layer.borderWidth = 1.5
//        btn_AddNew.layer.borderColor = UIColor.lightGray.cgColor
        table_VisitorsSummary.dataSource = dataSource
        table_VisitorsSummary.delegate = dataSource
        dataSource.parentVc = self
        view_Invite.layer.cornerRadius = 25.0
        view_Invite.layer.masksToBounds = true
      
        /*
        txt_Reason.layer.borderWidth = 1.0
        txt_Reason.layer.borderColor = UIColor.lightGray.cgColor
        txt_Reason.layer.masksToBounds = true
        txt_Reason.layer.cornerRadius = 3.0
        let toolbarDone = UIToolbar.init()
        toolbarDone.sizeToFit()
        let barBtnDone = UIBarButtonItem.init(barButtonSystemItem: UIBarButtonItem.SystemItem.done,
                                              target: self, action: #selector(doneButtonAction))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbarDone.items = [spaceButton, barBtnDone] // You can even add cancel button too
        txt_Reason.inputAccessoryView = toolbarDone
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.doneButtonAction))
        view_CancelInvitation.addGestureRecognizer(tap)
        txt_Reason.backgroundColor = .white*/
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        lbl_NoRecords.isHidden = true
        getVisitorsSummary()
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
    @objc override func doneButtonAction(){
        self.view.endEditing(true)
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.visitor_management_bg ?? ""
        
        return imgdefault
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let count = array_VisitorSummary.count == 0 ? 1 : array_VisitorSummary.count
        if indexPath.row == 1{
            return CGFloat(120 * count + 380)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    @IBAction func actionAddNewInvite(_ sender: UIButton){
        let preregistrationTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorReg_InitialTableViewController") as! VisitorReg_InitialTableViewController
        preregistrationTVC.array_VisitorSummary = self.array_VisitorSummary
        self.navigationController?.pushViewController(preregistrationTVC, animated: true)
    }
    func showCancelAlert(data: VisitorsModal){
        self.selectedInvitationId = "\(data.id)"
        UIView.animate(withDuration: 0.3, delay: 0.1, options: .transitionCrossDissolve, animations: { [self] in
        }, completion: { [self] finished in
            self.view.addSubview(self.view_CancelInvitation)
            self.view_CancelInvitation.frame = self.view.bounds
            self.tableView.isScrollEnabled = false
        
        })
            
    }
    @IBAction func actionCancel(_ sender: UIButton){
        UIView.animate(withDuration: 0.3, delay: 0.1, options: .transitionCrossDissolve, animations: { [self] in
        }, completion: { [self] finished in
           
            self.view_CancelInvitation.removeFromSuperview()
            self.tableView.isScrollEnabled = true
        })
    }
    @IBAction func actionAddressBook(_ sender: UIButton){
        let announcementTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ContactSummaryTableViewController") as! ContactSummaryTableViewController
        announcementTVC.isForSelection = false
        self.navigationController?.pushViewController(announcementTVC, animated: true)
    }
/*    @IBAction func actionSubmit(_ sender: UIButton){
        if txt_Reason.text.isEmpty {
            displayErrorAlert(alertStr: "Please enter reason", title: "")
        }
        else {
            let stripped = txt_Reason.text.trimmingCharacters(in: .whitespacesAndNewlines)
            if stripped.isEmpty{
                displayErrorAlert(alertStr: "Please enter a valid reason", title: "")
            }
            else{
                cancelInvitation()
            }
        }
    }*/
    //MARK: ******  PARSING *********
    func getVisitorsSummary(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_visitorRegSummary(parameters: ["user":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? VisitorListModalBase){
                    self.filePath = response.file_path +  "/"
                    self.dataSource.filePath = response.file_path +  "/"
                    self.array_VisitorSummary = response.booking
                    self.array_VisitingPurpose = response.purpose_lists
                    self.dataSource.array_VisitorSummary =  response.booking
                    self.dataSource.array_VisitingPurpose =  response.purpose_lists
                    if self.array_VisitorSummary.count == 0{
                            self.lbl_NoRecords.isHidden = false
                        }
                        else{
                            self.lbl_NoRecords.isHidden = true
                    }
                    
                    self.table_VisitorsSummary.reloadData()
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
/*    func cancelInvitation()  {
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.cancel_VisitorInvite(parameters: ["user_id": userId,"book_id":selectedInvitationId, "reason": txt_Reason.text!], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? CancelVisitorInviteModalBase){
                    if response.response == 1{
                        self.view_CancelInvitation.removeFromSuperview()
                        self.tableView.isScrollEnabled = true
                        let alert = UIAlertController(title: "Invitation cancelled succesfully", message: "", preferredStyle: UIAlertController.Style.alert)
                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                            self.getVisitorsSummary()
                        }))
                        
                        self.present(alert, animated: true, completion: nil)
                        
                        
                    }
                    else{
                        self.view_CancelInvitation.removeFromSuperview()
                        self.tableView.isScrollEnabled = true
                        self.displayErrorAlert(alertStr: response.message, title: "")
                        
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
    }*/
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
          //  UserDefaults.standard.removeObject(forKey: "AccessToken")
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
class DataSource_VisitorsSummary: NSObject, UITableViewDataSource, UITableViewDelegate {
    var array_VisitorSummary = [VisitorsModal]()
    var array_VisitingPurpose = [VisitingPurpose]()
    var parentVc: UIViewController!
    var filePath = ""
    
    @IBAction func actionCancel(_ sender: UIButton){
        let data = self.array_VisitorSummary[sender.tag]
        (self.parentVc as! VisitorsSummaryTableViewController).showCancelAlert(data: data)
    }
    @IBAction func actionEye(_ sender: UIButton){
        let visitorsDetailsTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorsDetailsTableViewController") as! VisitorsDetailsTableViewController
        visitorsDetailsTVC.visitorsData = self.array_VisitorSummary[sender.tag]
        visitorsDetailsTVC.array_VisitingPurpose = self.array_VisitingPurpose
        visitorsDetailsTVC.isToShowSuccess = false
        visitorsDetailsTVC.filePath = self.filePath
        self.parentVc.navigationController?.pushViewController(visitorsDetailsTVC, animated: true)
    }
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  self.array_VisitorSummary.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "visitorCell") as! VisitorsSummaryTableViewCell
        let visitorsData =  self.array_VisitorSummary[indexPath.row]
        let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
        cell.lbl_Purpose.text = option?.visiting_purpose
        let role =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
        let roleName =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
      //  cell.lbl_UnitNo.text = role != "" ? "#" + role : roleName
        cell.lbl_BookingId.text = visitorsData.ticket
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let date = formatter.date(from: visitorsData.visiting_date)
        formatter.dateFormat = "dd/MM/yy"
        cell.lbl_DateOfVisit.text = formatter.string(from: date ?? Date())
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
      //  cell.lbl_InvitedBy.text = "\(fname) \(lname)"
       
        cell.view_Outer.tag = indexPath.row
        cell.selectionStyle = .none
      //  cell.btn_Cancel.tag = indexPath.row
      //  cell.btn_View.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
//        cell.btn_View.addTarget(self, action: #selector(self.actionEye(_:)), for: .touchUpInside)
//        cell.btn_Cancel.addTarget(self, action: #selector(self.actionCancel(_:)), for: .touchUpInside)
//
//        if visitorsData.status == 0{
//            cell.lbl_Cancelled.isHidden = true
//            cell.btn_Cancel.isHidden = false
//        }
//        else{
//            cell.lbl_Cancelled.isHidden = false
//            cell.btn_Cancel.isHidden = true
//        }
        cell.lbl_Status.text = visitorsData.ticket_status
        //visitorsData.status == 0 ? "Pending" :
//        visitorsData.status == 1 ? "Cancelled" :
//        "Entered"
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 140
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        let visitorsDetailsTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorsDetailsTableViewController") as! VisitorsDetailsTableViewController
        visitorsDetailsTVC.isToShowSuccess = false
        visitorsDetailsTVC.array_VisitingPurpose = self.array_VisitingPurpose
        visitorsDetailsTVC.visitorsData = self.array_VisitorSummary[(sender! as UITapGestureRecognizer).view!.tag]
        visitorsDetailsTVC.filePath = self.filePath
        self.parentVc.navigationController?.pushViewController(visitorsDetailsTVC, animated: true)
//        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
//
    }
    
}
extension VisitorsSummaryTableViewController: PopUpMenuDelegate{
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
extension VisitorsSummaryTableViewController: MenuViewDelegate{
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
