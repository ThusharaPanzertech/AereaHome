//
//  FileUploadTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 18/10/21.
//

import UIKit
import DropDown
import MobileCoreServices
import UniformTypeIdentifiers
let kFileCategory = "category"
let kCategoryId = "category_id"
let kFileName = "file_name"
let kFile = "file"
let kFilePath = "file_path"
let kFileData = "file_data"
var array_Files = [[String:Any?]]()
class FileUploadTableViewController: BaseTableViewController {
    var array_CondoList =  [CondoCategoryModal]()
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    @IBOutlet weak var table_FilesList: UITableView!
    @IBOutlet weak var imgView_Logo: UIImageView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var txt_Notes: UITextView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
    @IBOutlet weak var lbl_Count: UILabel!
    @IBOutlet weak var txt_Category: UITextField!
    let alertView: AlertView = AlertView.getInstance
    var dataSource = DataSource_FilesUpload()
    var selectedCategory = ""
    var selectedCategoryId = 0
    var isToShowSucces = false
    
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
        array_Files = [[String:Any]]()
        table_FilesList.dataSource = dataSource
        table_FilesList.delegate = dataSource
        dataSource.parentVc = self
        array_Files = [[kFileName:"",kFilePath:nil, kFileData: ""]]
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        table_FilesList.reloadData()
        self.tableView.reloadData()
     
        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        txt_Notes.inputAccessoryView = toolbar
        txt_Notes.layer.cornerRadius = 8.0
        txt_Notes.layer.masksToBounds = true
        
