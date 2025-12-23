//
//  NotificationsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 03/05/23.
//

import UIKit
import DropDown
import FirebaseCore
import FirebaseFirestore
class NotificationsTableViewController:  BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let warningAlert: SimpleAlert = SimpleAlert.getWarningInstance
    let simpleAlert: SimpleAlert = SimpleAlert.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    var isToBookFinalAppt = false
    var defectSelected: DefectsListModal!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_Notifications: UITableView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    @IBOutlet weak var view_Background: UIView!
    var dataSource = DataSource_Notifications()
    var array_Notification = [NotificationDataModal]()
    let db = Firestore.firestore()
  //  var array_AnnouncementViewStatus = [ViewStatusList]()
    var tableHeight: CGFloat = 0
    var heightSet = false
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
        table_Notifications.dataSource = dataSource
        table_Notifications.delegate = dataSource
        dataSource.parentVc = self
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
        self.getNotificationSummary()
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

        self.tableHeight = self.table_Notifications.contentSize.height
             //   print(self.tableHeight)
        if self.tableHeight > 0 && heightSet == false{
        DispatchQueue.main.async {
            
            self.tableView.reloadData()
            self.heightSet = true
        }
       }
        
    }
    //MARK: ******  PARSING *********
    func getNotificationSummary(){
        ActivityIndicatorView.show("Loading")
        
       // if UserDefaults.standard.value(forKey: "UserId") != nil{
        
       // let userId =  UserInfoModalBase.currentUser?.data.user.id
      //  let roleId = UserInfoModalBase.currentUser?.data.property.id
            let userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
            let roleId = UserDefaults.standard.value(forKey: kPropertyId) as? String ?? "0"
        //kCurrentUnit_Id
        ApiService.get_NotificationSummary(parameters: ["user":userId ,"property":roleId, "unit_no": kCurrentUnit_Id ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? NotificationBase){
                    self.array_Notification = response.data
                    if(self.array_Notification.count > 0){
//                        self.array_Notification = self.array_Notification.sorted(by: { $0.list.created_at > $1.list.created_at })
                       
                          //  self.array_Announcements = self.array_Announcements.sorted(by: { $0.view_status < $1.view_status })
                        
                    }
                   // self.array_AnnouncementViewStatus = response.lists
                    self.dataSource.array_Notification = self.array_Notification
                 //   self.dataSource.array_AnnouncementViewStatus = self.array_AnnouncementViewStatus
                     if self.array_Notification.count == 0{
                         self.lbl_NoRecords.isHidden = false
                     }
                     else{
                         self.lbl_NoRecords.isHidden = true
                     }
                    self.table_Notifications.reloadData()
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
    
    func updateNotificationStatus(notif: NotificationDataModal){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let roleId = UserInfoModalBase.currentUser?.data.property.id
        //
        ApiService.update_NotificationStatus(parameters: ["user":userId ?? "0","property":roleId ?? "0", "id": "\(notif.id!)"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? NotificationUpdateBase){
                    
                        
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
                    self.navigationController?.pushViewController(facilityVC, animated: true)
                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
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
                    self.navigationController?.pushViewController(submittedDefectsVC, animated: true)

                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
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
                    self.navigationController?.pushViewController(appointmentTVC, animated: true)
               

                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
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
                    self.navigationController?.pushViewController(appointmentTVC, animated: true)
               

                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }
    func showAppointmntAlert(){
        isToBookFinalAppt = true
        alertView.delegate = self
        let msg = IS_IPAD ? "Would you like to book an appointment for Final Inspection?" : "Would you like to book an\nappointment for Final Inspection?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "No")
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
                    self.defectSelected = defect
                    
                    if defect?.handover_status == 1 {
                        if response.final_inspection_require_status == 1 && defect?.final_inspection == nil && defect?.status == 5{
                        self.showAppointmntAlert()
                    }
                    else{
                        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
                        submittedDefectsVC.defect = defect
                        //submittedDefectsVC.array_DefectType = self.array_DefectType
                       // submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
                        submittedDefectsVC.filePath = kImageFilePath
                        self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
                    }
                    }
                    else if defect?.inspection_status == 1{
                        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "InspectionDefectDetailsTableViewController") as! InspectionDefectDetailsTableViewController
                        submittedDefectsVC.defect = defect
                     //   submittedDefectsVC.array_DefectType = self.array_DefectType
                      //  submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
                        submittedDefectsVC.filePath = kImageFilePath
                        self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
                    }
                    else{
                        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
                        submittedDefectsVC.defect = defect
                        submittedDefectsVC.filePath = kImageFilePath
                        submittedDefectsVC.lists = response.lists
                        self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
                        
//                        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
//                        submittedDefectsVC.defect = defect
//                        submittedDefectsVC.filePath = kImageFilePath
//                        submittedDefectsVC.lists = response.lists
//                        self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
                    }
                    
                    
                    
                    
                    
                    
                    
                    
                   
                }
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        }
      
    }
    func getAnnouncementDetails(id: String){
         ActivityIndicatorView.show("Loading")
         let userId =  UserInfoModalBase.currentUser?.data.user.id
         ApiService.get_AnnouncementDetails(parameters: ["user_id":userId ?? "0", "id": id ]) { status, result, error in
             ActivityIndicatorView.hiding()
             if status  && result != nil{
                 if let response = (result as? AnnouncementDetailModalBase){
                     if response.data != nil{
                         let announcement = response.data.details
                         let announcementDetailsVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
                         announcementDetailsVC.announcement = announcement
                         self.navigationController?.pushViewController(announcementDetailsVC, animated: true)
                     }
                 }
         }
             else if error != nil{
                 self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
             }
             else{
                 self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
             }
         }
       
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
                    self.navigationController?.pushViewController(visitorsDetailsTVC, animated: true)
                       
                        
                   
                    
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
    //MARK: EFORMS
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
                    self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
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
                    self.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
                       
                    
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
                    self.navigationController?.pushViewController(doorAccessDetailsTVC, animated: true)
                       
                    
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
                    self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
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
                        self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
                    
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
                    self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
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
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            var ht = 0
            
            for obj in array_Notification{
                let title = obj.message
                let labelHeight = self.dataSource.heightForView(text:title, font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width:kScreenSize.width - 95 )
                
                ht =  Int( ht + Int(labelHeight) + 80)
            }
            
            return CGFloat(ht + 250)
            
                // return tableHeight > 0 ?  tableHeight + 230 :  super.tableView(tableView, heightForRowAt: indexPath)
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
    @IBAction func actionMarketPlaceChat(id: String){
        let chatTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPChatViewController") as! MPChatViewController
        chatTVC.isFromChatNow = false
        chatTVC.chatId = id
        self.navigationController?.pushViewController(chatTVC, animated: true)
   }
    @IBAction func actionResiChat(id: String){
       let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ChatSummaryTableViewController") as! ChatSummaryTableViewController
        invoiceSummaryTVC.isToShowDetail = true
        invoiceSummaryTVC.ref_id = id
       self.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
   }
  /*  func getChatRoom(id: String) async{
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let chatRef = db.collection(FIRESTORE_CHAT_PATH).document("\(id)")
        do {
          let document = try await chatRef.getDocument()
          if document.exists {
            //let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
              if document.data() != nil{
                  let listingtemData = try ChatDataMessage(document.data()!)
                  
                  let chatTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPChatViewController") as! MPChatViewController
                  chatTVC.isFromChatNow = false
                  
                  chatTVC.listingItem = listingtemData.listingItem
                  
                  let menbersId = listingtemData.memberIds
                  let chatUserId = menbersId.first(where: { $0 != "\(userId)" } )
                  chatTVC.memberId = chatUserId
                  if chatUserId != nil{
                          if let userdata = listingtemData.members[chatUserId!] as? NSDictionary{
                              chatTVC.memberData = userdata
                          }
                  }
                  
                  
                  
                  
                  
                  self.navigationController?.pushViewController(chatTVC, animated: true)
                  
                  
                  
                  
                  
                  
                  
               //   print("Document data: \(listingtemda)")
              }
          } else {
            print("Document does not exist")
          }
        } catch {
          print("Error getting document: \(error)")
        }

    }
   */
    func actionMarketPlaceDetail(id:String){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.mp_AdDetail(  parameters: ["user_id": userId, "id": id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdDetailBase){
                   
                    
                     if response.response == 1 {
                         let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
                            
                        let ad = response.data
                         let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPAdDetailsTableViewController") as! MPAdDetailsTableViewController
                         infoVC.ad = ad
                     infoVC.adType =  ad!.userdata.id == userId ? .Profile : .Buy
                        self.navigationController?.pushViewController(infoVC, animated: true)
                             
                        
                     }
                     else{
                       
                         
                     }
                }
        }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //                         self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func showWarningToUser(type: NotificationDataModal){
        self.warningAlert.showWarningInView(self.view_Background, title: "ResiChat Warning", message: type.message, buttonTitle: "Ok, I understand")
       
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
class DataSource_Notifications: NSObject, UITableViewDataSource, UITableViewDelegate {

    var array_Notification =  [NotificationDataModal]()
   // var array_AnnouncementViewStatus = [ViewStatusList]()
    var parentVc: UIViewController!
        //["The wait is over!", "How to safeguard yourself from COVID 19?", "Dos and Donts for renovations."]

func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Notification.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "announcementCell") as! AnnouncementTableViewCell
        let announcement = array_Notification[indexPath.row]
        
        let htmlData = NSString(string:announcement.message).data(using: String.Encoding.unicode.rawValue)
         
         let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
         
         let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
         
         attributedString.addAttribute(NSAttributedString.Key.font,
                                       value: UIFont(name: "Helvetica", size: 16.0)!,
                                       range: NSRange(location: 0, length: attributedString.length))
         attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                       value: UIColor.black,
                                       range: NSRange(location: 0, length: attributedString.length))
      
        if isValidHtmlString(announcement.message) == true{
            cell.lbl_Mesage.attributedText = attributedString
        }
        else{
            cell.lbl_Mesage.text = announcement.message
             }
        
        
       // cell.lbl_Mesage.text = announcement.message
        cell.lbl_Title.text = announcement.title
       // cell.view_Unread.isHidden = true
//        let unreadList = self.array_AnnouncementViewStatus.first(where:{ $0.a_id == Int(announcement.id)})
        if announcement.status == 0{
            cell.view_Outer.backgroundColor =  UIColor.white
            //cell.view_Unread.isHidden = false
            cell.lbl_Mesage.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
            cell.lbl_Date.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        }
        else{
            cell.view_Outer.backgroundColor =  UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
          //  cell.view_Unread.isHidden = true
            cell.lbl_Mesage.textColor = UIColor(red: 141/255, green: 141/255, blue: 141/255, alpha: 1.0)
            cell.lbl_Date.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        }
        cell.lbl_IndexNo.text = "\(indexPath.row + 1)"
//
//        let formatter = DateFormatter()
//        formatter.locale = Locale(identifier: "en_US_POSIX")
//        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
//        let date = formatter.date(from: announcement.list.created_at)
//        formatter.dateFormat = "dd MMM yyyy"//"dd/MM/yy"
//        let dateStr = formatter.string(from: date ?? Date())
//        cell.selectionStyle = .none
//        formatter.dateFormat = "hh:mm a"
//        let time = formatter.string(from: date ?? Date())
        cell.lbl_Date.text = "\(announcement.date)"
        //"\(dateStr), \(time)"
      /*  let htmlData = NSString(string:announcement.notes).data(using: String.Encoding.unicode.rawValue)
        
        let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
        
        let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
        
        attributedString.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Lato-Regular", size: 15.0),
                                      range: NSRange(location: 0, length: attributedString.length))
        attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                      value: UIColor.white,
                                      range: NSRange(location: 0, length: attributedString.length))
        
        hotelDetailsView!.txtLocation.attributedText = attributedString*/
//        cell.view_Outer.layer.borderColor = UIColor.lightGray.cgColor
//            cell.view_Outer.layer.borderWidth = 1.0
            cell.view_Outer.layer.cornerRadius = 10.0
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        //    cell.lbl_IndexNo.text = "\(indexPath.row + 1)."
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
            return cell
      
    }
    func isValidHtmlString(_ value: String) -> Bool {
        if value.isEmpty {
            return false
        }
        return (value.range(of: "<(\"[^\"]*\"|'[^']*'|[^'\">])*>", options: .regularExpression) != nil)
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil)  {
        let parent = self.parentVc as! NotificationsTableViewController
        let notif = array_Notification[(sender! as UITapGestureRecognizer).view!.tag]
        if notif.status == 0{
            parent.updateNotificationStatus(notif: notif)
        }
        if notif.deleted == 1{
            let msg =  "\(notif.title) data has been removed from the system. Please contact the property manager for clarification."
            (self.parentVc as! NotificationsTableViewController).simpleAlert.showInView( (self.parentVc as! NotificationsTableViewController).view_Background, title: msg, btnTitle: "")
           // let msg = inbox.deleted == 0 ? inbox.message : "\(self.inboxType ?? "Data") has been removed from the system. Please contact the property manager for clarification."
        }
        else{
            print(notif.type)
            if notif.type == "announcement"{
                parent.getAnnouncementDetails(id: "\(notif.ref_id)")
            }
            else  if notif.type == "key collection"{
                parent.getUnitTakeOverDetails(id: "\(notif.ref_id)")
            }
            else  if notif.type == "resident management"{
                let detailTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceDetailTableViewController") as! InvoiceDetailTableViewController
                detailTVC.showPayment = false
                detailTVC.invoiceId = Int(notif.ref_id) ?? 0
                parent.navigationController?.pushViewController(detailTVC, animated: true)
            }
            else  if notif.type == "defects"{
                parent.getDefectDetails(id: "\(notif.ref_id)")
            }
            else  if notif.type == "facility"{
                parent.getFacilityDetails(id:  "\(notif.ref_id)")
            }
            else  if notif.type == "feedback"{
                parent.getFeedbackDetails(id: "\(notif.ref_id)")
            }
            else  if notif.type == "vistor management"{
                parent.getVisitorDetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "eform_move_in_out"{
                parent.getMoveIODetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "eform_update_particulars"{
                parent.getParticularsDetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "eform_vehicle_iu"{
                parent.getVehicleRegDetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "eform_renovation"{
                parent.getRenovationDetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "eform_dooraccess_card"{
                parent.getDoorAccessDetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "eform_change_mailing_address"{
                parent.getUpdateAddressDetail(id:  Int(notif.ref_id) ?? 0)
            }
            else  if notif.type == "faceid"{
                parent.actionFaceRecognition(UIButton())
            }
            else  if notif.type == "resichat"{
                parent.actionResiChat(id:  notif.ref_id)
            }
            else  if notif.type == "firbasechat"{
              //   parent.getChatRoom(id:  notif.ref_id)
                parent.actionMarketPlaceChat(id:  notif.ref_id)
            }
            else  if notif.type == "marketplace"{
                parent.actionMarketPlaceDetail(id:  notif.ref_id)
            }
            else if notif.type == "resichat_warning"{
                parent.showWarningToUser(type: notif)
            }
            else if notif.type == "resichat_warning"{
                
            }
        }
       
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let inbox = array_Notification[indexPath.row]
        let title = inbox.message
        let labelHeight = self.heightForView(text:title, font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width:kScreenSize.width - 95 ) 
        
        return labelHeight + 80//labelHeight > 100 ? labelHeight + 100 : 100
    }
  
    func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.font = font
        label.text = text
        
        label.sizeToFit()
        return label.frame.height
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let notif = array_Notification[indexPath.row]
        if notif.status == 0{
          //  (self.parentVc as! NotificationsTableViewController)
        }

    }
    @IBAction func actionSelect(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
      
    }
}
extension NotificationsTableViewController: PopUpMenuDelegate{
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
extension NotificationsTableViewController: MenuViewDelegate{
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
extension NotificationsTableViewController: AlertViewDelegate{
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
    func onBackClicked() {
        if isToBookFinalAppt == true{
            isToBookFinalAppt = false
            let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
            submittedDefectsVC.defect = self.defectSelected
            //submittedDefectsVC.array_DefectType = self.array_DefectType
           // submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
            submittedDefectsVC.filePath = kImageFilePath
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
extension NotificationsTableViewController : SimpleDelegate{
    func onOkbuttonClicked(){
        let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "HandOverDefectDetailsTableViewController") as! HandOverDefectDetailsTableViewController
        submittedDefectsVC.defect = defectSelected
     //   submittedDefectsVC.array_DefectType = self.array_DefectType
     //   submittedDefectsVC.array_DefectLocation = self.array_DefectLocation
        submittedDefectsVC.filePath = kImageFilePath
        self.navigationController?.pushViewController(submittedDefectsVC, animated: true)
    }
}
