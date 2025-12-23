//
//  DefectsSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 11/08/21.
//

import UIKit
import DropDown
class DefectsSummaryTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var array_Defects = [DefectsListModal]()
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_DefectsSummary: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var imgView_Profile: UIImageView!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    @IBOutlet weak var view_tableOuter: UIView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_NewDefect: UIView!
    var defectSelected: DefectsListModal!
    var array_DefectType = [DefectsType]()
    var array_DefectLocation = [DefectsLocation]()
    var dataSource = DataSource_DefectsSummary()
    var filePath = ""
    var isToBookFinalAppt = false
    let alertView: AlertView = AlertView.getInstance
    let simpleAlert: SimpleAlert = SimpleAlert.getInstance
    override func viewDidLoad() {
        super.viewDidLoad()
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
        view_NewDefect.layer.cornerRadius = 25.0
        view_NewDefect.layer.masksToBounds = true
        table_DefectsSummary.dataSource = dataSource
        table_DefectsSummary.delegate = dataSource
        dataSource.parentVc = self
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
     
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.getDefectsList()
        self.showBottomMenu()
        lbl_NoRecords.isHidden = true
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    func showAppointmntAlert(){
        isToBookFinalAppt = true
        alertView.delegate = self
        let msg = IS_IPAD ? "Would you like to book an appointment for Final Inspection?" : "Would you like to book an\nappointment for Final Inspection?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "No")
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.defect_bg ?? ""
        return imgdefault
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            return CGFloat(195 * array_Defects.count + 340)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    @IBAction func actionAddNewDefect(_ sender: UIButton){
        let defectsVC = kStoryBoardMain.instantiateViewController(identifier: "DefectsListTableViewController") as! DefectsListTableViewController
        self.navigationController?.pushViewController(defectsVC, animated: true)
    }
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
    //MARK: ******  PARSING *********
    func getDefectsList(){
        ActivityIndicatorView.show("Loading")
       // self.view_tableOuter.isHidden = true
        let userId =  UserInfoModalBase.currentUser?.data.user.id
       // print(userId)
        //["user":userId ?? "0"],
        ApiService.get_DefectsList(parameters: ["user":userId ?? "0"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? DefectsListModalBase){
                    self.filePath = response.file_path +  "/"
                    self.array_DefectType = response.defecttypes
                    self.array_DefectLocation = response.defectlocation
                    self.dataSource.filePath = response.file_path +  "/"
                    self.dataSource.array_DefectType = response.defecttypes
                    self.dataSource.array_DefectLocation = response.defectlocation
                    self.array_Defects = response.data
                    if self.array_Defects.count == 0{
                        self.lbl_NoRecords.isHidden = false
                    }
                    else{
                        self.lbl_NoRecords.isHidden = true
                    }
                    self.dataSource.array_Defects = self.array_Defects
                    self.table_DefectsSummary.reloadData()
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
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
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
      //      UserDefaults.standard.removeObject(forKey: "AccessToken")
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
    func checkFinalAppointmentStatus(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.check_finalInspectionAvailability(parameters: ["user":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FinalInspectionAvailabilityBase){
                    if response.response ==  1{
                        let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentUnitTakeOverTableViewController") as! AppointmentUnitTakeOverTableViewController
                        appointmentTVC.appointment = .finalInspection
                        appointmentTVC.defect_Id = self.defectSelected.id
                       
                        appointmentTVC.inspectionDoneSeparately = false
                        self.navigationController?.pushViewController(appointmentTVC, animated: true)
                    }
                    else{
                        let msg =  "You have an upcoming appointment. Please complete the first appointment before you book another one."
                        self.simpleAlert.simpledelegate = self
                        self.simpleAlert.showInView( self.view_Background, title: msg, btnTitle: "Ok")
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
class DataSource_DefectsSummary: NSObject, UITableViewDataSource, UITableViewDelegate {
    var array_DefectType = [DefectsType]()
    var array_DefectLocation = [DefectsLocation]()
    
    var array_Defects =  [DefectsListModal]()
  
    var parentVc: UIViewController!
    var filePath = ""
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Defects.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "defectsSummaryCell") as! DefectsSummaryTableViewCell
        let defect = array_Defects[indexPath.row]
           // cell.view_Outer.backgroundColor = indexPath.row % 2 == 0 ? UIColor.white : UIColor(red: 217/255, green: 217/255, blue: 217/255, alpha: 1.0)
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
       // cell.lbl_Index.text = "\(indexPath.row + 1)"
        cell.lbl_Ticket.text = defect.ticket
        cell.lbl_Reference.text = defect.ref_id == "" ? "-" : "\(defect.ref_id)"
        cell.lbl_CompletionDate.text = "-"
        cell.lbl_Status.text =  defect.status == 0 ? "Open" : defect.status == 1  ? "Closed" : defect.status == 2 ?  "In Progress" : defect.status == 3 ? "On Schedule" : defect.status == 5  ? "Completed-Pending Resident Update"
        : defect.status == 6  ? "Completed-Final Inspection Scheduled"
        : ""
       
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let date = formatter.date(from: defect.created_at)
        let completedOn = formatter.date(from: defect.completion_date)
        formatter.dateFormat = "dd/MM/yy"
        cell.lbl_SubmittedDate.text = formatter.string(from: date ?? Date())
        if defect.status == 1{
            cell.lbl_CompletionDate.text = formatter.string(from: completedOn ?? Date())
        }
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        cell.btn_View.tag = indexPath.row
        cell.btn_View.addTarget(self, action: #selector(self.actionEye(_:)), for: .touchUpInside)
        cell.btn_Inspection.tag = indexPath.row
        cell.btn_Inspection.addTarget(self, action: #selector(self.actionInspection(_:)), for: .touchUpInside)
        
        cell.btn_HandOver.tag = indexPath.row
        cell.btn_HandOver.addTarget(self, action: #selector(self.actionHandOver(_:)), for: .touchUpInside)
        cell.selectionStyle = .none
        
        
        if defect.inspection == nil{
       //     cell.lbl_ApptDate.text = "-"
        }
        else{
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd"
            let date = formatter.date(from: defect.inspection!.appt_date)
            formatter.dateFormat = "dd/MM/yy"
            let dateStr = formatter.string(from: date ?? Date())
            
       //     cell.lbl_ApptDate.text = dateStr
            
        }
        if defect.inspection_status == 1{
            cell.btn_Inspection.isHidden = false
        }
        else{
            cell.btn_Inspection.isHidden = true
        }
        if defect.handover_status == 1 {
            cell.btn_HandOver.isHidden = false
        }
        else{
            cell.btn_HandOver.isHidden = true
        }
//        cell.btn_Inspection.isHidden = defect.inspection_status == 1
//        !cell.btn_HandOver.isHidden = defect.handover_status == 1
        
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 195
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        let defect = array_Defects[(sender! as UITapGestureRecognizer).view!.tag]
        
        if defect.handover_status == 1 {
            let btn = UIButton()
            btn.tag = (sender! as UITapGestureRecognizer).view!.tag
            self.actionHandOver(btn)
        }
        else if defect.inspection_status == 1{
            let btn = UIButton()
            btn.tag = (sender! as UITapGestureRecognizer).view!.tag
            self.actionInspection(btn)
        }
        else{
            
            
            let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
            submittedDefectsVC.defect = defect
            submittedDefectsVC.filePath = self.filePath
            submittedDefectsVC.array_DefectType = self.array_DefectType
            submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
            self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
        }
       
    }
    @IBAction func actionEye(_ sender: UIButton){
        
        let defect = array_Defects[sender.tag]
      /*  if defect.handover_status == 1 {
            let btn = UIButton()
            btn.tag = sender.tag
            self.actionHandOver(btn)
        }
        else if defect.inspection_status == 1{
            let btn = UIButton()
            btn.tag = sender.tag
            self.actionInspection(btn)
        }
        else{*/
            
            
            let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
            submittedDefectsVC.defect = defect
            submittedDefectsVC.array_DefectType = self.array_DefectType
            submittedDefectsVC.filePath = self.filePath
            submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
            self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
       // }
       
    }
    @IBAction func actionInspection(_ sender: UIButton){
        let defect = array_Defects[sender.tag]
        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "InspectionDefectDetailsTableViewController") as! InspectionDefectDetailsTableViewController
        submittedDefectsVC.defect = defect
        submittedDefectsVC.array_DefectType = self.array_DefectType
        submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
        submittedDefectsVC.filePath = self.filePath
        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
       
    }
    @IBAction func actionHandOver(_ sender: UIButton){
        let defect = array_Defects[sender.tag]
        (self.parentVc as! DefectsSummaryTableViewController).defectSelected = defect
        if defect.final_inspection_require_status == 1 && defect.final_inspection == nil && defect.status == 5{
            (self.parentVc as! DefectsSummaryTableViewController).showAppointmntAlert()
        }
        else{
            let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
            submittedDefectsVC.defect = defect
            submittedDefectsVC.array_DefectType = self.array_DefectType
            submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
            submittedDefectsVC.filePath = self.filePath
            self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
        }
//        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
//        submittedDefectsVC.defect = defect
//        submittedDefectsVC.array_DefectType = self.array_DefectType
//        submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
//        submittedDefectsVC.filePath = self.filePath
//        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
       
    }
    
}
extension DefectsSummaryTableViewController: PopUpMenuDelegate{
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
extension DefectsSummaryTableViewController: MenuViewDelegate{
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
extension DefectsSummaryTableViewController: AlertViewDelegate{
    func onBackClicked() {
        if isToBookFinalAppt == true{
            isToBookFinalAppt = false
            let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
            submittedDefectsVC.defect = self.defectSelected
            submittedDefectsVC.array_DefectType = self.array_DefectType
            submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
            submittedDefectsVC.filePath = self.filePath
            self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
        }
        else{
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        if isToBookFinalAppt == true{
            checkFinalAppointmentStatus()
        }
    }
    
    
}
extension DefectsSummaryTableViewController : SimpleDelegate{
    func onOkbuttonClicked(){
        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
        submittedDefectsVC.defect = defectSelected
        submittedDefectsVC.array_DefectType = self.array_DefectType
        submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
        submittedDefectsVC.filePath = self.filePath
        self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
    }
}
