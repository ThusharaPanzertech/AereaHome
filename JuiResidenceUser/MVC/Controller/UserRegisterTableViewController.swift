//
//  UserRegisterTableViewController.swift
//  JuiResidenceUser
//
//  Created by apple on 01/09/25.
//

import UIKit
import DropDown
import MobileCoreServices
import UniformTypeIdentifiers
class UserRegisterTableViewController: BaseTableViewController {
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
    let simpleAlert: SimpleAlert = SimpleAlert.getInstance
    //Outlets
    @IBOutlet weak var lbl_Property: UILabel!
    @IBOutlet weak var lbl_Block: UILabel!
    @IBOutlet weak var lbl_Unit: UILabel!
    @IBOutlet weak var txt_FirstName: UITextField!
    @IBOutlet weak var txt_LastName: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var txt_ContactNo: UITextField!
    @IBOutlet weak var lbl_Country: UILabel!
    @IBOutlet weak var textView_MailingAddress: UITextView!
    @IBOutlet weak var txt_PostalCode: UITextField!
    @IBOutlet weak var img_Face: UIImageView!
    @IBOutlet weak var lbl_PropTitle: UILabel!
    @IBOutlet weak var img_Tenancy: UIImageView!
    @IBOutlet weak var imgIcon: UIImageView!
    
    @IBOutlet weak var btn_Submit: UIButton!
    @IBOutlet weak var btn_checkCall: UIButton!
    @IBOutlet weak var btn_checkAgree: UIButton!
    @IBOutlet weak var vw_UserType: UIView!
    @IBOutlet weak var lbl_UserType: UILabel!
    @IBOutlet weak var txt_Vehicle1Plate: UITextField!
    @IBOutlet weak var txt_Vehicle2Plate: UITextField!
    var profileUploaded = false
    @IBOutlet weak var txtView: UITextView!
    
    
    @IBOutlet weak var lbl_UserName: UILabel!
     @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
     @IBOutlet weak var lbl_SwitchProperty: UILabel!
     @IBOutlet weak var imgView_Logo: UIImageView!
     @IBOutlet weak var imgView_Profile: UIImageView!
    
    var fileData = Data()
    var fileType = ""
    var fileName = ""
    var filePath : URL!
    
    var isFromStart : Bool!
    
    var selectedProperty = "0"
    var selectedBlock = "0"
    var selectedUnit = "0"
    var selectedCountry = "0"
    var selectedRole = "0"
    
    @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet var arr_tenancyViews: [UIView]!
    @IBOutlet var arr_propertyViews: [UIView]!
    @IBOutlet weak var topSpace_VehiclePlate: NSLayoutConstraint!
    @IBOutlet weak var topSpace_Title: NSLayoutConstraint!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_callitle: UILabel!
    
    @IBOutlet weak var lbl_roleTitle: UILabel!
    @IBOutlet var arr_Fields: [UIView]!
    @IBOutlet var arr_downImgs: [UIImageView]!
    @IBOutlet weak var downImg: UIImageView!
    @IBOutlet var arr_ViewFields: [UIView]!
   // var feedbackCategory: NSDictionary!
    var propertyList = [RegDataModal]()
    var blockList = [RegDataModal]()
    var unitList = [RegDataModal]()
    var countryList = [RegDataModal]()
    var userRolesList = [RegDataModal]()
    @IBOutlet weak var view_Background: UIView!
    let maxLenghth = 1000
    var pickerIndex = 0
    var imagePicker = UIImagePickerController()
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    var isToShowSucces = false
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_Title.text = isFromStart ? "User Registration" : "Add New User"
        lbl_PropTitle.text = isFromStart ? "Select Property" : "Property"
        lbl_roleTitle.text = isFromStart ? "I am registering as" : "Registering as"
        lbl_callitle.text = isFromStart ? "I want to receive intercom call" : "Registrant wants to receive intercom call"
        btn_Submit.alpha = 0.5
        btn_Submit.isEnabled = false
        
