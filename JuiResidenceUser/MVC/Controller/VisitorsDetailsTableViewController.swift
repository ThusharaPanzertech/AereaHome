//
//  VisitorsDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 28/10/21.
//

import UIKit
import DropDown
class VisitorsDetailsTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    @IBOutlet weak var lbl_BookingId: UILabel!
    @IBOutlet weak var lbl_DateOfVisit: UILabel!
    @IBOutlet weak var lbl_Property: UILabel!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_InvitedBy: UILabel!
    @IBOutlet weak var lbl_Purpose: UILabel!
    @IBOutlet weak var lbl_QRValidFrom: UILabel!
    @IBOutlet weak var lbl_QRValidTo: UILabel!
    
    @IBOutlet weak var lbl_1: UILabel!
    @IBOutlet weak var lbl_2: UILabel!
    @IBOutlet weak var lbl_3: UILabel!
    @IBOutlet weak var lbl_4: UILabel!
    @IBOutlet weak var lbl_data1: UILabel!
    @IBOutlet weak var lbl_data2: UILabel!
    @IBOutlet weak var lbl_data3: UILabel!
    @IBOutlet weak var lbl_data4: UILabel!
    @IBOutlet weak var spaceConstraint: NSLayoutConstraint!
   // @IBOutlet weak var lbl_Success: UILabel!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_BG: UIView!
    @IBOutlet weak var height_viewBG: NSLayoutConstraint!
    @IBOutlet weak var table_VisitorDetails: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    let simpleAlert: SimpleAlert = SimpleAlert.getQRInstance
    var property: PropertyModal!
