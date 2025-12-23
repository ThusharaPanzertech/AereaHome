//
//  SettingsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 01/08/21.
//

import UIKit
import DropDown
class SettingsTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    var termsUrl = ""
    @IBOutlet weak var collection_options: UICollectionView!
  /*  @IBOutlet weak var text_OldPassword: UITextField!
    @IBOutlet weak var lbl_UserName1: UILabel!
    @IBOutlet weak var lbl_UserRole1: UILabel!
    @IBOutlet weak var text_NewPassword: UITextField!
    @IBOutlet weak var text_ConfirmPassword: UITextField!
    @IBOutlet weak var text_PostalCode: UITextField!
    @IBOutlet weak var textView_MailingAddress: UITextView!
    @IBOutlet weak var imgView_User: UIImageView!
    @IBOutlet  var arr_textfields: [UITextField]!
    @IBOutlet weak var view_Background1: UIView!
    var imagePicker = UIImagePickerController()
    var chosenImage = UIImage()
    var isToShowSucces = false
    */
    @IBOutlet weak var view_Background: UIView!
   
   
    let alertView: AlertView = AlertView.getInstance
    var array_Options = [String]()
    
    let kChangePic = "Change Profile Pic"
    let kNotifSettings = "Notification Settings"
    let kTerms = "Terms & Conditions"
    let kPrivacyPolicy = "Privacy Policy"
    let kChangePsw = "Change Password"
    let kFaceId = "Biometric Authentication"
    let kAddNewUser = "Add New User"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.getTerms()
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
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
        setUpCollectionLayout()
        let roleId =  UserInfoModalBase.currentUser?.data.role?.id ?? 0
    //    let open_for_registration =  UserInfoModalBase.currentUser?.data.property?.open_for_registration
       
        
        if roleId == 2 
        {
            array_Options =  [kChangePic, kNotifSettings, kChangePsw, kAddNewUser, kTerms,kPrivacyPolicy]

        }
        else{
            array_Options =  [kChangePic, kNotifSettings, kChangePsw, kTerms,kPrivacyPolicy]

        }
       /*
        textView_MailingAddress.delegate = self
        self.lbl_UserName1.text = "\(fname) \(lname)"
       
            self.imgView_User.af_setImage(
                        withURL: url1,
                        placeholderImage: UIImage(named: "avatar"),
                        filter: nil,
                        imageTransition: .crossDissolve(0.2)
                    )
        self.lbl_UserRole1.text = role != "" ? "#" + role : roleName
        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        textView_MailingAddress.inputAccessoryView = toolbar
        textView_MailingAddress.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        textView_MailingAddress.text = "Enter New Address"
        textView_MailingAddress.delegate = self
        //
        text_PostalCode.inputAccessoryView = toolbar
        imgView_User.layer.cornerRadius = 58.0
        imgView_User.layer.masksToBounds = true
        imgView_User.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_User.layer.borderWidth = 2.0
        text_PostalCode.text =  UserInfoModalBase.currentUser?.data.moreInfo.postal_code ?? ""
        textView_MailingAddress.text =  UserInfoModalBase.currentUser?.data.moreInfo.mailing_address ?? ""
        for field in arr_textfields{
            field.delegate = self
               field.layer.masksToBounds = true
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
            field.backgroundColor = field.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0) : .white
        }
        textView_MailingAddress.textColor =    textView_MailingAddress.text!.isEmpty ? placeholderColor : UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        textView_MailingAddress.backgroundColor = textView_MailingAddress.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0) : .white
        
        */
        
        
        let role = UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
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
      
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        
        
       
    }
    func setUpCollectionLayout(){
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width - 80)/CGFloat(2.0)
        let size = CGSize(width: cellWidth, height: 170 )
        layout.itemSize = size
        collection_options.collectionViewLayout = layout
    
        self.collection_options.reloadData()
    }
    @objc func done(){self.view.endEditing(true)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
     //   view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
      /*  if indexPath.row == 1{
            return self.isToShowSucces == true ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        }
        else  if indexPath.row == 2{
            return self.isToShowSucces == false ? 0 : kScreenSize.height - 210
        }*/
        return super.tableView(tableView, heightForRowAt: indexPath)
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
//    @objc func donedatePicker(){self.view.endEditing(true)
//    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.default_bg ?? ""
        return imgdefault
    }
    //MARK: ******  PARSING *********
    func getTerms(){
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
       // ActivityIndicatorView.show("Loading")
        ApiService.getTerms_User_With(parameters: ["user": userId], completion: { status, result, error in
            
       
          //  ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let loginBase = (result as? TermsModal){
                    if loginBase.response == 1{
                        let terms = loginBase.data.file
                        self.termsUrl = "\(loginBase.file_path)/\(terms)"
                    }
                    else{
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    //MARK: UIButton Action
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
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
//        alertView.delegate = self
//        alertView.showInView(self.view_Background, title: "Are you sure you want to\n leave this page?\nYour changes would not\n be saved.", okTitle: "Back", cancelTitle: "Yes")
//
    }
   /* @IBAction func actionUploadPhoto(_ sender: UIButton) {
        self.view.endEditing(true)
        let alert = UIAlertController(title: "Photo Upload", message: "Please Select an Option", preferredStyle: .actionSheet)
        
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

        self.present(alert, animated: true, completion: {
            print("completion block")
        })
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
            self.present(imagePicker, animated: true, completion: nil)
        }
        else{
            self.displayErrorAlert(alertStr: "You don't have camera", title: "")
        }
    }
    
    func openPhotoLibrary(){
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        self.present(imagePicker, animated: true, completion: nil)
    }
    @IBAction func actionUpdateProfilePic(_ sender: Any?){
        self.view.endEditing(true)
        if self.chosenImage.jpegData(compressionQuality: 0.5) == nil{
       // if imgView_Profile.image!.isEqualToImage(UIImage(named: "add")!) {
            self.displayErrorAlert(alertStr: "Please upload profile image", title: "")
        }
           
        else{
           
            updateProfileImage()
            
        }
           
          
            
      
    }
    @IBAction func actionUpdatePassword(_ sender: Any?){
        self.view.endEditing(true)
            
            guard text_OldPassword.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter old password", title: "")
                return
            }
        guard text_NewPassword.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter new password", title: "")
            return
        }
            guard text_ConfirmPassword.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter confirm password", title: "")
                return
            }
        guard text_ConfirmPassword.text! == text_NewPassword.text! else {
                displayErrorAlert(alertStr: "Password and Confirm Password Mismatch!", title: "")
                return
            }
           
            
            self.updatePassword()
          
            
      
    }
    @IBAction func actionUpdateAddress(_ sender: Any?){
        self.view.endEditing(true)
            
            guard textView_MailingAddress.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter mailing address", title: "")
                return
            }
        guard text_PostalCode.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter postal code", title: "")
            return
        }
           
           
            
            self.updateAddress()
          
            
      
    }
    func updateProfileImage(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.updatePicture_User_With(profilePic: self.chosenImage.jpegData(compressionQuality: 0.5)! as NSData as Data, parameters: ["user": "\(userId)"], completion: { status, result, error in
            
       
            ActivityIndicatorView.hiding()
            //((kAppDelegate.window?.rootViewController as! UINavigationController).viewControllers.first as! HomeTableViewController).getUserInfo()
            if status  && result != nil{
                if let loginBase = (result as? LoginModal){
                    if loginBase.response == true{
                        self.imgView_Profile.image = self.chosenImage
                        self.chosenImage = UIImage()
                        self.isToShowSucces =  true
                        DispatchQueue.main.async {
                        self.tableView.reloadData()
                            let indexPath = NSIndexPath(row: 0, section: 0)
                            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
//                        let alert = UIAlertController(title: loginBase.message, message: "", preferredStyle: UIAlertController.Style.alert)
//                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
//                           // self.imgView_Profile.image = self.imgView_Add.image
//                    //        self.imgView_Add.image = UIImage(named: "add")
//                           // self.navigationController?.popToRootViewController(animated: true)
//                        }))
//
//                        self.present(alert, animated: true, completion: nil)
                   
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: loginBase.message)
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
    func updatePassword(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id
        ApiService.updatePassword_User_With(parameters: ["user":userId ?? 0,"password":text_NewPassword.text!,"confirmpassword":text_ConfirmPassword.text!,"old_password":text_OldPassword.text!], completion: { status, result, error in
            
       
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let loginBase = (result as? LoginModal){
                    if loginBase.response == true{
                        
                        self.isToShowSucces =  true
                        DispatchQueue.main.async {
                        self.tableView.reloadData()
                            let indexPath = NSIndexPath(row: 0, section: 0)
                            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
                   
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: loginBase.message)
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
    func updateAddress(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id
        ApiService.updateAddress_User_With(parameters: ["user":userId ?? 0,"address":textView_MailingAddress.text!,"postalcode":text_PostalCode.text!], completion: { status, result, error in
            
       
            ActivityIndicatorView.hiding()
           // ((kAppDelegate.window?.rootViewController as! UINavigationController).viewControllers.first as! HomeTableViewController).getUserInfo()
            if status  && result != nil{
                if let loginBase = (result as? LoginModal){
                    if loginBase.response == true{
                        self.isToShowSucces =  true
                        DispatchQueue.main.async {
                        self.tableView.reloadData()
                            let indexPath = NSIndexPath(row: 0, section: 0)
                            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
                   
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: loginBase.message)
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
    */
    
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
        //    UserDefaults.standard.removeObject(forKey: "AccessToken")
          //  UserDefaults.standard.set(nil, forKey: kUserDetails)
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
/*
extension SettingsTableViewController: UITextFieldDelegate{
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField  == text_OldPassword{
           
            text_NewPassword.becomeFirstResponder()
        }
        else if textField  == text_NewPassword{
           
            text_ConfirmPassword.becomeFirstResponder()
        }
        else if textField  == text_ConfirmPassword{
           
            self.actionUpdatePassword(nil)
        }
        
        return false
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.backgroundColor = textField.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
        
    }
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.backgroundColor = .white
       
    }
}
extension SettingsTableViewController: UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
        textView.backgroundColor = .white
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Enter New Address"
               textView.textColor = placeholderColor
            textView.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
           }
        else{
            textView.backgroundColor = .white
        }
    }
}

extension  SettingsTableViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage
       
            self.imgView_User.image = choosenImage
        self.chosenImage = choosenImage
        
        picker.dismiss(animated: true, completion: nil)
        self.updateProfileImage()
       
    }
}
 */
extension SettingsTableViewController: PopUpMenuDelegate{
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
             
            self.popUpMenu.closeAlert()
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
extension SettingsTableViewController: MenuViewDelegate{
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
extension SettingsTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
extension SettingsTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return array_Options.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "doorRecordCell", for: indexPath) as! DocumentCollectionViewCell
        let file = array_Options[indexPath.item]
       
           
        cell.lbl_DocumentName.text = file
       
        let imgname = file == kChangePic ? "user" :
        file == kNotifSettings ? "notification" :
        file == kTerms ? "terms":
        file == kPrivacyPolicy ? "terms":
        file == kChangePsw ? "manage_password":
        file == kFaceId ? "face_icon":
        file == kAddNewUser ? "add_user":
        
       ""
        
        cell.imgIcon.image = UIImage(named: imgname)
        cell.imgIcon.setImageColor(color: themeColor)
        
        cell.view_Outer.tag = indexPath.item
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        
        return cell
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        let type = array_Options[(sender! as UITapGestureRecognizer).view!.tag]
        if type == kChangePic{
            let changePicTVC = kStoryBoardMain.instantiateViewController(identifier: "ChangeProfieTableViewController") as! ChangeProfieTableViewController
            self.navigationController?.pushViewController(changePicTVC, animated: true)
        }
        else  if type == kNotifSettings{
            let changePicTVC = kStoryBoardMain.instantiateViewController(identifier: "NotificationSettingsTableViewController") as! NotificationSettingsTableViewController
            self.navigationController?.pushViewController(changePicTVC, animated: true)
        }
        else if type == kTerms{
            let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
            webVC.type = "terms"
            self.navigationController?.pushViewController(webVC, animated: true)
            
            
        }
        else if type == kPrivacyPolicy{
            let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
            webVC.type = "privacy"
            self.navigationController?.pushViewController(webVC, animated: true)
            
            
        }
        else if type == kFaceId{
            let changePicTVC = kStoryBoardMain.instantiateViewController(identifier: "BiometricAuthTableViewController") as! BiometricAuthTableViewController
            self.navigationController?.pushViewController(changePicTVC, animated: true)
       
        }
        else if type == kAddNewUser{
            let initialVC = kStoryBoardMain.instantiateViewController(withIdentifier: "UserRegisterTableViewController") as! UserRegisterTableViewController
            initialVC.isFromStart = false
            self.navigationController?.pushViewController(initialVC, animated: true)
       
        }
        else {
            let changePicTVC = kStoryBoardMain.instantiateViewController(identifier: "ChangePasswordTableViewController") as! ChangePasswordTableViewController
            self.navigationController?.pushViewController(changePicTVC, animated: true)
        }
        
      
        
    }
 
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
      
      
    
}
extension UIImageView {
  func setImageColor(color: UIColor) {
    let templateImage = self.image?.withRenderingMode(.alwaysTemplate)
    self.image = templateImage
    self.tintColor = color
  }
}
extension UIButton {
  func setImageColor(color: UIColor) {
      let templateImage = self.currentImage?.withRenderingMode(.alwaysTemplate)
      self.setImage(templateImage, for: .normal) 
    self.tintColor = color
  }
}