        imgIcon.setImageColor(color: themeColor)
        for vw in self.arr_tenancyViews{
            vw.isHidden = true
        }
        self.topSpace_VehiclePlate.constant = 16.0
        for field in arr_TextFields{
            field.layer.cornerRadius = 21.0
               field.layer.masksToBounds = true
            
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        var frame = UIScreen.main.bounds
        frame.origin.y = -frame.size.height

        let view = UIView(frame: frame)
        view.backgroundColor = isFromStart ? UIColor(red: 233/255, green: 233/255, blue: 233/255, alpha: 1.0) : UIColor.white//

        self.tableView.addSubview(view)
        
        
        if isFromStart == true{
            imgIcon.isHidden = false
            topSpace_Title.constant = 90
            for vw in arr_propertyViews{
                vw.alpha = 1.0
                vw.isUserInteractionEnabled = true
            }
            
           // vw_UserType.alpha = 0.8
           // vw_UserType.isUserInteractionEnabled = false
          //  lbl_UserType.text = "Owner"
          //  self.selectedRole = "2"
            
          //  downImg.isHidden = true
            for vw in arr_downImgs{
                vw.isHidden = false
            }
        }
        else{
            self.lbl_Property.text = UserInfoModalBase.currentUser?.data.property.company_name
            self.selectedProperty = "\(UserInfoModalBase.currentUser?.data.property.id ?? 0)"
            
            self.lbl_Block.text = "\(kCurrentUnit.building)"
            self.selectedBlock = "\(kCurrentUnit.building_id)"
            self.lbl_Unit.text = "\(kCurrentUnit.unit)"
            self.selectedUnit = "\(kCurrentUnit.unit_id)"
            
            
            imgIcon.isHidden = true
            topSpace_Title.constant = 60
            for vw in arr_propertyViews{
                vw.alpha = 0.8
                vw.isUserInteractionEnabled = false
            }
            for vw in arr_downImgs{
                vw.isHidden = true
            }
          //  downImg.isHidden = false
            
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
        
       
        updateTerms()
        self.getPropertyLists()
       
        self.getCountryLists()
        
        self.getUserRolesLists()
        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        textView_MailingAddress.inputAccessoryView = toolbar
   
        txt_ContactNo.inputAccessoryView = toolbar
       
        for vw in arr_Fields{
                        vw.layer.cornerRadius = 10.0
                        vw.layer.masksToBounds = true
        }
        for vw in arr_ViewFields{
            vw.layer.cornerRadius = 21.0
            vw.layer.masksToBounds = true
        }
       
//        textView_Message.text = "Type your message here"
//        textView_Message.textColor = placeholderColor
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
     
      
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
       
    }
    func updateTerms(){
        txtView.text = ""
        
        let text = NSMutableAttributedString(string: "Please check the box to confirm your agreement to the ")
        text.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "HelveticaNeue-Medium", size: 13)!,
                          range: NSRange(location: 0, length: text.length))
        text.addAttribute(NSAttributedString.Key.foregroundColor, value: textColor, range: NSRange(location: 0, length: text.length))

        
        
        let interactableText = NSMutableAttributedString(string: "Terms and Conditions.")
        interactableText.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "HelveticaNeue-Bold", size: 13)!,
                                      range: NSRange(location: 0, length: interactableText.length))
        interactableText.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
            NSRange.init(location: 0, length: interactableText.length));
        // Adding the link interaction to the interactable text
        interactableText.addAttribute(NSAttributedString.Key.link,
                                      value: "termslink",
                                      range: NSRange(location: 0, length: interactableText.length))
        
        interactableText.addAttribute(NSAttributedString.Key.foregroundColor, value: textColor, range: NSRange(location: 0, length: interactableText.length))
         text.append(interactableText)
        
        let text3 = NSMutableAttributedString(string: " By doing so, you acknowledge that the personal information provided will be used solely for the stated purpose and will be handled in accordance with the Personal Data Protection Act(PDPA) guidelines.")
        text3.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "HelveticaNeue-Medium", size: 13)!,
                          range: NSRange(location: 0, length: text3.length))
        text3.addAttribute(NSAttributedString.Key.foregroundColor, value: textColor, range: NSRange(location: 0, length: text3.length))
      
        // Adding it all together
        text.append(text3)
        