//    @IBOutlet weak var lbl_Title: UILabel!
    var isToShowSuccess: Bool!
    var dataSource = DataSource_VisitorsDetails()
    var filePath = ""
    var visitorsData: VisitorsModal!
    var qrCodeFile = ""
   
    var array_VisitingPurpose = [VisitingPurpose]()
    override func viewDidLoad() {
        super.viewDidLoad()
     //   lbl_Success.isHidden = isToShowSuccess == false
        lbl_Title.text = "Status: \(visitorsData.ticket_status)"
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
        
        lbl_BookingId.text = self.visitorsData.ticket
        let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
        lbl_Purpose.text = option?.visiting_purpose
       
        lbl_UnitNo.text = role != "" ? "#" + role : roleName
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let date = formatter.date(from: visitorsData.visiting_date)
        formatter.dateFormat = "dd/MM/yy"
        lbl_DateOfVisit.text = formatter.string(from: date ?? Date())
        lbl_InvitedBy.text = "\(fname) \(lname)"
        lbl_Property.text = UserInfoModalBase.currentUser?.data.property.company_name ?? ""

//        lbl_Property
//        lbl_UnitNo
//        lbl_Purpose
        
        
        table_VisitorDetails.dataSource = dataSource
        table_VisitorDetails.delegate = dataSource
        dataSource.parentVc = self
        dataSource.filePath = self.filePath
        dataSource.array_VisitingPurpose = self.array_VisitingPurpose
        dataSource.visitorsData = self.visitorsData
        self.getVisitorDetail(id: self.visitorsData.id)
        if self.visitorsData.visitors.count == 0{
         
        }
        else{
            
            
        }
        
       
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let date1 = formatter.date(from: visitorsData.visiting_start_time)
        let date2 = formatter.date(from: visitorsData.visiting_end_time)
        formatter.dateFormat = "dd/MM/yy hh:mm a"
        if date1 != nil && date2 != nil{
            lbl_QRValidFrom.text = formatter.string(from: date1 ?? Date())
            lbl_QRValidTo.text = formatter.string(from: date2 ?? Date())
        }
        else{
            lbl_QRValidFrom.text = "-"
            lbl_QRValidTo.text = "-"
        }
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
       // self.getFeedbackList()
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        var rowHt = 0
        for visitorData in visitorsData.visitors{
            
            let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
            let purpose  = option?.id_required
            let email =  visitorData.email == "" ? "-" : visitorData.email
            var height = self.heightForView(text:email, font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 260)
            height = height < 18 ? 18 : height
            
            let htRow = 255 + height
            
            let ht: CGFloat = purpose  == 1 ? htRow : 226
            
            rowHt = rowHt + Int(ht)
        }
        height_viewBG.constant = CGFloat(rowHt +  320)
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.visitor_management_bg ?? ""
        
        return imgdefault
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            let count = visitorsData.visitors.count
            if count > 0{
                var rowHt = 0
                for visitorData in visitorsData.visitors{
                    
                    let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
                    let purpose  = option?.id_required
                    let email =  visitorData.email == "" ? "-" : visitorData.email
                    var height = self.heightForView(text:email, font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 260)
                    height = height < 18 ? 18 : height
                    
                    let htRow = 255 + height
                    
                    let ht: CGFloat = purpose  == 1 ? htRow : 226
                    
                    rowHt = rowHt + Int(ht)
                    
                    //                let count = visitorsData.visitors.count
                    //                let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
                    //                let purpose  = option?.id_required
                    //                //option?.visiting_purpose
                    //
                    //                let ht: CGFloat = purpose == 1 ? 274 : 226
                    //                //purpose == "Contractor" ? 210 : 180
                    return   CGFloat(rowHt + 760)
                    //CGFloat(Int(ht) * count + 760)
                }
            }
            else{
                return 860
            }
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    @IBAction func actionClose(_sender: UIButton){
        self.navigationController?.popViewController(animated: true)
    }
  
    //MARK: ******  PARSING *********
    func getVisitorDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_VisitorBookingDetail(parameters: ["user_id":userId, "book_id" : self.visitorsData.id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let visitorBase = (result as? VisitorBookingModalBase){
                   
            
            
                        
                   
                    self.visitorsData = visitorBase.booking
                    self.array_VisitingPurpose = visitorBase.purpose_lists
                    self.isToShowSuccess = false
                    self.filePath = visitorBase.file_path
                   
                    self.property = visitorBase.property
                        
                    self.dataSource.array_VisitingPurpose = self.array_VisitingPurpose
                    self.dataSource.visitorsData = self.visitorsData
                    self.dataSource.property = visitorBase.property
                    DispatchQueue.main.async {
                        self.table_VisitorDetails.reloadData()
                        self.tableView.reloadData()
                    }
                    
        }
            }
            else if error != nil{
              
            }
            else{
               
            }
        })
    }
  /*  func getFeedbackList(){
        self.view_tableOuter.isHidden = true
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_FeedbackList(parameters: ["user":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FeedbackListModalBase){
                    self.filePath = response.file_path +  "/"
                    self.dataSource.filePath = response.file_path +  "/"
                    self.array_Feedbacks = response.data
                    self.dataSource.array_Defects = self.array_Feedbacks
                    if self.array_Feedbacks.count == 0{
                        self.view_Background.addSubview(self.view_NoRecords)
                        let frame = CGRect(x: 20, y: 0, width: kScreenSize.width - 80, height: 60)
                        self.view_NoRecords.frame = frame
                        self.view_tableOuter.isHidden = true
                        self.view_NoRecords.center.y = self.view_tableOuter.center.y
                        self.view_Background.bringSubviewToFront(self.view_NoRecords)
                    }
                    else{
                        self.view_NoRecords.removeFromSuperview()
                        self.view_tableOuter.isHidden = false
                    }
                    self.table_FeedbacksSummary.reloadData()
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
    */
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
       //     UserDefaults.standard.removeObject(forKey: "AccessToken")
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
         
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: VisitorsSummaryTableViewController.self) {
                controller = cntroller
               
                break
            }
        }
        if controller != nil{
            self.navigationController!.popToViewController(controller, animated: true)
        }
        else{
       
        }
      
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
class DataSource_VisitorsDetails: NSObject, UITableViewDataSource, UITableViewDelegate {
    var qrCodeFile = ""
    let documentInteractionController = UIDocumentInteractionController()
    var parentVc: UIViewController!
    var filePath = ""
    var visitorsData: VisitorsModal!
    var array_VisitingPurpose = [VisitingPurpose]()
    var property: PropertyModal!
    var qrCodUrl = ""
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.visitorsData.visitors.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let visitorData = self.visitorsData.visitors[indexPath.row]
        let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
        let purpose  = option?.id_required
        let identifier = purpose == 1 ? "contractorCell" : "visitorCell"
            let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as! VisitorsDetailsTableViewCell
        
       
        