        txt_Notes.text = "Type your message here"
        txt_Notes.textColor = placeholderColor
         }
    @objc func done(){self.view.endEditing(true)
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        getCondoCategories()
        self.table_FilesList.reloadData()
        self.tableView.reloadData()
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
    func reloadData(){
        table_FilesList.reloadData()
        self.tableView.reloadData()
    }
    func reload(){
        table_FilesList.reloadData()
    }
    
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.resident_fileupload_bg ?? UserInfoModalBase.currentUser?.data.property.default_bg
        return imgdefault ?? ""
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if indexPath.row == 1{
          
            return CGFloat(self.isToShowSucces == true ? 0 :  CGFloat(200 * array_Files.count + 700))
        }
        else  if indexPath.row == 2{
            return self.isToShowSucces == false ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        }
        
       
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    //MARK: ******  UIBUTTON ACTION *********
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
    @IBAction func actionSummary(_ sender: UIButton){
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: FileSummaryTableViewController.self) {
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
    @IBAction func actionHome(_ sender: UIButton) {
            self.navigationController?.popToRootViewController(animated: true)
        
    }
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.view.endEditing(true)
        let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\n leave this page?\nYour changes would not\n be saved."
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Back", cancelTitle: "Yes")
        
    }
    @IBAction func actionSubmit(_ sender: UIButton){
        var flag = false
        if array_Files.count > 0{
        for obj in array_Files{
            if obj[kFileName] as! String == "" ||  obj[kFilePath] as? URL == nil{
                flag = true
                break
            }
        }
            if flag == true || self.selectedCategoryId == 0{
            self.displayErrorAlert(alertStr: "Please fill all the fields", title: "")
        }
        else{
            submitFiles()
        }
        }
        else{
            self.displayErrorAlert(alertStr: "Please submit alteast one file", title: "")
        }
    }
    func submitFiles(){
      
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        var imageFiles = [[String:Any]]()
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        params.setValue("\(self.selectedCategoryId)", forKey: "cat_id")
        params.setValue(txt_Notes.text!, forKey: "notes")
        
        for (indx, obj) in array_Files.enumerated(){

            params.setValue(obj[kFileName] as! String, forKey: "docs_file_name_\(indx+1)")
          //  if obj[kFilePath] as? URL != nil{
            if obj[kFileData] as? Data != nil{
                var file_extension = "application/pdf"
                let path = (obj[kFilePath] as! URL).absoluteString
                let arr = path.components(separatedBy: ".")
                if arr.count > 0{
                     file_extension = arr.last == "doc" || arr.last == "docx" ? "application/msword" : "application/pdf"
                    
                }
                imageFiles.append(["name":"docs_file_\(indx + 1)","image":obj[kFileData] as! Data, "extension": file_extension])
                
              /*
                do {
                    var file_extension = "application/pdf"
                    var strUrl = (obj[kFilePath] as! URL).absoluteString
                    strUrl = (strUrl as! NSString).removingPercentEncoding!
                    let safeURL = strUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
                 

                    let url = URL(string: safeURL!)//URL(fileURLWithPath: safeURL)//(obj[kFilePath] as! URL).absoluteString)
                    let fileData = try Data(contentsOf: url!)
               // let fileData = try Data(contentsOf: obj[kFilePath] as! URL)
                    let path = (obj[kFilePath] as! URL).absoluteString
                    let arr = path.components(separatedBy: ".")
                    if arr.count > 0{
                         file_extension = arr.last == "doc" || arr.last == "docx" ? "application/msword" : "application/pdf"
                        
                    }
                    imageFiles.append(["name":"docs_file_\(indx + 1)","image":fileData, "extension": file_extension])
                }
                catch {
                    print("Unable to read file data: ", error)
                }*/
            }
        }
       
        ApiService.submit_Files(files: imageFiles, parameters: params as! [String : Any]) { status, result, error in
            ActivityIndicatorView.hiding()
            
            if status  && result != nil{
                if let response = (result as? SubmitFileBase){
                    if response.response ==  true{
                        
                        self.isToShowSucces =  true
                        DispatchQueue.main.async {
                        self.tableView.reloadData()
                            let indexPath = NSIndexPath(row: 0, section: 0)
                            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
                          
                    }
                    else{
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
  
    @IBAction func actionAddNew(_ sender: UIButton){
        if array_Files.count < 5{
        let new_File  = [kFileName:"",kFilePath:nil]
        array_Files.append(new_File)
        //self.dataSource.array_Defects = self.array_Defects
        table_FilesList.reloadData()
        self.tableView.reloadData()
        }
        else{
            self.displayErrorAlert(alertStr: "You can upload upto 5 files", title: "Oops")
        }
    }
    
   
    @IBAction func actionCategoryType(_ sender: UIButton){
        self.view.endEditing(true)
        let dropDown_CategoryType = DropDown()
        dropDown_CategoryType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_CategoryType.dataSource = array_CondoList.map {$0.docs_category}
        dropDown_CategoryType.show()
        dropDown_CategoryType.selectionAction = { [unowned self] (index: Int, item: String) in
            self.txt_Category.text = item
            
            
           
            let type =  self.array_CondoList.first(where:{ $0.docs_category == item })
            let type_id = type?.id ?? 0
            selectedCategoryId = type_id
            selectedCategory = item
        }
    
    }
    //MARK: ******  PARSING *********
    
    func getCondoCategories(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_DocumentType(parameters: ["property":propertyId], completion: { [self] status, result, error in
           
            ActivityIndicatorView.hiding()
            self.array_CondoList.removeAll()
            if status  && result != nil{
                if let response = (result as? CondoCategoryBase){
                    self.array_CondoList = response.data
                   
                    self.dataSource.parentVc  = self
                    self.dataSource.array_CondoList = self.array_CondoList
                    if self.array_CondoList.count == 0{
                       
                    }
                    else{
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
       //     UserDefaults.standard.removeObject(forKey: "AccessToken")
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
        self.navigationController?.popViewController(animated: true)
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

class DataSource_FilesUpload: NSObject, UITableViewDataSource, UITableViewDelegate ,UITextFieldDelegate{
    var array_CondoList =  [CondoCategoryModal]()
    var parentVc: UIViewController!
    var filePath = ""
    var pickerIndex = 0
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Files.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "formUploadCell") as! FormsUploadTableViewCell
        cell.btn_Photo.tag = indexPath.row
        cell.btn_Photo.addTarget(self, action: #selector(self.actionUploadPhoto(_:)), for: .touchUpInside)

        cell.lbl_Index.text = "\(indexPath.row + 1)"
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        cell.btn_Delete.tag = indexPath.row
      //  cell.btn_Category.tag = indexPath.row
        cell.btn_Delete.addTarget(self, action: #selector(self.actionDeleteRow(_:)), for: .touchUpInside)
      //  cell.btn_Category.addTarget(self, action: #selector(self.actionCategoryType(_:)), for: .touchUpInside)
        cell.selectionStyle = .none
       // cell.txt_FileName.tag = indexPath.row
        let file = array_Files[indexPath.row]
      //  cell.btn_Category.setTitle(file[kFileCategory] as! String, for: .normal)
        cell.lbl_FileName.text = file[kFileName] as? String
      //  cell.txt_FileName.delegate = self
      //  cell.txt_FileName.addTarget(self, action: #selector(valueChanged), for: .editingChanged)
        if file[kFilePath] as? URL != nil{
            cell.img_File.image = UIImage(named: "doc1")
        }
        else {
            cell.img_File.image = UIImage(named: "add_doc")
        }
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.gray, radius: 5.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 200
    }
    @objc func valueChanged(_ textField: UITextField){
        var file = array_Files[textField.tag]
        file[kFileName] = textField.text
        array_Files[textField.tag] = file
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    @IBAction func actionUploadPhoto(_ sender: UIButton) {
        self.parentVc.view.endEditing(true)
        self.pickerIndex = sender.tag
        let file = array_Files[sender.tag]
        if file[kFilePath] as? URL == nil{
            let types:  [UTType] = [UTType.pdf]
            //[String] = [kUTTypePDF as String, "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"]
            let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
            documentPicker.delegate = self
            documentPicker.allowsMultipleSelection = false
            documentPicker.shouldShowFileExtensions = true
            (self.parentVc as! FileUploadTableViewController).present(documentPicker, animated: true, completion: nil)

            
         
            
            
//        let importMenu: UIDocumentPickerViewController = UIDocumentPickerViewController(documentTypes: [String(kUTTypePDF), "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"], in: .import)
//            if #available(iOS 11.0, *) {
//                importMenu.allowsMultipleSelection = false
//            }
//            importMenu.shouldShowFileExtensions = true
//
//            importMenu.modalPresentationStyle = .formSheet
//        (self.parentVc as! FileUploadTableViewController).present(importMenu, animated: true)
        }
     
    }
   
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
//        let defect = array_Defects[(sender! as UITapGestureRecognizer).view!.tag]
//        let submittedDefectsVC = self.parentVc.storyboard?.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
//        submittedDefectsVC.defect = defect
//        submittedDefectsVC.filePath = self.filePath
//        submittedDefectsVC.array_DefectType = self.array_DefectType
//        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
       
    }
    @IBAction func actionEye(_ sender: UIButton){
//        let defect = array_Defects[sender.tag]
//        let submittedDefectsVC = self.parentVc.storyboard?.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
//        submittedDefectsVC.defect = defect
//        submittedDefectsVC.array_DefectType = self.array_DefectType
//        submittedDefectsVC.filePath = self.filePath
//        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
       
    }
   
    @IBAction func actionDeleteRow(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
        
        array_Files.remove(at: sender.tag)
        (self.parentVc as! FileUploadTableViewController).reloadData()
    
    }
}
extension DataSource_FilesUpload: UIDocumentMenuDelegate,UIDocumentPickerDelegate,UINavigationControllerDelegate{
    
   /* public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        print("import result : \(myURL)")
        docDetails[kFilePath] = myURL
        var fileData = Data()
        do {
            fileData = try Data(contentsOf: myURL)
           
        }
        catch {
            print("Unable to read file data: ", error)
        }
        docDetails[kFileData] = fileData
        
        let filename = myURL.lastPathComponent
        docDetails[kFileName] = filename
        
        img_File.image = UIImage(named: "eform1")
    }*/
    public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        print("import result : \(myURL)")
        var file = array_Files[pickerIndex]
        file[kFilePath] = myURL
        var fileData = Data()
        do {
            fileData = try Data(contentsOf: myURL)
            print("LAAAA leee")
        }
        catch {
            print("Unable to read file data: ", error)
        }
        file[kFileData] = fileData
        
        let filename = myURL.lastPathComponent
        file[kFileName] = filename
        array_Files[pickerIndex] = file
        (self.parentVc as! FileUploadTableViewController).reload()
    }
   /* public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        print("import result : \(myURL)")
        var file = array_Files[pickerIndex]
        file[kFilePath] = myURL
        let filename = myURL.lastPathComponent
        file[kFileName] = filename
        var fileData = Data()
        do {
            fileData = try Data(contentsOf: myURL)
           
        }
        catch {
            print("Unable to read file data: ", error)
        }
        file[kFileData] = fileData
        
        array_Files[pickerIndex] = file
        (self.parentVc as! FileUploadTableViewController).reload()
    }*/
          

    public func documentMenu(_ documentMenu:UIDocumentMenuViewController, didPickDocumentPicker documentPicker: UIDocumentPickerViewController) {
        documentPicker.delegate = self
        (self.parentVc as! FileUploadTableViewController).present(documentPicker, animated: true, completion: nil)
    }


    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        print("view was cancelled")
        (self.parentVc as! FileUploadTableViewController).dismiss(animated: true, completion: nil)
    }

}
extension FileUploadTableViewController: PopUpMenuDelegate{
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
extension FileUploadTableViewController: MenuViewDelegate{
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
extension FileUploadTableViewController : UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Type your message here"
               textView.textColor = placeholderColor
           }
    }
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let newText = (textView.text as NSString).replacingCharacters(in: range, with: text)
        let numberOfChars = newText.count
        return numberOfChars < 1000    // 10 Limit Value
    }
    func textViewDidChange(_ textView: UITextView) {
           lbl_Count.text = "\(textView.text.count) / 1000 Words"
            //"\(maxLength - textView.text.count)"
       }
       
   
}
extension FileUploadTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