//        let interactableText2 = NSMutableAttributedString(string: "Privacy Policy")
//        interactableText2.addAttribute(NSAttributedString.Key.font,
//                                      value: UIFont(name: "Lato-Bold", size: 13)!,
//                                      range: NSRange(location: 0, length: interactableText2.length))
//        interactableText2.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
//            NSRange.init(location: 0, length: interactableText2.length));
//        // Adding the link interaction to the interactable text
//        interactableText2.addAttribute(NSAttributedString.Key.link,
//                                      value: "privacylink",
//                                      range: NSRange(location: 0, length: interactableText2.length))
//        interactableText2.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.systemBlue, range: NSRange(location: 0, length: interactableText2.length))
//        text.append(interactableText2)
//        
//        
//        let text4 = NSMutableAttributedString(string: " before using this application.")
//        text4.addAttribute(NSAttributedString.Key.font,
//                          value: UIFont(name: "Lato-Regular", size: 13)!,
//                          range: NSRange(location: 0, length: text3.length))
//        text4.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.white, range: NSRange(location: 0, length: text4.length))
        // Adding it all together
     //   text.append(text4)
        text.addAttribute(NSAttributedString.Key.foregroundColor,
                          value: textColor,
                           range: NSRange(location: 0, length: text.length))
        // Set the text view to contain the attributed text
        txtView.attributedText = text
        txtView.linkTextAttributes = [NSAttributedString.Key.foregroundColor: textColor]

        
        // Disable editing, but enable selectable so that the link can be selected
        txtView.isEditable = false
        txtView.isSelectable = true
        txtView.delegate = self
    }
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange) -> Bool {
        if (URL.absoluteString == "privacylink"){
            let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
            privacyPolicyVC.type = "privacy"
            self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
        }
        else if  (URL.absoluteString == "termslink"){
            let privacyPolicyVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
            privacyPolicyVC.type = "terms"
            self.navigationController?.pushViewController(privacyPolicyVC, animated: true)
        }
        return false
    }
    override func viewDidLayoutSubviews() {
        
        super.viewDidLayoutSubviews()
        if isFromStart == false{
            view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        }
        
    }
   
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 0{
            return isFromStart == true ? 0  : super.tableView(tableView, heightForRowAt: indexPath)
        }
        if indexPath.row == 1{
            return  isFromStart ? 250 : 220// super.tableView(tableView, heightForRowAt: indexPath)
        }
        else  if indexPath.row == 2{
            if isFromStart == true{
                return self.selectedProperty == "0" ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
            }
            else{
                return super.tableView(tableView, heightForRowAt: indexPath)
            }
        }
        else  if indexPath.row == 3{
            return 0
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
   
    @objc func donedatePicker(){self.view.endEditing(true)
    }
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
    @IBAction func actionSelectProperty(_ sender: UIButton){
        self.view.endEditing(true)
        
//        let sorted = self.propertyList.sorted( by: { Int($0.0)! < Int($1.0)!})
//        let valuesArraySorted = Array(sorted.map({ $0.value }))
       
        let dropDown_Property = DropDown()
        dropDown_Property.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Property.dataSource = self.propertyList.map { $0.company_name }
        //valuesArraySorted//self.propertyList.allValues as! [String]
        dropDown_Property.show()
        dropDown_Property.selectionAction = { [unowned self] (index: Int, item: String) in
            
            lbl_Property.text = item
            lbl_Property.textColor = textColor
            if let prop = propertyList.first(where: { $0.company_name  == item }) {
                selectedProperty  = "\(prop.id)"
                selectedBlock = "0"
                selectedUnit = "0"
                lbl_Block.text = "Please select"
                lbl_Unit.text = "Please select"
                lbl_Block.textColor = placeholderColor
                lbl_Unit.textColor = placeholderColor
                self.tableView.reloadData()
                self.getBlocksLists()
            }
        }
        
    }
    @IBAction func actionSelectBlock(_ sender: UIButton){
        self.view.endEditing(true)
        
//        let sorted = self.blockList.sorted( by: { Int($0.0)! < Int($1.0)!})
//        let valuesArraySorted = Array(sorted.map({ $0.value }))
//       
        
        let dropDown_Property = DropDown()
        dropDown_Property.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Property.dataSource = self.blockList.map { $0.building }
        //valuesArraySorted//self.blockList.allValues as! [String]
        dropDown_Property.show()
        dropDown_Property.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            lbl_Block.text = item
            lbl_Block.textColor = textColor
            
            if let prop = blockList.first(where: { $0.building  == item }) {
                selectedBlock  = "\(prop.id)"
                self.getUnitsLists()
            }
        }
        
    }
    @IBAction func actionSelectUnit(_ sender: UIButton){
        self.view.endEditing(true)
//        let sorted = self.unitList.sorted( by: { Int($0.0)! < Int($1.0)!})
//        let valuesArraySorted = Array(sorted.map({ $0.value }))
//       
//        
        let dropDown_Property = DropDown()
        dropDown_Property.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Property.dataSource = self.unitList.map { $0.unit }
        dropDown_Property.show()
        dropDown_Property.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            lbl_Unit.text = item
            lbl_Unit.textColor = textColor
            if let prop = unitList.first(where: { $0.unit  == item }) {
                selectedUnit  = "\(prop.id)"
            }
        }
        
    }
    @IBAction func actionSelectCountry(_ sender: UIButton){
        self.view.endEditing(true)
      
       
//        var sortedArray = self.countryList.sorted( by: { $0.value < $1.value})
        
        
        
//        var valuesArraySorted = Array(sortedArray.map({ $0.value }))
//        
//        if let index = valuesArraySorted.firstIndex(of: "Singapore") {
//            valuesArraySorted.remove(at: index)
//        }
//        if let index = valuesArraySorted.firstIndex(of: "Malaysia") {
//            valuesArraySorted.remove(at: index)
//        }
//        let fixed = ["Singapore", "Malaysia"]
//        valuesArraySorted = fixed + valuesArraySorted
        let dropDown_Property = DropDown()
        dropDown_Property.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Property.dataSource = self.countryList.map { $0.country_name }
        dropDown_Property.show()
        dropDown_Property.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            lbl_Country.text = item
            lbl_Country.textColor = textColor
            if let prop = countryList.first(where: { $0.country_name  == item }) {
                selectedCountry  = "\(prop.id)"
            }
        }
        
    }
    @IBAction func actionSelectUserRole(_ sender: UIButton){
        self.view.endEditing(true)
        let dropDown_Property = DropDown()
        
//        let sorted = self.userRolesList.sorted( by: { Int($0.0)! < Int($1.0)!})
//        var valuesArraySorted = Array(sorted.map({ $0.value }))
//       
//        if let index = valuesArraySorted.firstIndex(of: "Owner") {
//            valuesArraySorted.remove(at: index)
//        }
        
        dropDown_Property.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Property.dataSource = self.userRolesList.map { $0.name }
        dropDown_Property.show()
        dropDown_Property.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            lbl_UserType.text = item
            lbl_UserType.textColor = textColor
            if let prop = userRolesList.first(where: { $0.name  == item }) {
                selectedRole  = "\(prop.id)"
                if selectedRole == "29"{
                    for vw in self.arr_tenancyViews{
                        vw.isHidden = false
                    }
                    self.topSpace_VehiclePlate.constant = 50.0
                }
                else{
                    for vw in self.arr_tenancyViews{
                        vw.isHidden = true
                    }
                    self.topSpace_VehiclePlate.constant = 16.0
                }
            }
        }
        
    }
    @IBAction func actionCheckCall(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
        
    }
    @IBAction func actionCheckAgreeToTerms(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
        if sender.isSelected{
            btn_Submit.isEnabled = true
            btn_Submit.alpha = 1.0
        }
        else{
            btn_Submit.isEnabled = false
            btn_Submit.alpha = 0.5
        }
    }
    @IBAction func actionUploadPhoto(_ sender: UIButton) {
        self.view.endEditing(true)
        self.pickerIndex = sender.tag
        
        DispatchQueue.main.async {
            self.alertView_upload.delegate = self
            self.alertView_upload.showInView(self.view)
        }
       /* let alert = UIAlertController(title: "Photo Upload", message: "Please Select an Option", preferredStyle: .actionSheet)
        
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
        })*/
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
    func dismissPicker(){
        imagePicker.dismiss(animated: true, completion: nil)
    }
    @IBAction func actionSubmit(_ sender: UIButton){
        
        guard self.selectedBlock != "0" else {
            self.displayErrorAlert(alertStr: "Please select the block", title: "Oops")
            return
        }
        
        guard self.selectedUnit != "0" else {
            self.displayErrorAlert(alertStr: "Please select the unit", title: "Oops")
            return
        }
        guard txt_FirstName.text!.count  > 0 else {
            self.displayErrorAlert(alertStr: "Please enter first name", title: "Oops")
            return
            
        }
        guard txt_LastName.text!.count  > 0 else {
            self.displayErrorAlert(alertStr: "Please enter last name", title: "Oops")
            return
            
        }
        guard txt_Email.text!.isValidEmail() == true else {
            displayErrorAlert(alertStr: "Please enter a valid email address", title: "")
            return
        }
        guard txt_ContactNo.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter the contact mobile", title: "")
            return
        }
        guard textView_MailingAddress.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter the mailing address", title: "")
            return
        }
        guard self.selectedRole != "0" else {
            self.displayErrorAlert(alertStr: "Please select the user type", title: "Oops")
            return
        }