        if cell.lbl_Id != nil{
            cell.lbl_Id.text = visitorData.id_number
        }
     //   cell.lbl_Name1.text = visitorData.name.capitalized
        cell.lbl_Name.text = visitorData.name.capitalized
        cell.lbl_VehicleNo.text = visitorData.vehicle_no == "" ? "-" : visitorData.vehicle_no
        cell.lbl_Mobile.text = visitorData.mobile == "" ? "-" : visitorData.mobile
        cell.lbl_Email.text = visitorData.email == "" ? "-" : visitorData.email
        cell.lbl_Visitor.text = "Visitor \(indexPath.row + 1) Particulars"
        cell.view_Outer.tag = indexPath.row
        cell.selectionStyle = .none
        cell.btnQR.tag = indexPath.row
        cell.btnQR.addTarget(self, action: #selector(self.actionQR(_:)), for: .primaryActionTriggered)
        let securityOption = self.property == nil ? UserInfoModalBase.currentUser?.data.property.security_option : self.property.security_option
        if securityOption == 1 || securityOption == 3{
        if let url1 = URL(string: "\(self.filePath)/" + visitorData.qrcode_file) {
           // self.imgView_Profile.af_setImage(withURL: url1)
            cell.img_QR.af_setImage(
                        withURL: url1,
                        placeholderImage: nil,
                        filter: nil,
                        imageTransition: .crossDissolve(0.2)
                    )
        }
        }
        else{
            if let url1 = URL(string: "\(self.filePath)/" + self.visitorsData.qrCodeFile) {
               // self.imgView_Profile.af_setImage(withURL: url1)
                cell.img_QR.af_setImage(
                            withURL: url1,
                            placeholderImage: nil,
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
        }
        if visitorsData.qr_scan_type == 2{
            cell.lbl_ScanCount.text = "\(self.visitorsData.scan_count)/\(self.visitorsData.qr_scan_limit)"
        }
        else if visitorsData.qr_scan_type == 1  || visitorsData.qr_scan_type == 3{
            cell.lbl_ScanCount.text = "\(visitorData.visit_count)/\(self.visitorsData.qr_scan_limit)"
            
        }
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let visitorData = self.visitorsData.visitors[indexPath.row]
        let option = self.array_VisitingPurpose.first(where:{ $0.id == visitorsData.visiting_purpose})
        let purpose  = option?.id_required 
        let email =  visitorData.email == "" ? "-" : visitorData.email
        var height = self.heightForView(text:email, font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 270)
        height = height < 18 ? 18 : height
        
        
        let htRow = 255 + height
        
        let ht: CGFloat = purpose  == 1 ? htRow : 226
        return ht
    }
    func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byCharWrapping
        label.font = font
        label.text = text
        
        label.sizeToFit()
        return label.frame.height
    }
    @IBAction func actionQR(_ sender: UIButton){
        
        let visitorData = self.visitorsData.visitors[sender.tag]
        var urlString = ""
       
        
        let securityOption = self.property == nil ? UserInfoModalBase.currentUser?.data.property.security_option : self.property.security_option
        if securityOption == 1 || securityOption == 3{
            urlString =  visitorData.qrcode_file
       
        }
        else{
            urlString = self.visitorsData.qrCodeFile
           
        }
        self.qrCodUrl =  urlString
        (self.parentVc as! VisitorsDetailsTableViewController).simpleAlert.delegate = self
        (self.parentVc as! VisitorsDetailsTableViewController).simpleAlert.showQRInstanceInView((self.parentVc as! VisitorsDetailsTableViewController).view_Background, url: "\(self.filePath)/" + urlString)
        
        
        
        
        
        
       
        
      
        
        
      
        
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
//        let feedback = array_Defects[(sender! as UITapGestureRecognizer).view!.tag]
//        let submittedDefectsVC = self.parentVc.storyboard?.instantiateViewController(identifier: "FeedbackDetailsTableViewController") as! FeedbackDetailsTableViewController
//        submittedDefectsVC.feedback = feedback
//        submittedDefectsVC.filePath = self.filePath
//        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
//
    }
    
    func share(url: URL) {
     ActivityIndicatorView.hiding()
        documentInteractionController.url = url
        documentInteractionController.uti = url.typeIdentifier ?? "public.data, public.content"
        documentInteractionController.name = url.localizedName ?? url.lastPathComponent
         documentInteractionController.delegate = self
        documentInteractionController.presentOptionsMenu(from: parentVc.view.frame, in: parentVc.view, animated: true)
    }
   
 
}
 
extension DataSource_VisitorsDetails: UIDocumentInteractionControllerDelegate{
 func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController
 {
     UINavigationBar.appearance().tintColor = UIColor.white
     return parentVc
 }

 func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
       //  documentInteractionController = nil
    }
}
extension VisitorsDetailsTableViewController: PopUpMenuDelegate{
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
extension VisitorsDetailsTableViewController: MenuViewDelegate{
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
extension DataSource_VisitorsDetails: VisitorAlertDelegate{
    func onDownloadClicked() {
        guard let url = URL(string:  "\(self.filePath)/" + qrCodUrl) else { return }
        self.downloadImage(from: url)
    }
     func downloadImage(from url: URL) {
       // print("Download Started")
        getData(from: url) { data, response, error in
            guard let data = data, error == nil else { return }
            print(response?.suggestedFilename ?? url.lastPathComponent)
           // print("Download Finished")
            // always update the UI from the main thread
            DispatchQueue.main.async() { [weak self] in
                let image = UIImage(data: data)
                if image != nil{
                    UIImageWriteToSavedPhotosAlbum(image!, nil, nil, nil)
                    (self?.parentVc as! VisitorsDetailsTableViewController).displayToastMessage("Image downloaded")
                }
                   
            }
        }
    }
    func getData(from url: URL, completion: @escaping (Data?, URLResponse?, Error?) -> ()) {
        URLSession.shared.dataTask(with: url, completionHandler: completion).resume()
    }
    func onShareClicked() {
        
        guard let url = URL(string:  "\(self.filePath)/" + qrCodUrl) else { return }
        ActivityIndicatorView.show("Loading")
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent(self.qrCodUrl)
            //(response?.suggestedFilename ?? "fileName.csv")
            do {
                try data.write(to: tmpURL)
                DispatchQueue.main.async {
                    self.share(url: tmpURL)
                }
            } catch {
                ActivityIndicatorView.hiding()
                print(error)
            }

        }.resume()
    }
}
