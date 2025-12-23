//
//  BookingsSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 12/12/22.
//

import UIKit
import DropDown
struct ExpandableIems {
    var isExpanded : Bool
    var bookings : [BookingModal]
}

class BookingsSummaryTableViewController:BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
  //  @IBOutlet weak var btn_AddNew: UIButton!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    var array_FacilityBookings = [BookingModal]()
    var array_InspectionBookings = [BookingModal]()
    var array_KeyCollectionBookings = [BookingModal]()
    var array_Sections = [ExpandableIems(isExpanded: false, bookings: []),
                          ExpandableIems(isExpanded: false, bookings: []),
                          ExpandableIems(isExpanded: false, bookings: [])
    ]
    @IBOutlet weak var view_FacilityBookingsTitle: UIView!
    @IBOutlet weak var view_DefectInspectionBookingsTitle: UIView!
    @IBOutlet weak var view_KeyCollectionBookingsTitle: UIView!
    @IBOutlet weak var arrow_FacilityBookingsTitle: UIImageView!
    @IBOutlet weak var arrow_DefectInspectionBookingsTitle: UIImageView!
    @IBOutlet weak var arrow_KeyCollectionBookingsTitle: UIImageView!
    @IBOutlet weak var lbl_BookingsTitle: UILabel!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var table_BookingsSummary: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    var dataSource = DataSource_BookingSummary()
    var filePath = ""
    var isFacilityExpanded = false
    var isDefectExpanded = false
    var isKeyExpanded = false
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
//        btn_AddNew.layer.cornerRadius = 8.0
//        btn_AddNew.layer.masksToBounds = true
//        btn_AddNew.layer.borderWidth = 1.5
//        btn_AddNew.layer.borderColor = UIColor.lightGray.cgColor
        table_BookingsSummary.dataSource = dataSource
        table_BookingsSummary.delegate = dataSource
        dataSource.parentVc = self
       
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
            
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        lbl_NoRecords.isHidden = true
        arrow_FacilityBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
        
        arrow_DefectInspectionBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
        arrow_KeyCollectionBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
        
        self.getBookingList()
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    func showBottomMenu(){
        print("Open....................")
         menu.delegate = self
        popUpMenu.delegate = self
        menu.showInView(self.view, title: "", message: "")
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
    }
    func closeMenu(){
        print("Closedddddd")
        menu.removeView()
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            let htheader1 = array_FacilityBookings.count == 0 ? 0 : 60
            let htheader2 = array_InspectionBookings.count == 0 ? 0 : 60
            let htheader3 = array_KeyCollectionBookings.count == 0 ? 0 : 60
            let htheader = htheader1 + htheader2 + htheader3
            return CGFloat(150 + 75 * (array_FacilityBookings.count + array_InspectionBookings.count + array_KeyCollectionBookings.count) + htheader)//super.tableView(tableView, heightForRowAt: indexPath)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    
    //MARK: ******  PARSING *********
    func getBookingList(){

        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_BookingList(parameters: ["user":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? BookingListModalBase){

                    self.array_FacilityBookings = response.facility
                    self.array_InspectionBookings = response.joininspection
                    self.array_KeyCollectionBookings = response.keyhandover
                    
                    self.array_FacilityBookings = self.array_FacilityBookings.sorted(by: { $0.dateObj > $1.dateObj })
                    self.array_InspectionBookings = self.array_InspectionBookings.sorted(by: { $0.dateObj > $1.dateObj })
                    
                    self.array_KeyCollectionBookings = self.array_KeyCollectionBookings.sorted(by:{ $0.dateObj > $1.dateObj })
                    
                    self.array_Sections = [ExpandableIems(isExpanded: self.isFacilityExpanded, bookings: self.array_FacilityBookings),
                                           ExpandableIems(isExpanded: self.isDefectExpanded, bookings: self.array_InspectionBookings),
                                           ExpandableIems(isExpanded: self.isKeyExpanded, bookings: self.array_KeyCollectionBookings)
                    ]
                    
                    self.dataSource.array_FacilityBookings = self.array_FacilityBookings
                    self.dataSource.array_InspectionBookings = self.array_InspectionBookings
                    self.dataSource.array_KeyCollectionBookings = self.array_KeyCollectionBookings
                    
//                    if self.array_Feedbacks.count == 0{
//                        self.lbl_NoRecords.isHidden = false
//                    }
                   
                    self.table_BookingsSummary.reloadData()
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
     @IBAction func actionToggleBookings(_ sender: UIButton){
//         if sender.tag == 1{
//            array_Sections[0].isExpanded = !array_Sections[0].isExpanded
//         }
//         else if sender.tag == 1{
//             array_Sections[1].isExpanded = !array_Sections[1].isExpanded
//          }
//         else{
//             array_Sections[2].isExpanded = !array_Sections[2].isExpanded
//         }
//
         let section = sender.tag
         var indexPaths = [IndexPath]()
            for row in array_Sections[section].bookings.indices
            {
                let indexPath = IndexPath(row: row, section: section)
                indexPaths.append(indexPath)
            }
         
         let isExpanded = array_Sections[sender.tag].isExpanded
         array_Sections[sender.tag].isExpanded = !isExpanded


         
        

             if isExpanded
             {
                 table_BookingsSummary.deleteRows(at: indexPaths, with: .fade)
                 if sender.tag == 0{
                     isFacilityExpanded = false
                     arrow_FacilityBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
                 }
                 else if sender.tag == 1{
                     isDefectExpanded = false
                     arrow_DefectInspectionBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
                 }
                 else{
                     isKeyExpanded = false
                     arrow_KeyCollectionBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
                 }
                 
             }
             else
             {
                 table_BookingsSummary.insertRows(at: indexPaths, with: .fade)
                 if sender.tag == 0{
                     isFacilityExpanded = true
                     arrow_FacilityBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(Double.pi))
                 }
                 else if sender.tag == 1{
                     isDefectExpanded = true
                     arrow_DefectInspectionBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(Double.pi))
                 }
                 else{
                     isKeyExpanded = true
                     arrow_KeyCollectionBookingsTitle.transform =  CGAffineTransform(rotationAngle: CGFloat(Double.pi))
                 }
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
class DataSource_BookingSummary: NSObject, UITableViewDataSource, UITableViewDelegate {

    var array_FacilityBookings = [BookingModal]()
    var array_InspectionBookings = [BookingModal]()
    var array_KeyCollectionBookings = [BookingModal]()
    var parentVc: UIViewController!
    var filePath = ""
    @IBAction func actionEye(_ sender: UIButton){
       
    }
   func numberOfSections(in tableView: UITableView) -> Int {
        return 3;
    }
     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         
         if !(self.parentVc as!BookingsSummaryTableViewController).array_Sections[section].isExpanded
             {
                 return 0
             }
             return (self.parentVc as!BookingsSummaryTableViewController).array_Sections[section].bookings.count
         
        /* switch section{
         case 0:
             return array_FacilityBookings.count
             
         case 1:
             return array_InspectionBookings.count
             
         case 2:
             return array_KeyCollectionBookings.count
             
         default:
             return 0
             
         }*/
        
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0{
            return (self.parentVc as! BookingsSummaryTableViewController).view_FacilityBookingsTitle
        }
        else  if section == 1{
            return (self.parentVc as! BookingsSummaryTableViewController).view_DefectInspectionBookingsTitle
        }
        else{
            return (self.parentVc as! BookingsSummaryTableViewController).view_KeyCollectionBookingsTitle
        }
       
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        switch section{
        case 0:
            return array_FacilityBookings.count == 0 ? 0 : 50
            
        case 1:
            return array_InspectionBookings.count == 0 ? 0 : 50
            
        case 2:
            return array_KeyCollectionBookings.count == 0 ? 0 : 50
            
        default:
            return 0
            
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "bookingSummaryCell") as! BookingSummaryTableViewCell
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 5.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
        cell.view_Outer.tag = indexPath.row
        cell.selectionStyle = .none
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
     
        cell.selectionStyle = .none
       
       
        if indexPath.section == 0{
            let data = array_FacilityBookings[indexPath.row]
            cell.lbl_BookingType.text = data.type.capitalized 
            let date = formatter.date(from: data.date)
            formatter.dateFormat = "dd MMM yyyy"//"dd/MM/yy"
            let dateStr = formatter.string(from: date ?? Date())
            cell.lbl_BookingDate.text = "\(dateStr), \(data.time)"
        }
        else if indexPath.section == 1{
            let data = array_InspectionBookings[indexPath.row]
            cell.lbl_BookingType.text = "Defect Inspection - \(data.ticket)"
            let date = formatter.date(from: data.date)
            formatter.dateFormat = "dd MMM yyyy"//"dd/MM/yy"
            let dateStr = formatter.string(from: date ?? Date())
            cell.lbl_BookingDate.text = "\(dateStr), \(data.time)"
        }
        else{
            let data = array_KeyCollectionBookings[indexPath.row]
            cell.lbl_BookingType.text = "Key Collection"
            let date = formatter.date(from: data.date)
            formatter.dateFormat = "dd MMM yyyy"//"dd/MM/yy"
            let dateStr = formatter.string(from: date ?? Date())
            cell.lbl_BookingDate.text = "\(dateStr), \(data.time)"
            
            
            
            
        }
       
        
        
        
        
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 75
    }
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        let inbox = array_InboxMessages[indexPath.row]
//        let title = inbox.title
//        let labelHeight = self.heightForView(text:title, font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width:kScreenSize.width - 95 )
//
//        return labelHeight > 17 ? labelHeight + 65 : 75
//    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
       
       
        
        
        guard let indexPath = (self.parentVc as! BookingsSummaryTableViewController).table_BookingsSummary.indexPathForRow(at: sender!.location(in: (self.parentVc as! BookingsSummaryTableViewController).table_BookingsSummary)) else {
            print("Error: indexPath)")
            return
        }

        print("indexPath.sec: \(indexPath.section)   indexPath.row: \(indexPath.row)")
        if indexPath.section == 0{
            let data = self.array_FacilityBookings[indexPath.row]
            self.getFacilityDetails(id: "\(data.id)")
        }
        else if indexPath.section == 1{
            let data = self.array_InspectionBookings[indexPath.row]
            self.getDefectDetails(id:  "\(data.id)")
        }
        else{
            let data = self.array_KeyCollectionBookings[indexPath.row]
            self.getUnitTakeOverDetails(id:  "\(data.id)")
        }
        
    }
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
                   //x submittedDefectsVC.array_DefectType =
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
}
extension BookingsSummaryTableViewController: PopUpMenuDelegate{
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
extension BookingsSummaryTableViewController: MenuViewDelegate{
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
