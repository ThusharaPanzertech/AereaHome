//
//  RenovationDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/03/22.
//

import UIKit
import DropDown
class RenovationDetailsTableViewController: NewBaseTableViewController {
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var vw_Bg: UIView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    
    @IBOutlet weak var ht_Table: NSLayoutConstraint!
    @IBOutlet weak var ht_TableDesc: NSLayoutConstraint!
    @IBOutlet weak var lbl_Ticket: UILabel!
    @IBOutlet weak var vw_Table: UIView!
    @IBOutlet weak var vw_TableDesc: UIView!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var lbl_ResidentName: UILabel!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_ContactNo: UILabel!
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var lbl_CompanyName: UILabel!
    @IBOutlet weak var lbl_CompanyAddress: UILabel!
    @IBOutlet weak var lbl_PersonInCharge: UILabel!
    @IBOutlet weak var lbl_CompanyContactNo: UILabel!
    @IBOutlet weak var lbl_WorkStart: UILabel!
    @IBOutlet weak var lbl_WorkEnd: UILabel!
    @IBOutlet weak var lbl_HackingWorkStart: UILabel!
    @IBOutlet weak var lbl_HackingWorkEnd: UILabel!
    @IBOutlet weak var lbl_Owner2ContactNo: UILabel!
    @IBOutlet weak var lbl_btnFile: UIButton!
    @IBOutlet weak var imgView_OwnerSign: UIImageView!
    @IBOutlet weak var imgView_NomineeSign: UIImageView!
    @IBOutlet weak var txt_Status: UILabel!
    @IBOutlet weak var txtView_Remarks: UILabel!
  
    @IBOutlet weak var table_Renovation: UITableView!
    @IBOutlet weak var table_RenovationDesc: UITableView!
    var dataSource = DataSource_Renovation()

    var renovationData: RenovationData!
    let documentInteractionController = UIDocumentInteractionController()
  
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
          
        let sign1 = renovationData.submission.owner_signature

        
        let sign2 = renovationData.submission.nominee_signature

