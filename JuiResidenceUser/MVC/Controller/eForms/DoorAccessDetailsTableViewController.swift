//
//  DoorAccessDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/03/22.
//

import UIKit
import DropDown
class DoorAccessDetailsTableViewController: NewBaseTableViewController {
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
   
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var vw_Bg: UIView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var imgView_Logo: UIImageView!
    
    @IBOutlet weak var lbl_Ticket: UILabel!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var lbl_OwnerName: UILabel!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_ContactNo: UILabel!
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var lbl_DeclaredBy: UILabel!
    @IBOutlet weak var lbl_PassportNo: UILabel!
    @IBOutlet weak var lbl_PersonInCharge: UILabel!
    @IBOutlet weak var lbl_CompanyContactNo: UILabel!
    @IBOutlet weak var lbl_CompanyEmail: UILabel!
    @IBOutlet weak var lbl_TenancyPeriod: UILabel!
    @IBOutlet weak var lbl_ResidentCard: UILabel!
    @IBOutlet weak var lbl_SchlageCard: UILabel!
    @IBOutlet weak var imgView_OwnerSign: UIImageView!
    @IBOutlet weak var imgView_NomineeSign: UIImageView!
    
    @IBOutlet weak var txt_Status: UILabel!
    @IBOutlet weak var txtView_Remarks: UILabel!
    
    var doorAccessData: DoorAccessData!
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
    
      //  if doorAccessData.submission.remarks != ""{
        txtView_Remarks.text = getData(data:doorAccessData.submission.remarks)
            txtView_Remarks.textColor =
                textColor
     //   }
        txt_Status.text = doorAccessData.submission.status == 0 ? "New" :
            doorAccessData.submission.status == 1 ? "Cancelled" :
            doorAccessData.submission.status == 2 ? "In Progress" :
            doorAccessData.submission.status == 3 ? "Approved" :
            doorAccessData.submission.status == 4 ? "Rejected" :
            doorAccessData.submission.status == 5 ? "Payment Pending" :
            doorAccessData.submission.status == 6 ? "Refunded" : ""
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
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
       
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
      
        imgView_Profile.addborder(radius: 25.0)
       
       
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let moving_date = formatter.date(from: doorAccessData.submission.request_date)
        let tenancy_start = formatter.date(from: doorAccessData.submission.tenancy_start)
        let tenancy_end = formatter.date(from: doorAccessData.submission.tenancy_end)
       
        formatter.dateFormat = "dd/MM/yy"
        let moving_dateStr = formatter.string(from: moving_date ?? Date())
        let tenancy_startStr = formatter.string(from: tenancy_start ?? Date())
        let tenancy_endStr = formatter.string(from: tenancy_end ?? Date())
      
        
        lbl_Ticket.text = getData(data:doorAccessData.submission.ticket)
        lbl_SubmittedDate.text = moving_dateStr
        lbl_OwnerName.text = getData(data:doorAccessData.submission.owner_name)
        lbl_UnitNo.text = getData(data:UserInfoModalBase.currentUser?.data.unit?.unit ?? "")
        lbl_ContactNo.text = getData(data:doorAccessData.submission.contact_no)
        lbl_Email.text = getData(data:doorAccessData.submission.email)
        lbl_DeclaredBy.text = getData(data:doorAccessData.submission.declared_by)
        lbl_PassportNo.text = getData(data:doorAccessData.submission.passport_no)
        lbl_PersonInCharge.text = getData(data:doorAccessData.submission.in_charge_name)
        lbl_CompanyContactNo.text = getData(data:doorAccessData.submission.nominee_contact_no)
        lbl_CompanyEmail.text = getData(data:doorAccessData.submission.nominee_email)
        lbl_TenancyPeriod.text = doorAccessData.submission.tenancy_start == "" ? "-" : "\(tenancy_startStr) - \(tenancy_endStr)"
        lbl_ResidentCard.text = getData(data:"\(doorAccessData.submission.no_of_card_required)")
        lbl_SchlageCard.text = getData(data:"\(doorAccessData.submission.no_of_schlage_required)")
        
        
        let sign1 = doorAccessData.submission.owner_signature
        let image = self.convertBase64StringToImage(imageBase64String: sign1)
        if image != nil{
         self.imgView_OwnerSign.image = image
         }
        
      
        
        let sign2 = doorAccessData.submission.nominee_signature
        let image1 = self.convertBase64StringToImage(imageBase64String: sign2)
        if image1 != nil{
         self.imgView_NomineeSign.image = image1
         }
        
      
        
        
 
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
       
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
extension DoorAccessDetailsTableViewController: PopUpMenuDelegate{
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
extension DoorAccessDetailsTableViewController: MenuViewDelegate{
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
