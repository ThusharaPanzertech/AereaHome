//
//  UpdateParticularsDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/03/22.
//

import UIKit
import DropDown
class UpdateParticularsDetailsTableViewController: NewBaseTableViewController {
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
   
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var vw_Bg: UIView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    
    @IBOutlet weak var lbl_Ticket: UILabel!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_Address: UILabel!
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var viewOwner_Ht: NSLayoutConstraint!
    @IBOutlet weak var  viewTenant_Ht: NSLayoutConstraint!
    @IBOutlet weak var imgView_OwnerSign: UIImageView!
    @IBOutlet weak var imgView_NomineeSign: UIImageView!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_Owners: UITableView!
    @IBOutlet weak var table_Tenants: UITableView!
    @IBOutlet weak var lbl_TenancyPeriod: UILabel!
    
    @IBOutlet weak var txt_Status: UILabel!
    @IBOutlet weak var txtView_Remarks: UILabel!
   
    @IBOutlet weak var vw_Table1: UIView!
    @IBOutlet weak var vw_Table2: UIView!
    
    var updateParticularsData: UpdateParticularsSubmission!
    var dataSource = DataSource_Particulars()
    
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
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
          view_Background.layer.cornerRadius = 25.0
          view_Background.layer.masksToBounds = true

    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.showBottomMenu()
        setUpUI()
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
    func setUpUI(){
        vw_Table1.layer.cornerRadius = 10.0
        vw_Table1.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        vw_Table2.layer.cornerRadius = 10.0
        vw_Table2.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        table_Owners.dataSource = dataSource
        table_Owners.delegate = dataSource
        dataSource.parentVc = self
        dataSource.updateParticularsData = self.updateParticularsData
        table_Owners.reloadData()
        table_Tenants.dataSource = dataSource
        table_Tenants.delegate = dataSource
        table_Tenants.reloadData()
        self.tableView.reloadData()
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
      
        imgView_Profile.addborder(radius: 25.0)
      
       // if updateParticularsData.remarks != ""{
            txtView_Remarks.text = updateParticularsData.remarks
            txtView_Remarks.textColor =
                textColor
     //   }
        txt_Status.text = updateParticularsData.status == 0 ? "New" :
            updateParticularsData.status == 1 ? "Cancelled" :
            updateParticularsData.status == 2 ? "In Progress" :
            updateParticularsData.status == 3 ? "Approved" :
            updateParticularsData.status == 4 ? "Rejected" :
            updateParticularsData.status == 5 ? "Payment Pending" :
            updateParticularsData.status == 6 ? "Refunded" : ""
       
        
       
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let moving_date = formatter.date(from: updateParticularsData.request_date)
        let tenancy_start = formatter.date(from: updateParticularsData.tenancy_start)
        let tenancy_end = formatter.date(from: updateParticularsData.tenancy_end)
       
        formatter.dateFormat = "dd/MM/yy"
        let moving_dateStr = formatter.string(from: moving_date ?? Date())
        let tenancy_startStr = formatter.string(from: tenancy_start ?? Date())
        let tenancy_endStr = formatter.string(from: tenancy_end ?? Date())
        lbl_TenancyPeriod.text = updateParticularsData.tenancy_start == "" ? "-" : "\(tenancy_startStr) - \(tenancy_endStr)"
      
        
        lbl_Ticket.text = getData(data:updateParticularsData.ticket)
        lbl_SubmittedDate.text = moving_dateStr
                                  lbl_UnitNo.text = getData(data:UserInfoModalBase.currentUser?.data.unit?.unit ?? "")
                                                            lbl_Email.text = getData(data:updateParticularsData.email)
        lbl_Address.text = getData(data:updateParticularsData.address)
        
        let sign1 = updateParticularsData.owner_signature

        
        let sign2 = updateParticularsData.owner_signature

        
       let image = self.convertBase64StringToImage(imageBase64String: sign1)
       if image != nil{
        self.imgView_OwnerSign.image = image
        }
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if indexPath.row == 1{
            viewOwner_Ht.constant = CGFloat( 45 * updateParticularsData.owners.count + 35)
            viewTenant_Ht.constant = CGFloat( 45 * updateParticularsData.tenants.count + 35)
            return CGFloat( CGFloat(1040 + viewOwner_Ht.constant + viewTenant_Ht.constant))
                            //super.tableView(tableView, heightForRowAt: indexPath))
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
      let inboxTVC = kStoryBoardMain.instantiateViewController(identifier: "InboxTableViewController") as! InboxTableViewController
      self.navigationController?.pushViewController(inboxTVC, animated: true)
  }
    @IBAction func actionBookings(_ sender: UIButton){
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
     //       UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension UpdateParticularsDetailsTableViewController: PopUpMenuDelegate{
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
extension UpdateParticularsDetailsTableViewController: MenuViewDelegate{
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
class DataSource_Particulars: NSObject, UITableViewDataSource, UITableViewDelegate {
    var parentVc: UIViewController!
    var updateParticularsData: UpdateParticularsSubmission!
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  tableView.tag == 1 ? updateParticularsData.owners.count : updateParticularsData.tenants.count
        
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if  tableView.tag == 1
        {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ownerCell") as! EFormParticularsTableViewCell
        cell.selectionStyle = .none
           
     //   cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        cell.view_Outer.tag = indexPath.row
       
        let data = updateParticularsData.owners[indexPath.row]
        
       
       
        
        cell.lbl_Indx.text = "\(indexPath.row + 1)"
       
            cell.lbl_User.text = getData1(data:data.owner_name)
                                         cell.lbl_Passport.text = getData1(data:data.owner_nric)
                                                                          cell.lbl_ContactNo.text = getData1(data:data.owner_contact_no)
                                                                                                            cell.lbl_VehicleNo.text = getData1(data:data.owner_vehicle_no)
        cell.selectionStyle = .none
        return cell
        }
        else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "tenantCell") as! EFormParticularsTableViewCell
            cell.selectionStyle = .none
               
           // cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            cell.view_Outer.tag = indexPath.row
           
            let data = updateParticularsData.tenants[indexPath.row]
            
           
           
            
            cell.lbl_Indx.text = "\(indexPath.row + 1)"
           
            cell.lbl_User.text = getData1(data:data.tenant_name)
            cell.lbl_Passport.text = getData1(data:data.tenant_nric)
            cell.lbl_ContactNo.text = getData1(data:data.tenant_contact_no)
            cell.lbl_VehicleNo.text = getData1(data:data.tenant_vehicle_no)
            cell.selectionStyle = .none
            return cell
        }
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    
 
}
