//
//  DefectsListTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 02/08/21.
//

import UIKit
import DropDown

let kDefectLocation = "defect_location"
let kDefectType = "defect_type"
let kDefectId = "defect_id"
let kRemarks = "remarks"
let kPhoto = "photo"
let kPhotoName = "photo_name"
var array_Defects = [[String:Any?]]()


protocol SubmitDefectDelegate {
    func submitDefectsList(signatureImage: UIImage, isToBookAppmt: Bool)
    
}
protocol SubmitSignatureDelegate {
    func updateOwnerSignature(signatureImage: UIImage)
    
}
class DefectsListTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
    var defect_Id: Int = 0
   // var dict_defectType: NSDictionary!
  //  var dict_defectLoc: NSDictionary!
    var array_DefectType = [DefectsType]()
    var array_DefectLocation = [DefectsLocation]()
    let alertView: AlertView = AlertView.getInstance
    @IBOutlet weak var table_DefectsList: UITableView!
    @IBOutlet weak var imgView_Logo: UIImageView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let view_Signature: SignatureView = SignatureView.getInstance
    var dataSource = DataSource_DefectsList()
    var signatureImage: UIImage!
    var bookAppt = false
    var isFromSubmission = false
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
            //self.imgView_Profile.af_setImage(withURL: url1)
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
        array_Defects = [[String:Any]]()
        table_DefectsList.dataSource = dataSource
        table_DefectsList.delegate = dataSource
        dataSource.parentVc = self
        dataSource.pickerIndex = 0
        array_Defects = [[kDefectLocation:"",kDefectType:"",kDefectId:"",kRemarks:"",kPhoto: nil,kPhotoName:""], [kDefectLocation:"",kDefectType:"",kDefectId:"",kRemarks:"",kPhoto: nil,kPhotoName:""], [kDefectLocation:"",kDefectType:"",kDefectId:"",kRemarks:"",kPhoto: nil,kPhotoName:""]]
       // self.dataSource.array_Defects = self.array_Defects
        table_DefectsList.reloadData()
        self.tableView.reloadData()
      //  self.getDefectsType()
        self.getDefectsLocation()
     
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
         }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.table_DefectsList.reloadData()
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
        
         menu.delegate = self
        popUpMenu.delegate = self
        menu.showInView(self.view, title: "", message: "")
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
    }
    func closeMenu(){
        menu.removeView()
    }
    func reloadData(){
        table_DefectsList.reloadData()
        self.tableView.reloadData()
    }
    func reload(){
        table_DefectsList.reloadData()
    }
    
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.defect_bg ?? ""
        return imgdefault
    }
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.view.endEditing(true)
        let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\n leave this page?\nYour changes would not\n be saved."
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Back", cancelTitle: "Yes")
        
    }
    @IBAction func actionSubmit(_ sender: UIButton){
        var flag = false
        if array_Defects.count > 0{
        for obj in array_Defects{
            if obj[kDefectType] as! String == "" || obj[kDefectLocation] as! String == "" || obj[kRemarks] as! String == "" || obj[kPhoto] == nil{
                flag = true
                break
            }
        }
        if flag == true{
            self.displayErrorAlert(alertStr: "Please fill all the fields", title: "")
        }
        else{
           
            
           
                self.view.endEditing(true)
                self.view_Signature.delegate = self
                let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
                let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
                self.view_Signature.showInView(self.view, parent:self, tag: 1, name:  "\(fname) \(lname)")
             
            
//            let submitVC = kStoryBoardMain.instantiateViewController(identifier: "Defects_SignatureTableViewController") as! Defects_SignatureTableViewController
//            submitVC.delegate = self
//            self.navigationController?.pushViewController(submitVC, animated: true)
        }
        }
        else{
            self.displayErrorAlert(alertStr: "Please submit alteast one defect", title: "")
        }
    }
    func submitDefects(){
        
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        var imageFiles = [[String:Any]]()
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        for (indx, obj) in array_Defects.enumerated(){
            let loc =  self.array_DefectLocation.first(where:{ $0.defect_location == obj[kDefectLocation] as! String})
            let loc_id = loc?.id ?? 0
           // let type =  self.array_DefectType.first(where:{ $0.defect_type == obj[kDefectType] as! String})
          //  let type_id = type?.id ?? 0

            params.setValue("\(loc_id)", forKey: "defect_location_\(indx+1)")
        //    params.setValue("\(type_id)", forKey: "defect_type_\(indx+1)")
            params.setValue(obj[kDefectId] as! String, forKey: "defect_type_\(indx+1)")
            params.setValue(obj[kRemarks] as! String, forKey: "notes_\(indx+1)")
            if obj[kPhoto] as? UIImage != nil{
                imageFiles.append(["name":"upload_\(indx + 1)","image":((obj[kPhoto] as! UIImage).jpegData(compressionQuality: 0.5)! as NSData) as Data])
            }
        }
       
        ApiService.submit_Defects(files: imageFiles, parameters: params as! [String : Any]) { status, result, error in
           
            
            if status  && result != nil{
                if let response = (result as? SubmitDefectModalBase){
                    if response.response ==  true{
                        let id = response.data.id
                        self.defect_Id = id ?? 0
                        self.updateSignatureImage(defectId: self.defect_Id)
                        //self.getDefectsList()
//                        let alert = UIAlertController(title: "Defects submitted successfully", message: "", preferredStyle: UIAlertController.Style.alert)
//                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
//                            self.navigationController?.popViewController(animated: true)
//                        }))
//
//                        self.present(alert, animated: true, completion: nil)
                    }
                    else{
                        ActivityIndicatorView.hiding()
                        self.displayErrorAlert(alertStr: "\(response.message)", title: "Oops")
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
    
    func getDefectsList(){
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        ApiService.get_DefectsList(parameters: ["user":userId ?? "0"], completion: { status, result, error in
           
            
            if status  && result != nil{
                if let response = (result as? DefectsListModalBase){
                    let arr_Defects = response.data
                    if arr_Defects.count > 0{
                        let id = arr_Defects[0].id
                        self.defect_Id = id
                        self.updateSignatureImage(defectId: id)
                    }
                    else{
                        ActivityIndicatorView.hiding()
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
    
    
    func updateSignatureImage(defectId: Int){
//        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.updateDefect_Signature_With(signature: self.signatureImage.jpegData(compressionQuality: 0.5)! as NSData as Data, parameters: ["user_id": "\(userId)","def_id":"\(defectId)"], completion: { status, result, error in
            
       
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let responseBase = (result as? SignatureUpdateModal){
                    if responseBase.response == 1{
                        if self.bookAppt == true{
                            self.checkAppointmentStatus(type: .jointInspection)
                        }
                        
                       
                            else{
                                let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "Defects_ApptExistsTableViewController") as! Defects_ApptExistsTableViewController
                                appointmentTVC.isToShowSuccess = true
                                appointmentTVC.isFromSubmission = true
                                self.navigationController?.pushViewController(appointmentTVC, animated: true)
                            }
                        
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: responseBase.message)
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
    @IBAction func actionAddNew(_ sender: UIButton){
        let count = UserInfoModalBase.currentUser?.data.property.defect_max_limit ?? 30
        if array_Defects.count <= count{
            let new_Defect  = [kDefectLocation:"",kDefectType:"",kDefectId:"",kRemarks:"",kPhoto:""]
            array_Defects.append(new_Defect)
            //self.dataSource.array_Defects = self.array_Defects
            table_DefectsList.reloadData()
            self.tableView.reloadData()
        }
        else{
            self.displayErrorAlert(alertStr: "", title: "You have reached the max limit of \(count) defects. Please create a new ticket to submit more defects.")
        
        }
        
    }
    @IBAction func actionAccept(_ sender: UIButton){
        let dropDown_DefectType = DropDown()
        dropDown_DefectType.anchorView = sender // UIView or UIBarButtonItem

        // The list of items to display. Can be changed dynamically
        dropDown_DefectType.dataSource = array_DefectType.map { $0.defect_type }

        dropDown_DefectType.show()
       
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            return CGFloat(420 * array_Defects.count + 340)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    //MARK: ******  PARSING *********
    func getDefectsType(location: Int){
        ActivityIndicatorView.show("Loading")
          
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_DefectsType(parameters: ["property":"\(propertyId)", "location": "\(location)"], completion: { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? DefectsTypeModalBase){
                    self.array_DefectType = response.data
                  //  self.dict_defectType = response.data
                    print(self.array_DefectType)
                    self.dataSource.array_DefectType = self.array_DefectType
                   // print("-----------------")
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func getDefectsLocation(){
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_DefectsLocation(parameters: ["property":"\(propertyId)"], completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? DefectsLocationModalBase){
                    self.array_DefectLocation = response.data
                  //  print(self.array_DefectLocation)
                   // self.dict_defectLoc = response.data
                    self.dataSource.array_DefectLocation = self.array_DefectLocation
                    //print("-----------------")
                }
        }
            else if error != nil{
            }
            else{
            }
        })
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
         //   UserDefaults.standard.removeObject(forKey: "AccessToken")
         //   UserDefaults.standard.set(nil, forKey: kUserDetails)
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
        self.navigationController?.popViewController(animated: true)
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
                        appointmentTVC.defect_Id = self.defect_Id
                        appointmentTVC.appointment = type
                        appointmentTVC.inspectionDoneSeparately = false
                        self.navigationController?.pushViewController(appointmentTVC, animated: true)
                    }
                    else{
                        if self.isFromSubmission == true || type == .jointInspection{
                            let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "Defects_ApptExistsTableViewController") as! Defects_ApptExistsTableViewController
                            appointmentTVC.isToShowSuccess = false
                            appointmentTVC.isFromSubmission = true
                            appointmentTVC.appointmentData = response.data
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

class DataSource_DefectsList: NSObject, UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate {

    var parentVc:UIViewController!
    var array_DefectType = [DefectsType]()
    var array_DefectLocation = [DefectsLocation]()
    var array_Remarks = [String]()
    var imagePicker = UIImagePickerController()
    var pickerIndex : Int!
    @IBAction func actionDefectsType(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
        let dropDown_DefectType = DropDown()
        dropDown_DefectType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_DefectType.dataSource = array_DefectType.map {$0.defect_type}
        dropDown_DefectType.show()
        dropDown_DefectType.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            var defect = array_Defects[sender.tag]
            defect[kDefectType] = item
            
            let type =  self.array_DefectType.first(where:{ $0.defect_type == item })
            let type_id = type?.id ?? 0
            if type_id != 0{
                defect[kDefectId] = "\(type_id)"
            }
            array_Defects[sender.tag] = defect
            (self.parentVc as! DefectsListTableViewController).reload()
        }
    
    }
    @IBAction func actionDeleteRow(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
        
        array_Defects.remove(at: sender.tag)
        (self.parentVc as! DefectsListTableViewController).reloadData()
    
    }
    @IBAction func actionDefectsLocation(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
        let dropDown_DefectLocation = DropDown()
        dropDown_DefectLocation.anchorView = sender // UIView or UIBarButtonItem
        dropDown_DefectLocation.dataSource = array_DefectLocation.map {$0.defect_location}
        dropDown_DefectLocation.show()
        dropDown_DefectLocation.selectionAction = { [unowned self] (index: Int, item: String) in
       // sender.setTitle(item, for: .normal)
            var defect = array_Defects[sender.tag]
            defect[kDefectLocation] = item
            defect[kDefectType] = ""
            array_Defects[sender.tag] = defect
            (self.parentVc as! DefectsListTableViewController).reload()
            let loc =  self.array_DefectLocation.first(where:{ $0.defect_location == item })
            let loc_id = loc?.id ?? 0
            if loc_id != 0{
                ( self.parentVc as! DefectsListTableViewController).getDefectsType(location: loc_id)
            }
            
        }
    }
    
    @IBAction func actionUploadPhoto(_ sender: UIButton) {
        self.parentVc.view.endEditing(true)
        self.pickerIndex = sender.tag
        
        DispatchQueue.main.async {
            (self.parentVc as! DefectsListTableViewController).alertView_upload.delegate =  self
            (self.parentVc as! DefectsListTableViewController).alertView_upload.showInView((self.parentVc as! DefectsListTableViewController).view_Background)
        }
        
        
      /*  let alert = UIAlertController(title: "Photo Upload", message: "Please Select an Option", preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Camera", style: .default , handler:{ (UIAlertAction)in
            self.openCamera()
        }))
        
        alert.addAction(UIAlertAction(title: "Photo Library", style: .default , handler:{ (UIAlertAction)in
            self.openPhotoLibrary()
        }))

        alert.addAction(UIAlertAction(title: "Cancel", style: .default , handler:{ (UIAlertAction)in
            self.dismissPicker()
        }))
        
        //uncomment for iPad Support
        //alert.popoverPresentationController?.sourceView = self.view

        self.parentVc.present(alert, animated: true, completion: {
            print("completion block")
        })*/
    }
    func dismissPicker(){
        imagePicker.dismiss(animated: true, completion: nil)
    }
    //MARK: Open Camera / Gallery
    func openCamera(){
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            self.parentVc.present(imagePicker, animated: true, completion: nil)
        }
        else{
            self.parentVc.displayErrorAlert(alertStr: "You don't have camera", title: "")
        }
    }
    
    func openPhotoLibrary(){
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        self.parentVc.present(imagePicker, animated: true, completion: nil)
    }
   
          
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Defects.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "defectsListCell") as! DefectsListTableViewCell
        cell.txt_Remarks.tag = indexPath.row
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
//        cell.view_Outer.layer.borderColor = UIColor.lightGray.cgColor
//        cell.view_Outer.layer.borderWidth = 1.5
        cell.view_Outer.layer.cornerRadius = 10.0
       // cell.view_Outer.layer.masksToBounds = true
        cell.lbl_Index.text = "\(indexPath.row + 1)."
        cell.btn_DefectType.tag = indexPath.row
        cell.btn_Location.tag = indexPath.row
        cell.btn_Delete.tag = indexPath.row
        cell.txt_Remarks.delegate = self
        cell.txt_Remarks.addTarget(self, action: #selector(valueChanged), for: .editingChanged)
        cell.btn_DefectType.addTarget(self, action: #selector(self.actionDefectsType(_:)), for: .touchUpInside)
        cell.btn_Delete.addTarget(self, action: #selector(self.actionDeleteRow(_:)), for: .touchUpInside)
        cell.btn_Location.addTarget(self, action: #selector(self.actionDefectsLocation(_:)), for: .touchUpInside)
        cell.btn_Photo.tag = indexPath.row
        cell.btn_Photo.addTarget(self, action: #selector(self.actionUploadPhoto(_:)), for: .touchUpInside)

        let defect = array_Defects[indexPath.row]
       // let location = defect[kDefectLocation] == "" ? "" : ""
        cell.txt_Locatio.text = defect[kDefectLocation] as! String
        cell.txt_DefectType.text = defect[kDefectType] as! String
//        cell.btn_Location.setTitle(defect[kDefectLocation] as? String, for: .normal)
//        cell.btn_DefectType.setTitle(defect[kDefectType] as? String, for: .normal)
        if defect[kPhoto] as? UIImage != nil{
            cell.img_Photo.image = (defect[kPhoto] as! UIImage)
        }
        else{
            cell.img_Photo.image = UIImage(named: "add_img")
        }
        cell.txt_Remarks.text = defect[kRemarks] as? String
            return cell
      
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 420
    }
    @objc func valueChanged(_ textField: UITextField){
        var defect = array_Defects[textField.tag]
        defect["remarks"] = textField.text
        array_Defects[textField.tag] = defect
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    @IBAction func actionSelect(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
      
    }
}
extension  DataSource_DefectsList: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage
       
            
        var defect = array_Defects[self.pickerIndex]
        defect[kPhoto] = choosenImage
        array_Defects[self.pickerIndex] = defect
        (self.parentVc as! DefectsListTableViewController).reload()
        picker.dismiss(animated: true, completion: nil)
        
       
    }
}
extension DefectsListTableViewController: PopUpMenuDelegate{
    func onCloseClicked(_ sender: UIButton) {
        self.popUpMenu.closeAlert()
    }
    
    func onPopUpMenuClicked(_ sender: UIButton) {
        switch sender.tag {
        case 6:
             
            self.actionAppointmemtUnitTakeOver(sender)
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
extension DefectsListTableViewController: MenuViewDelegate{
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
extension UIView{
    func addShadow(offset: CGSize, color: UIColor, radius: CGFloat, opacity: Float) {
           layer.masksToBounds = false
           layer.shadowOffset = offset
           layer.shadowColor = color.cgColor
           layer.shadowRadius = radius
           layer.shadowOpacity = opacity

           let backgroundCGColor = backgroundColor?.cgColor
           backgroundColor = nil
        layer.backgroundColor =  backgroundCGColor
       }
}
extension DefectsListTableViewController: SubmitDefectDelegate{
    func submitDefectsList(signatureImage: UIImage, isToBookAppmt: Bool) {
        isFromSubmission = true
        self.signatureImage = signatureImage
        self.bookAppt = isToBookAppmt
        self.submitDefects()
    }
    
    
    
    
}
extension DefectsListTableViewController:SignatureViewDelegate{
    func onDoneClicked(image: UIImage, name: String, signView: SignatureView) {
       
            self.signatureImage = image
            
        DispatchQueue.main.async {
            self.alertView_message.delegate = self
            self.alertView_message.showInView(self.view_Background, title: "Would you like to book an appointment for Defects Inspection?", okTitle: "Yes", cancelTitle: "No")
        }
    }
    
    
}
extension DefectsListTableViewController: MessageAlertViewDelegate{
    func onHomeClicked() {
        self.bookAppt = true
        self.submitDefects()
    }
    
    func onListClicked() {
        self.bookAppt = false
        self.submitDefects()
    }
    
    
}
extension DefectsListTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
extension DataSource_DefectsList: UploadOptionsViewDelegate{
    func onCameraClicked() {
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            self.parentVc.present(imagePicker, animated: true, completion: nil)
        }
        else{
            self.parentVc.displayErrorAlert(alertStr: "You don't have camera", title: "")
        }
    }
    
    func onGalleryClicked() {
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        self.parentVc.present(imagePicker, animated: true, completion: nil)
    }
    
    
}