//        guard profileUploaded == true else {
//            self.displayErrorAlert(alertStr: "Please upload face recognition photo", title: "Oops")
//            return
//            
//        }
        if  self.selectedRole == "29" && filePath == nil  {
            self.displayErrorAlert(alertStr: "Please upload tenancy agreement", title: "Oops")
            
            
        }
        else{
            self.registerUser()
        }
        
    }
    //MARK: ******  PARSING *********
    func getPropertyLists(){
        ApiService.getPropertyLists( completion: { status, result, error in
            
            
            if status  && result != nil{
                if let response = (result as? PropertyListModal){
                    if response.data != nil{
                        self.propertyList = response.data
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func getBlocksLists(){
        ApiService.get_BlocksList(parameters: ["property": self.selectedProperty ], completion:  { status, result, error in
            if status  && result != nil{
                if let response = (result as? PropertyListModal){
                    if response.data != nil{
                        self.blockList = response.data
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func getUnitsLists(){
        ApiService.get_BlockUnitsList(parameters: ["building": self.selectedBlock ], completion:  { status, result, error in
            if status  && result != nil{
                if let response = (result as? PropertyListModal){
                    if response.data != nil{
                        self.unitList = response.data
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func getCountryLists(){
        ApiService.get_CountriesList( completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? PropertyListModal){
                    if response.data != nil{
                        self.countryList = response.data
                      

                        
                        
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func getUserRolesLists(){
        ApiService.get_UserRolesList( isRegistration: isFromStart == true, completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? PropertyListModal){
                    if response.data != nil{
                        self.userRolesList = response.data
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    @IBAction func actionUploadFile(_ sender: UIButton){
        
        let types:  [UTType] = [UTType.pdf]
        //[String] = [kUTTypePDF as String, "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"]
        let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
        documentPicker.delegate = self
        documentPicker.allowsMultipleSelection = false
        documentPicker.shouldShowFileExtensions = true
        self.present(documentPicker, animated: true, completion: nil)
        
    }
    func registerUser(){
        ActivityIndicatorView.show("Loading")
        
        let params = NSMutableDictionary()
        params.setValue("\(selectedProperty)", forKey: "account_id")
        params.setValue(self.selectedBlock, forKey: "building_no")
        params.setValue(self.selectedUnit, forKey: "unit_no")
        params.setValue(txt_FirstName.text!, forKey: "first_name")
        params.setValue(txt_LastName.text!, forKey: "last_name")
        params.setValue(txt_Email.text!, forKey: "email")
        params.setValue(self.selectedRole, forKey: "role_id")
        params.setValue(txt_ContactNo.text!, forKey: "phone")
        params.setValue(textView_MailingAddress.text!, forKey: "mailing_address")
        params.setValue(self.selectedCountry, forKey: "country")
        params.setValue(txt_PostalCode.text!, forKey: "postal_code")
        params.setValue(txt_Vehicle1Plate.text!, forKey: "first_vehicle")
        params.setValue(txt_Vehicle2Plate.text!, forKey: "second_vehicle")
        params.setValue(btn_checkCall.isSelected ? "1" : "0", forKey: "receive_intercom")
        
        params.setValue(btn_checkAgree.isSelected ? "1" : "0", forKey: "accept_PDPA")
        
        if isFromStart == false{
            let userId =  UserInfoModalBase.currentUser?.data.user.id
            params.setValue("\(userId)", forKey: "user_id")
        }
      
        
        var arrData = [Data]()
    
        arrData.append(img_Face.image!.jpegData(compressionQuality: 0.5)! as NSData as Data)
    
        var docFiles = [[String:Any]]()
        if filePath != nil{
           
           
               
               
            if filePath != nil{
                    var file_extension = "application/pdf"
                let path = filePath!.absoluteString
                    let arr = path.components(separatedBy: ".")
                    if arr.count > 0{
                         file_extension = arr.last == "doc" || arr.last == "docx" ? "application/msword" : "application/pdf"
                        
                    }
                    docFiles.append(["name":"contract","image":fileData , "extension": file_extension])
              
                }
            
            
           
        }
        
        ApiService.submit_UserRegister(parameters: params as! [String : Any], datas: arrData, fileData: docFiles) { status, result, error in
       
       
                    ActivityIndicatorView.hiding()
                    if status  && result != nil{
                        if let response = (result as? RenovationBase){
                            if response.response == 2 && response.message == "Registration Successful"{
                               
                                
                                
                                let msg =  "Your registration request has been submitted successfully. Managing agent will revert back to you shortly. Thank you"
                                self.simpleAlert.simpledelegate = self
                                self.simpleAlert.showSuccessInView( self.view, title: msg, btnTitle: "Ok")
                           
                            }
                            else{
                                self.displayErrorAlert(alertStr: response.message, title: "Oops")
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
        
     
    
  
   
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.view.endEditing(true)
        let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\n leave this page?\nYour changes would not\n be saved."
        alertView.delegate = self
        alertView.showInView(self.view, title: msg, okTitle: "Back", cancelTitle: "Yes")
        
    }
  
 
}
extension UserRegisterTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
extension UserRegisterTableViewController: MessageAlertViewDelegate{
    func onHomeClicked() {
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    func onListClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    
}
extension UserRegisterTableViewController: UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
       
        return true
    }
   
}
extension UserRegisterTableViewController : UITextViewDelegate{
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
          // lbl_Count.text = "\(textView.text.count) / 1000 Words"
            //"\(maxLength - textView.text.count)"
       }
       
     /*  func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
           return textView.text.count + (text.count - range.length) <= maxLength
       }
 */
}
extension  UserRegisterTableViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage
        profileUploaded = true
//        if self.pickerIndex == 1 {
//            self.btn_FeedbackImg1.image = choosenImage
//        }
//        else{
//            self.btn_FeedbackImg2.image = choosenImage
//        }
        img_Face.image = choosenImage
        picker.dismiss(animated: true, completion: nil)
        
       
    }
}
extension UserRegisterTableViewController: UploadOptionsViewDelegate{
    func onCameraClicked() {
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
    
    func onGalleryClicked() {
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    
}

extension UserRegisterTableViewController: UIDocumentMenuDelegate,UIDocumentPickerDelegate{
    

    
    public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        print("import result : \(myURL)")
        self.filePath = myURL
        var fileData1 = Data()
        do {
            fileData1 = try Data(contentsOf: myURL)
            
        }
        catch {
            print("Unable to read file data: ", error)
        }
        self.fileData = fileData1
        
        self.fileName = myURL.lastPathComponent
       
       
        self.img_Tenancy.image = UIImage(named: "eform1")
    }
          

    public func documentMenu(_ documentMenu:UIDocumentMenuViewController, didPickDocumentPicker documentPicker: UIDocumentPickerViewController) {
        documentPicker.delegate = self
        self.present(documentPicker, animated: true, completion: nil)
    }


    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        print("view was cancelled")
        self.dismiss(animated: true, completion: nil)
    }

}
extension UserRegisterTableViewController : SimpleDelegate{
    func onOkbuttonClicked(){
       
        self.navigationController?.popToRootViewController(animated: true)
    }
}
