//
//  VehicleRegDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/03/22.
//

import UIKit
import DropDown
class VehicleRegDetailsTableViewController: NewBaseTableViewController {
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
   
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var vw_Bg: UIView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let documentInteractionController = UIDocumentInteractionController()
    @IBOutlet weak var ht_Collection: NSLayoutConstraint!
    @IBOutlet weak var lbl_Ticket: UILabel!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var lbl_OwnerName: UILabel!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_ContactNo: UILabel!
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var lbl_RegisteredOwner: UILabel!
    @IBOutlet weak var lbl_LicensePlateNo: UILabel!
    @IBOutlet weak var lbl_IULabelNo: UILabel!
    @IBOutlet weak var lbl_DeclaredBy: UILabel!
    @IBOutlet weak var lbl_PersonInCharge: UILabel!
    @IBOutlet weak var lbl_PassportNo: UILabel!
    @IBOutlet weak var lbl_NomineeContact: UILabel!
    @IBOutlet weak var lbl_NomineeEmail: UILabel!
    @IBOutlet weak var lbl_TenancyPeriod: UILabel!
    @IBOutlet weak var lbl_NomRegisteredOwner: UILabel!
    @IBOutlet weak var lbl_NomLicensePlateNo: UILabel!
    @IBOutlet weak var lbl_NomIULabelNo: UILabel!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var collection_Files: UICollectionView!
    @IBOutlet weak var imgView_OwnerSign: UIImageView!
    @IBOutlet weak var imgView_NomineeSign: UIImageView!

    
    var vehicleRegData: VehicleRegData!

    
    @IBOutlet weak var txt_Status: UILabel!
    @IBOutlet weak var txtView_Remarks: UILabel!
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
        
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width - 60)/CGFloat(3.0)
        let size = CGSize(width: cellWidth, height: 140 )
        layout.itemSize = size
        collection_Files.collectionViewLayout = layout
    
        self.collection_Files.reloadData()
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
      
        imgView_Profile.addborder(radius: 25.0)
       // vw_Table.layer.cornerRadius = 10.0
     //   vw_Table.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        vw_Bg.layer.cornerRadius = 10.0
        vw_Bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        txtView_Remarks.text = getData(data:vehicleRegData.submission.remarks)
        txtView_Remarks.textColor =
            textColor
        txt_Status.text = vehicleRegData.submission.status == 0 ? "New" :
            vehicleRegData.submission.status == 1 ? "Cancelled" :
            vehicleRegData.submission.status == 2 ? "In Progress" :
            vehicleRegData.submission.status == 3 ? "Approved" :
            vehicleRegData.submission.status == 4 ? "Rejected" :
            vehicleRegData.submission.status == 5 ? "Payment Pending" :
            vehicleRegData.submission.status == 6 ? "Refunded" : ""
        
         let formatter = DateFormatter()
         formatter.locale = Locale(identifier: "en_US_POSIX")
         formatter.dateFormat = "yyyy-MM-dd"
        let moving_date = formatter.date(from: vehicleRegData.submission.request_date)
        let tenancy_start = formatter.date(from: vehicleRegData.submission.tenancy_start)
        let tenancy_end = formatter.date(from: vehicleRegData.submission.tenancy_end)
        
         formatter.dateFormat = "dd/MM/yy"
         let moving_dateStr = formatter.string(from: moving_date ?? Date())
         let tenancy_startStr = formatter.string(from: tenancy_start ?? Date())
         let tenancy_endStr = formatter.string(from: tenancy_end ?? Date())
       
         
        lbl_Ticket.text = getData(data:vehicleRegData.submission.ticket)
         lbl_SubmittedDate.text = moving_dateStr
        lbl_OwnerName.text = getData(data:vehicleRegData.submission.owner_name)
        lbl_UnitNo.text =  getData(data:UserInfoModalBase.currentUser?.data.unit?.unit ?? "")
        lbl_ContactNo.text = getData(data:vehicleRegData.submission.contact_no)
        lbl_Email.text = getData(data:vehicleRegData.submission.email)
         
        lbl_RegisteredOwner.text = getData(data:vehicleRegData.submission.owner_of_vehicle)
        lbl_LicensePlateNo.text = getData(data:vehicleRegData.submission.licence_no)
        lbl_IULabelNo.text = getData(data:vehicleRegData.submission.iu_number)
        lbl_NomineeContact.text = getData(data:vehicleRegData.submission.nominee_contact_no)
        lbl_NomineeEmail.text = getData(data:vehicleRegData.submission.nominee_email)
        
        lbl_NomRegisteredOwner.text = getData(data:vehicleRegData.submission.owner_of_nominee_vehicle)
        lbl_NomLicensePlateNo.text = getData(data:vehicleRegData.submission.nominee_vehicle_licence_no)
        lbl_NomIULabelNo.text = getData(data:vehicleRegData.submission.nominee_vehicle_iu_number)
        
         
         
         
         
        lbl_DeclaredBy.text = vehicleRegData.submission.declared_by
        lbl_PassportNo.text = vehicleRegData.submission.passport_no
        lbl_PersonInCharge.text = vehicleRegData.submission.in_charge_name
        lbl_TenancyPeriod.text =   vehicleRegData.submission.tenancy_start == "" ? "-" :    "\(tenancy_startStr) - \(tenancy_endStr)"
        
         
         
        let sign1 = vehicleRegData.submission.owner_signature
 
        let image = self.convertBase64StringToImage(imageBase64String: sign1)
        if image != nil{
         self.imgView_OwnerSign.image = image
         }
         
         
        let sign2 = vehicleRegData.submission.nominee_signature
 
         let image1 = self.convertBase64StringToImage(imageBase64String: sign2)
         if image1 != nil{
          self.imgView_NomineeSign.image = image1
          }
         
         
        
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            let rowCount = vehicleRegData.documents.count / 3 + vehicleRegData.documents.count % 3
            
            ht_Collection.constant = CGFloat(140 * rowCount) + 10

            return CGFloat(140 * rowCount) + 1425
           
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
   //         UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension VehicleRegDetailsTableViewController: PopUpMenuDelegate{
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
extension VehicleRegDetailsTableViewController: MenuViewDelegate{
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
extension VehicleRegDetailsTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return vehicleRegData.documents.count
        
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "docCell", for: indexPath) as! DocumentCollectionViewCell
        let file = self.vehicleRegData.documents[indexPath.item]
        let arr1 = file.file_original.components(separatedBy: ".")
        if arr1.count > 1{
           
            cell.lbl_DocumentName.text = getData(data:"\(file.file_original)")
        }
        else{
            let arr = file.file_original.components(separatedBy: ".")
            let file_extension = arr.count > 0 ? ".\(String(describing: arr.last!))" : ""
            cell.lbl_DocumentName.text = getData(data:"\(file.file_original)\(file_extension)")
        }
        cell.view_Outer.tag = indexPath.item
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        
        return cell
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        let file = vehicleRegData.documents[(sender! as UITapGestureRecognizer).view!.tag]
        var filename =  ""
        let arr1 = file.file_original.components(separatedBy: ".")
        if arr1.count > 1{
           
            filename = "\(file.file_original)"
        }
        else{
            let arr = file.file_original.components(separatedBy: ".")
            let file_extension = arr.count > 0 ? ".\(String(describing: arr.last!))" : ""
            filename = "\(file.file_original)\(file_extension)"
        }
        
        
        let urlString =  "\(kImageFilePath)" +  file.file_original
        guard let url = URL(string: urlString) else { return }
        ActivityIndicatorView.show("Loading")
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("vehicleIU_file.pdf")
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
  /*  @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        let file = vehicleRegData.documents[(sender! as UITapGestureRecognizer).view!.tag]
        var filename =  ""
        let arr1 = file.file_original.components(separatedBy: ".")
        if arr1.count > 1{
           
            filename = "\(file.file_original)"
        }
        else{
            let arr = file.file_original.components(separatedBy: ".")
            let file_extension = arr.count > 0 ? ".\(String(describing: arr.last!))" : ""
            filename = "\(file.file_original)\(file_extension)"
        }
        
        
        let urlString =  "\(kImageFilePath)" +  file.file_original
        guard let url = URL(string: urlString) else { return }
        ActivityIndicatorView.show("Loading")
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent(filename)
            //(response?.suggestedFilename ?? "fileName.csv")
            do {
                try data.write(to: tmpURL)
                DispatchQueue.main.async {
                    self.share(url: tmpURL)
                }
            } catch {
                ActivityIndicatorView.hiding()
                self.share(url: tmpURL)
                print(error)
            }

        }.resume()
    }*/
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
       func share(url: URL) {
        ActivityIndicatorView.hiding()
           documentInteractionController.url = url
           documentInteractionController.uti = url.typeIdentifier ?? "public.data, public.content"
           documentInteractionController.name = url.localizedName ?? url.lastPathComponent
            documentInteractionController.delegate = self
           documentInteractionController.presentOptionsMenu(from: view.frame, in: view, animated: true)
       }
      
    
}
extension VehicleRegDetailsTableViewController: UIDocumentInteractionControllerDelegate{
    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController
    {
        UINavigationBar.appearance().tintColor = UIColor.white
        return self
    }
   
    func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
          //  documentInteractionController = nil
       }
}