        let image = self.convertBase64StringToImage(imageBase64String: sign1)
        if image != nil{
         self.imgView_OwnerSign.image = image
         }
         let image1 = self.convertBase64StringToImage(imageBase64String: sign2)
         if image1 != nil{
          self.imgView_NomineeSign.image = image1
          }
        lbl_Owner2ContactNo.text = renovationData.submission.nominee_contact_no == "" ? "-" : renovationData.submission.nominee_contact_no
        if renovationData.submission.letter_of_authorization == "" || renovationData.submission.letter_of_authorization == nil{
            self.lbl_btnFile.isHidden = true
        }
    }

    func setUpUI(){
       
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
      
        imgView_Profile.addborder(radius: 25.0)
        vw_Table.layer.cornerRadius = 10.0
        vw_Table.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        vw_TableDesc.layer.cornerRadius = 10.0
        vw_TableDesc.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
      //  if renovationData.submission.remarks != ""{
        txtView_Remarks.text = getData(data:renovationData.submission.remarks)
            txtView_Remarks.textColor =
                textColor
       // }
        table_RenovationDesc.dataSource = dataSource
        table_RenovationDesc.delegate = dataSource
        table_Renovation.dataSource = dataSource
        table_Renovation.delegate = dataSource
        dataSource.parentVc = self
        dataSource.renovationData = self.renovationData
        txt_Status.text = renovationData.submission.status == 0 ? "New" :
            renovationData.submission.status == 1 ? "Cancelled" :
            renovationData.submission.status == 2 ? "In Progress" :
            renovationData.submission.status == 3 ? "Approved" :
            renovationData.submission.status == 4 ? "Rejected" :
            renovationData.submission.status == 5 ? "Payment Pending" :
            renovationData.submission.status == 6 ? "Refunded" : ""
        vw_Table.layer.cornerRadius = 10.0
        vw_Table.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let moving_date = formatter.date(from: renovationData.submission.reno_date)
        let moving_start = formatter.date(from: renovationData.submission.reno_start)
        let moving_end = formatter.date(from: renovationData.submission.reno_end)
        let hack_start = formatter.date(from: renovationData.submission.hacking_work_start)
        let hack_end = formatter.date(from: renovationData.submission.hacking_work_end)
        formatter.dateFormat = "dd/MM/yy"
        let moving_dateStr = formatter.string(from: moving_date ?? Date())
        let moving_startStr = formatter.string(from: moving_start ?? Date())
        let moving_endStr = formatter.string(from: moving_end ?? Date())
        let hack_startStr = formatter.string(from: hack_start ?? Date())
        let hack_endStr = formatter.string(from: hack_end ?? Date())
       
        
        lbl_Ticket.text = getData(data:renovationData.submission.ticket)
        lbl_SubmittedDate.text = getData(data:moving_dateStr)
        lbl_ResidentName.text = getData(data:renovationData.submission.resident_name)
                                       
        lbl_UnitNo.text = getData(data:UserInfoModalBase.currentUser?.data.unit?.unit ?? "")
        
        lbl_ContactNo.text = getData(data:renovationData.submission.contact_no)
                                 
                                     lbl_Email.text = getData(data:renovationData.submission.email)
                                     lbl_CompanyName.text = getData(data:renovationData.submission.reno_comp)
                                     lbl_CompanyAddress.text = getData(data:renovationData.submission.comp_address)
                                     lbl_PersonInCharge.text = getData(data:renovationData.submission.in_charge_name)
                                     lbl_CompanyContactNo.text = getData(data:renovationData.submission.comp_contact_no)
        lbl_WorkStart.text = moving_startStr
        lbl_WorkEnd.text = moving_endStr
        lbl_HackingWorkStart.text = hack_startStr
        lbl_HackingWorkEnd.text = hack_endStr
        
        
       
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
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let count = renovationData.sub_con.count
        ht_Table.constant = CGFloat(40 + (45 * count))
        var ht = 0
        for obj in renovationData.details{
            var height = self.heightForView(text:"\(obj.detail)", font:UIFont(name: "Helvetica", size: 13.0)!, width:kScreenSize.width - 90)
             height =  height < 45 ? 45 : height
            ht = ht + Int(height)
        }
        
        ht_TableDesc.constant = CGFloat(40 + ht)
//        let count1 = renovationData.details.count
//        ht_TableDesc.constant = CGFloat(40 + (45 * count1))
        if indexPath.row == 1{
            return CGFloat((45 * count) + Int(ht_TableDesc.constant) + 1400
            ) +  40
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    
    }
    @IBAction func actionFIle(_sender: UIButton){
        let file = renovationData.submission.letter_of_authorization
        var filename =  "AuthoriztionLetter"
//        let arr1 = file.components(separatedBy: ".")
//        if arr1.count > 1{
//
//            filename = "\(file.file_original)"
//        }
//        else{
//            let arr = file.file_original.components(separatedBy: ".")
//            let file_extension = arr.count > 0 ? ".\(String(describing: arr.last!))" : ""
//            filename = "\(file.file_original)\(file_extension)"
//        }
//
        
        let urlString =  "\(kImageFilePath)" +  file
        guard let url = URL(string: urlString) else { return }
        ActivityIndicatorView.show("Loading")
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("Authorisation_letter.pdf")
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
    func share(url: URL) {
     ActivityIndicatorView.hiding()
        documentInteractionController.url = url
        documentInteractionController.uti = url.typeIdentifier ?? "public.data, public.content"
        documentInteractionController.name = url.localizedName ?? url.lastPathComponent
         documentInteractionController.delegate = self
        documentInteractionController.presentOptionsMenu(from: view.frame, in: view, animated: true)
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
                lbl_SwitchProperty.text = kCurrentUnitName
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
extension RenovationDetailsTableViewController: PopUpMenuDelegate{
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
extension RenovationDetailsTableViewController: MenuViewDelegate{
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
class DataSource_Renovation: NSObject, UITableViewDataSource, UITableViewDelegate {
    var parentVc: UIViewController!
    var renovationData: RenovationData!
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tableView.tag == 0 ? renovationData.details.count: renovationData.sub_con.count
         
        
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        //EFormRenovationDescTableViewCell
        if  tableView.tag == 0
        {
        let cell = tableView.dequeueReusableCell(withIdentifier: "descCell") as! EFormRenovationDescTableViewCell
        cell.selectionStyle = .none
           
       // cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        cell.view_Outer.tag = indexPath.row
       
            let data = renovationData.details[indexPath.row]
        
            cell.lbl_Description.text = getData1(data: "\(data.detail)")
       
        
        cell.lbl_Indx.text = "\(indexPath.row + 1)"
       
   
        cell.selectionStyle = .none
        return cell
        }
        else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "workerCell") as! EFormSubContractorTableViewCell
        cell.selectionStyle = .none
           
        //cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        cell.view_Outer.tag = indexPath.row
       
        let data = renovationData.sub_con[indexPath.row]
        
        
//        let formatter = DateFormatter()
//        formatter.locale = Locale(identifier: "en_US_POSIX")
//        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
//        let expdate = formatter.date(from: data.permit_expiry)
//        formatter.dateFormat = "dd/MM/yyyy"
//        let expdateStr = formatter.string(from: expdate ?? Date())
//
        cell.lbl_Indx.text = "\(indexPath.row + 1)"
       
            cell.lbl_Worker.text = getData1(data:data.workman)
            
                                           cell.lbl_Passport.text = getData1(data:data.nric)
            
      //  cell.lbl_ExpiryDate.text = expdateStr
        if data.id_type == 3{
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let expdate = formatter.date(from: data.permit_expiry)
        formatter.dateFormat = "dd/MM/yy"
        let expdateStr = formatter.string(from: expdate ?? Date())
        
        cell.lbl_ExpiryDate.text = expdateStr
        }
        else{
            cell.lbl_ExpiryDate.text = "-"
        }
        cell.selectionStyle = .none
        return cell
        }
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if  tableView.tag == 0
        {
            let data = renovationData.details[indexPath.row]
            let  height = self.heightForView(text:"\(data.detail)", font:UIFont(name: "Helvetica", size: 13.0)!, width:kScreenSize.width - 90)
            return height < 45 ? 45 : height
        }
        else{
        return 45
        }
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
 
}
extension RenovationDetailsTableViewController: UIDocumentInteractionControllerDelegate{
    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController
    {
        UINavigationBar.appearance().tintColor = UIColor.white
        return self
    }
   
    func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
          //  documentInteractionController = nil
       }
}
