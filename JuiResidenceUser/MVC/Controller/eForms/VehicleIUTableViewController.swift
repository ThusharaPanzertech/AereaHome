//
//  VehicleIUTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 26/01/22.
//

import UIKit
import MobileCoreServices
import UniformTypeIdentifiers
import DropDown
var arr_Documents = [[String: Any]]()

let kFileType =  "FileType"
class VehicleIUTableViewController: NewBaseTableViewController {
    var arr_FileType = [eFormFileType]()
    var eFormDetail: eFormDetailModalBase!
    var eForm : String!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var isToShowSucces = false
     //Outlets
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_Info: UILabel!
    @IBOutlet weak var table_Ht: NSLayoutConstraint!
     @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
     @IBOutlet weak var lbl_Title: UILabel!
     @IBOutlet weak var lbl_SubTitle: UILabel!
     @IBOutlet weak var lbl_SuccessTitle: UILabel!
     @IBOutlet weak var lbl_SuccessSubTitle: UILabel!
     @IBOutlet weak var btn_Next: UIButton!
     @IBOutlet weak var view_Background: UIView!
     @IBOutlet weak var view_Background1: UIView!
     @IBOutlet weak var imgView_Profile: UIImageView!
     @IBOutlet var arr_Buttons: [UIButton]!
     @IBOutlet var arr_Views: [UIView]!
     @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet weak var txt_Owner: UITextField!
    @IBOutlet weak var txt_Unit: UITextField!
    @IBOutlet weak var txt_Contact: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var txt_RegisteredOwner: UITextField!
    @IBOutlet weak var txt_LicenseNo: UITextField!
    @IBOutlet weak var txt_LabelNo: UITextField!
    @IBOutlet weak var txt_Particulars: UITextField!
    @IBOutlet weak var txt_NomineeName: UITextField!
    @IBOutlet weak var txt_NomineeRelationship: UITextField!
    @IBOutlet weak var txt_NomineePassport: UITextField!
    @IBOutlet weak var txt_StartDate: UITextField!
    @IBOutlet weak var txt_EndDate: UITextField!
    @IBOutlet weak var txt_NomineeContact: UITextField!
    @IBOutlet weak var txt_NomineeEmail: UITextField!
    @IBOutlet weak var txt_NomineeRegisteredOwner: UITextField!
    @IBOutlet weak var txt_NomineeLicenseNo: UITextField!
    @IBOutlet weak var txt_NomineeLabelNo: UITextField!
    @IBOutlet weak var table_Document: UITableView!
    @IBOutlet var nomineeFields: [UIView]!
    @IBOutlet var tenancyFields: [UIView]!
    @IBOutlet weak var btnCheckbox: UIButton!
    @IBOutlet weak var imgView_signature1 : UIImageView!
    @IBOutlet weak var imgView_signature2 : UIImageView!
   // @IBOutlet weak var txtView_Details: UITextView!
    let view_Signature: SignatureView = SignatureView.getInstance
    var signature1 : UIImage!
    var signature2 : UIImage!
    var owner = ""
    var nominee = ""
    var dataSource = DataSource_VehicleIU()
     var unitsData = [String: String]()
     override func viewDidLoad() {
         super.viewDidLoad()
         for fiekd in nomineeFields{
             fiekd.isUserInteractionEnabled = false
             fiekd.alpha = 0.5
         }
         for fiekd in tenancyFields{
             fiekd.isUserInteractionEnabled = false
             fiekd.alpha = 0.5
         }
        getEFormFileTypes()
        arr_Documents = [[kFileType: "", kFileName: "", kFilePath: ""]]
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
      /*  txtView_Details.inputAccessoryView = toolbar
        txtView_Details.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        txtView_Details.text = "Contact no"
        txtView_Details.delegate = self
        txtView_Details.textColor = placeholderColor*/
        //ToolBar
          let toolbar1 = UIToolbar();
          toolbar1.sizeToFit()
          let doneButton1 = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton1 = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar1.setItems([spaceButton1,doneButton1], animated: false)
     
        txt_Contact.inputAccessoryView = toolbar1
        txt_NomineeContact.inputAccessoryView = toolbar1
       
        table_Document.dataSource = dataSource
        table_Document.delegate = dataSource
        dataSource.parentVc = self
        table_Document.reloadData()
        self.table_Document.reloadData()
        self.tableView.reloadData()
         let msg = IS_IPAD ?  "Registration of Vehicle IU application has been submitted" :  "Registration of\nVehicle IU\napplication has\nbeen submitted"
         let msg1 = IS_IPAD ?  "Your form has been submitted and we will get back to you on the status of the application" :  "Your form has been submitted and we \nwill get back to you on the status of the\napplication"
        lbl_SuccessTitle.text = msg
        lbl_SuccessSubTitle.text = msg1
       let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
       let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
         
         self.txt_Particulars.text = "\(fname) \(lname)"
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
        txt_Owner.text = "\(fname) \(lname)"
        txt_Contact.text = UserInfoModalBase.currentUser?.data.moreInfo.phone
        txt_Email.text = UserInfoModalBase.currentUser?.data.user.email
            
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
      //  hereby nominate my immediate **Family / Tenant whose particular is given below for the registration of in-vehicle(IU) for residents' parking at Jui Residences.
        let proertyName =  UserInfoModalBase.currentUser?.data.property.company_name ?? ""
        let text = NSMutableAttributedString(string: "hereby nominate my immediate ")
        text.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Helvetica", size: 16)!,
                          range: NSRange(location: 0, length: text.length))
       

        
        
        let text1 = NSMutableAttributedString(string: "**Family / Tenant ")
        text1.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Helvetica-Bold", size: 16)!,
                                      range: NSRange(location: 0, length: text1.length))
         text.append(text1)
        
        let text2 = NSMutableAttributedString(string: "whose particular is given below for the registration of in-vehicle(IU) for residents' parking at \(proertyName).")
        text2.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Helvetica", size: 16)!,
                          range: NSRange(location: 0, length: text.length))
       
        text.append(text2)
        text.addAttribute(NSAttributedString.Key.foregroundColor, value: textColor, range: NSRange(location: 0, length: text.length))
        lbl_Info.attributedText = text

        for btn in arr_Buttons{
            btn.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            btn.layer.cornerRadius = 8.0
        }
         view_Background.layer.cornerRadius = 25.0
         view_Background.layer.masksToBounds = true
        view_Background1.layer.cornerRadius = 25.0
        view_Background1.layer.masksToBounds = true
        self.txt_Unit.text = role != "" ? "#" + role : ""
        self.txt_Unit.isUserInteractionEnabled = false
        var title = ""
        var subtitle = ""
        switch eForm {
        case kMovingInOut:
            title = kMovingInOut.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident & appointed mover)"
            break
        case kRenovationWork:
            title = kRenovationWork.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident & appointed contractor)"
            break
        case kResidentAccessCard:
            title = kResidentAccessCard.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by owner)"
            break
        case kVehicleRegistration:
            title = kVehicleRegistration.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by owner)"
            break
        default:
            break
        }
        self.lbl_Title.text = title
        self.lbl_SubTitle.text = subtitle
        
        for vw in arr_Views{
            vw.layer.cornerRadius = 20.0
            vw.layer.masksToBounds = true
        }
        
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
            field.delegate = self
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
            field.backgroundColor = field.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
        }
        configureDatePicker()
       
        self.tableView.reloadData()
     }
    func configureDatePicker(){
      //Formate Date
       datePicker.datePickerMode = .date
        datePicker.minimumDate = Date()

//        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
         let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

        toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)

        txt_StartDate.inputAccessoryView = toolbar
        txt_StartDate.inputView = datePicker

        txt_EndDate.inputAccessoryView = toolbar
        txt_EndDate.inputView = datePicker
        
    //    txt_SignDate.inputAccessoryView = toolbar
  //      txt_SignDate.inputView = datePicker

      }
    @objc func done(){self.view.endEditing(true)
    }
    @objc func donedatePicker(){
        
            let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
        if txt_StartDate.isFirstResponder{
            txt_StartDate.text = formatter.string(from: datePicker.date)
            
        }
//        else if txt_SignDate.isFirstResponder{
//            txt_SignDate.text = formatter.string(from: datePicker.date)
//
//        }
        else{
            txt_EndDate.text = formatter.string(from: datePicker.date)
        }
        self.view.endEditing(true)
    }

    @objc func cancelDatePicker(){
       self.view.endEditing(true)
     }

     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            table_Ht.constant = CGFloat(self.isToShowSucces == true ? 0 : 300 * arr_Documents.count
                                            + 5)
            return CGFloat(self.isToShowSucces == true ? 0 : CGFloat(2380 + 300 * arr_Documents.count))
                            //super.tableView(tableView, heightForRowAt: indexPath))
        }
        else  if indexPath.row == 2{
            return self.isToShowSucces == false ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        }
     
       return super.tableView(tableView, heightForRowAt: indexPath)
    }
     override func viewWillAppear(_ animated: Bool) {
         super.viewWillAppear(animated)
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
     override func getBackgroundImageName() -> String {
         let imgdefault = ""//UserInfoModalBase.currentUser?.data.property.defect_bg ?? ""
         return imgdefault
     }
    func reload(){
        table_Document.reloadData()
    }
     //MARK: ******  PARSING *********
    func getEFormFileTypes(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_eformFileTypes(parameters: ["property":propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? eFormFileTypeListModalBase){
                    self.arr_FileType = response.data
                    self.dataSource.arr_FileType = response.data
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
    func submitAppication(){
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        let date_start = formatter.date(from: txt_StartDate.text!)
        let date_end = formatter.date(from: txt_EndDate.text!)
        formatter.dateFormat = "yyyy-MM-dd"
        let dateStr_start = formatter.string(from: date_start ?? Date())
        let dateStr_end = formatter.string(from: date_end ?? Date())
        let dateStr_today = formatter.string(from:  Date())
        
        let relation = txt_NomineeRelationship.text == "Family" ? "1" :
        txt_NomineeRelationship.text == "Tenant" ? "2" :
        ""
        
        
                ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        params.setValue(txt_Owner.text!, forKey: "owner_name")
        params.setValue(txt_Unit.text!, forKey: "unit_no")
        params.setValue(txt_Contact.text!, forKey: "contact_no")
        params.setValue(txt_Email.text!, forKey: "email")
        
        params.setValue(txt_RegisteredOwner.text!, forKey: "owner_of_vehicle")
        params.setValue(txt_LicenseNo.text!, forKey: "licence_no")
        params.setValue(txt_LabelNo.text!, forKey: "iu_number")
        
        params.setValue(relation, forKey: "relationship")
        
        params.setValue(txt_NomineeName.text!, forKey: "in_charge_name")
        params.setValue(txt_Particulars.text!, forKey: "declared_by")
        params.setValue(txt_NomineePassport.text!, forKey: "passport_no")
        params.setValue(txt_NomineeContact.text!, forKey: "nominee_contact_no")
        params.setValue(txt_NomineeEmail.text!, forKey: "nominee_email")
        
        params.setValue(txt_NomineeRegisteredOwner.text!, forKey: "owner_of_nominee_vehicle")
        params.setValue(txt_NomineeLicenseNo.text!, forKey: "nominee_vehicle_licence_no")
        params.setValue(txt_NomineeLabelNo.text!, forKey: "nominee_vehicle_iu_number")
        
        params.setValue(dateStr_today, forKey: "date_of_sign")
        params.setValue(txt_StartDate.text! == "" ? "" : "\(dateStr_start)", forKey: "tenancy_start")
                        params.setValue(txt_EndDate.text! == "" ? "" :"\(dateStr_end)", forKey: "tenancy_end")
        var arrData = [Data]()
     if signature1 != nil{
         arrData.append(signature1.jpegData(compressionQuality: 0.5)! as NSData as Data)
     }
     if signature2 != nil{
         arrData.append(signature2.jpegData(compressionQuality: 0.5)! as NSData as Data)
     }
        
        var docFiles = [[String:Any]]()
        for (indx, obj) in arr_Documents.enumerated(){
            let type =  self.arr_FileType.first(where:{ $0.category == arr_Documents[indx][kFileType] as! String })
            let type_id = type?.id ?? 0
            if type_id != 0{
                params.setValue("\(type_id)", forKey: "cat_\(indx+1)")
            }
           
            if obj[kFileData] as? Data != nil{
                var file_extension = "application/pdf"
                let path = (obj[kFilePath] as! URL).absoluteString
                let arr = path.components(separatedBy: ".")
                if arr.count > 0{
                     file_extension = arr.last == "doc" || arr.last == "docx" ? "application/msword" : "application/pdf"
                    
                }
                docFiles.append(["name":"file_\(indx + 1)","image":obj[kFileData] as! Data, "extension": file_extension])
          
            }
           // params.setValue(obj[kFileType] as! String, forKey: "cat_\(indx+1)")
      /*      if obj[kFilePath] as? URL != nil{
                do {
                    var file_extension = "application/pdf"
                    var strUrl = (obj[kFilePath] as! URL).absoluteString
                    strUrl = (strUrl as NSString).removingPercentEncoding!
                    let safeURL = strUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
                 

                    let url = URL(fileURLWithPath: (obj[kFilePath] as! URL).path)
                    //URL(string: safeURL!)//URL(fileURLWithPath: safeURL)//(obj[kFilePath] as! URL).absoluteString)
                   // let fileData = try Data(contentsOf: url)
                    let fileData = try Data(contentsOf: url)
               // let fileData = try Data(contentsOf: obj[kFilePath] as! URL)
                    let path = (obj[kFilePath] as! URL).absoluteString
                    let arr = path.components(separatedBy: ".")
                    if arr.count > 0{
                         file_extension = arr.last == "doc" || arr.last == "docx" ? "application/msword" : "application/pdf"
                        
                    }
                    docFiles.append(["name":"file_\(indx + 1)","image":fileData, "extension": file_extension])
                }
                catch {
                    print("Unable to read file data: ", error)
                }
            }*/
        }
       

        
        
        
        ApiService.submit_VehicleIU(parameters: params as! [String : Any],imagedatas: arrData, datas: docFiles) { status, result, error in
          
        
      
                   
                    ActivityIndicatorView.hiding()
                    if status  && result != nil{
                        if let response = (result as? DoorAccessBase){
                            if response.response == 1{
                                self.isToShowSucces =  true
                                DispatchQueue.main.async {
                                self.tableView.reloadData()
                                    let indexPath = NSIndexPath(row: 0, section: 0)
                                    self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                                }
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
        
        
    
    
     //MARK: UIBUTTON ACTIONS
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
                lbl_SwitchProperty.text = kCurrentUnitName
                self.switchUnitForUser()
                
                self.navigationController?.popToRootViewController(animated: true)
            }
        }
    }
    @IBAction func actionNomineeChecked(_ sender: UIButton){
       
        sender.isSelected = !sender.isSelected
        if sender.isSelected == true{
            for fiekd in nomineeFields{
                fiekd.isUserInteractionEnabled = true
                fiekd.alpha = 1.0
            }
        }
        else{
            for fiekd in nomineeFields{
                fiekd.isUserInteractionEnabled = false
                fiekd.alpha = 0.5
            }
        }
    
    }
    @IBAction func actionRelation(_ sender: UIButton){
        self.view.endEditing(true)
        let dropDown_FileType = DropDown()
        dropDown_FileType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_FileType.dataSource = ["Family","Tenant"]
        dropDown_FileType.show()
        dropDown_FileType.selectionAction = { [unowned self] (index: Int, item: String) in
            txt_NomineeRelationship.text = item
            txt_NomineeRelationship.backgroundColor = .white
            if item == "Tenant"{
                for fiekd in tenancyFields{
                    fiekd.isUserInteractionEnabled = true
                    fiekd.alpha = 1.0
                }
            }
            else{
                for fiekd in tenancyFields{
                    fiekd.isUserInteractionEnabled = false
                    fiekd.alpha = 0.5
                    txt_StartDate.text = ""
                    txt_EndDate.text = ""
                }
            }
        }
    
    }
    @IBAction func actionNew(_ sender: UIButton){
        if arr_Documents.count < 6{
            let fileInfo = [kFileType: "", kFileName: "", kFilePath: "", kFileData: ""]
        arr_Documents.append(fileInfo)
        self.table_Document.reloadData()
        self.tableView.reloadData()
        }
        else{
            self.displayErrorAlert(alertStr: "", title: "You can upload to a maximum of 6 files")
        }
        
        }
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionSubmittedForms(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        infoVC.formName = kVehicleRegistration
        infoVC.unitsData = self.unitsData
       // infoVC.eForm = self.eForm
        infoVC.eFormDetail = self.eFormDetail
        
         //   infoVC.formType = .vehicleReg
            
       
      
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionSign1(_ sender: UIButton){
        self.view.endEditing(true)
        self.view_Signature.delegate = self
        self.view_Signature.showInView(self.view, parent:self, tag: 1, name: txt_Owner.text!)
       
        
    }
    @IBAction func actionSign2(_ sender: UIButton){
        self.view.endEditing(true)
        self.view_Signature.delegate = self
        self.view_Signature.showInView(self.view, parent:self, tag: 2, name: "")
       
        
    }
    @IBAction func actionSubmit(_sender: UIButton){
       
//        self.isToShowSucces =  true
//        DispatchQueue.main.async {
//        self.tableView.reloadData()
//            let indexPath = NSIndexPath(row: 0, section: 0)
//            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
//        }
            guard txt_Owner.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide name of owner", title: "")
                return
            }
            guard txt_Unit.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide unit", title: "")
                return
            }
        guard txt_Contact.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide contact number", title: "")
            return
        }
        guard txt_Email.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide email", title: "")
            return
        }
        
            guard txt_Email.text!.isValidEmail() == true else {
                displayErrorAlert(alertStr: "Please provide a valid email address", title: "")
                return
            }
        if btnCheckbox.isSelected == true{
        guard txt_RegisteredOwner.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the vehicle registered owner's name", title: "")
            return
        }
        guard txt_LicenseNo.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the license plate no.", title: "")
            return
        }
        guard txt_LabelNo.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the vehicle IU no.", title: "")
            return
        }
        }
        guard txt_Particulars.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide particulars details", title: "")
            return
        }
        if btnCheckbox.isSelected == true{
            guard txt_NomineeName.text!.count  > 0  else {
                displayErrorAlert(alertStr: "Please provide the nominee's name", title: "")
                return
            }
            guard txt_NomineeRelationship.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please select nominee's relationship", title: "")
                return
            }
            guard txt_NomineePassport.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide Passport/NRIC no. of nominee", title: "")
                return
            }
            
            if txt_NomineeRelationship.text == "Tenant"{
                guard txt_StartDate.text!.count  > 0 else {
                    displayErrorAlert(alertStr: "Please select tenancy start date", title: "")
                    return
                }
                guard txt_EndDate.text!.count  > 0 else {
                    displayErrorAlert(alertStr: "Please select tenancy end date", title: "")
                    return
                }
            }
            guard txt_NomineeContact.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide nominee's contact no.", title: "")
                return
            }
            guard txt_NomineeEmail.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide nominee's email", title: "")
                return
            }
            
            guard txt_NomineeEmail.text!.isValidEmail() == true else {
                displayErrorAlert(alertStr: "Please provide a valid nominee email address", title: "")
                return
            }
        }
        if btnCheckbox.isSelected == true{
        guard txt_NomineeRegisteredOwner.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the vehicle registered owner's name", title: "")
            return
        }
        
        guard txt_NomineeLicenseNo.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the license plate no.", title: "")
            return
        }
        guard txt_NomineeLabelNo.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the vehicle IU no.", title: "")
            return
        }
        }
//        guard txt_SignDate.text!.count  > 0 else {
//            displayErrorAlert(alertStr: "Please enter date of sign", title: "")
//            return
//        }
        if signature1 == nil{
            displayErrorAlert(alertStr: "Owner's signature is required", title: "")
            return
        }
        else{
            var flag = false
            if arr_Documents.count > 0{
            for obj in arr_Documents{
                if obj[kFileName] as! String == "" || obj[kFileType] as! String == "" ||  obj[kFilePath] as? URL == nil{
                    flag = true
                    break
                }
            }
                if flag == true {
                self.displayErrorAlert(alertStr: "Please upload the relevant file for the selected file category", title: "")
            }
            else{
                submitAppication()
            }
            }
            else{
                self.displayErrorAlert(alertStr: "Please select the file category", title: "")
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
extension VehicleIUTableViewController: PopUpMenuDelegate{
    func onCloseClicked(_ sender: UIButton) {
        self.popUpMenu.closeAlert()
    }
    
    func onPopUpMenuClicked(_ sender: UIButton) {
        switch sender.tag {
        case 6:
             
            self.actionAppointmemtUnitTakeOver(sender)
            break
        case 7:
             
            self.actionDefectList(sender)
            break
        case 8:
             
            self.actionAppointmentJointInspection(sender)
            break
        case 9:
             
            self.actionFacilityBooking(sender)
            break
        case 10:
             
            self.actionFeedback(sender)
            break
        case 11:
             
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
extension VehicleIUTableViewController: MenuViewDelegate{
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

extension VehicleIUTableViewController: UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
        textView.backgroundColor = .white
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Contact no"
               textView.textColor = placeholderColor
            textView.backgroundColor =  UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
           }
        else{
            textView.backgroundColor = .white
        }
    }
}
extension VehicleIUTableViewController:SignatureViewDelegate{
    func onDoneClicked(image: UIImage, name: String, signView: SignatureView) {
        if signView.tag == 1{
            self.signature1 = image
            owner = name
            self.imgView_signature1.image = image
        }
        else{
            self.signature2 = image
            nominee = name
            self.imgView_signature2.image = image
        }
    }
    
    
}
extension VehicleIUTableViewController: UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
       
        return true
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.backgroundColor = textField.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
    }
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        
        textField.backgroundColor = .white
    }
}



class DataSource_VehicleIU: NSObject, UITableViewDataSource, UITableViewDelegate , UITextFieldDelegate{
    var parentVc: UIViewController!
    var pickerIndex = 0
    var arr_FileType = [eFormFileType]()
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
       
        return true
    }
   
 
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {

        return 1;
    }

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      return  arr_Documents.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "vehicleCell") as! VehicleIUTableViewCell
       
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        //dropShadow()
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
         for field in cell.arr_Textfield{
            field.delegate = self
        }
       
        cell.view_Outer.addGestureRecognizer(tap)
        cell.lbl_Index.text = "\(indexPath.row + 1)"
     
        cell.selectionStyle = .none
       
        cell.btn_Close.tag = indexPath.row
        cell.btn_Close.addTarget(self, action: #selector(self.actionClose(_:)), for: .touchUpInside)
        cell.btnFile.tag = indexPath.row
        cell.btnFile.addTarget(self, action: #selector(self.actionUploadFile(_:)), for: .touchUpInside)
        cell.btnFileType.tag = indexPath.row
        cell.btnFileType.addTarget(self, action: #selector(self.actionFileType(_:)), for: .touchUpInside)
        
        
        cell.txt_FileCategory.tag = indexPath.row
        cell.txt_FileCategory.addTarget(self, action: #selector(idValueChanged), for: .editingChanged)
        
        let type =  self.arr_FileType.first(where:{ $0.category == arr_Documents[indexPath.row][kFileType] as! String })
        let type_id = type?.id ?? 0
        if type_id != 0{
            cell.txt_FileCategory.text  =  type?.category
        }
       // cell.txt_FileCategory.text = arr_Documents[indexPath.row][kFileType] as? String
        if arr_Documents[indexPath.row][kFilePath] as? URL == nil{
            
            cell.imgFile.image = UIImage(named: "add_doc")
        }
        else{
            cell.imgFile.image = UIImage(named: "doc1")
        }
            return cell
      
    }
    @objc func idValueChanged(_ textField: UITextField){
        arr_Documents[textField.tag][kFileType] = textField.text!
    }
   
    @IBAction func actionFileType(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
       
        let dropDown_FileType = DropDown()
        dropDown_FileType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_FileType.dataSource = arr_FileType.map {$0.category}
        dropDown_FileType.show()
        dropDown_FileType.selectionAction = { [unowned self] (index: Int, item: String) in
            var file = arr_Documents[sender.tag]
            
            
            let type =  self.arr_FileType.first(where:{ $0.category == item })
            let type_id = type?.id ?? 0
            if type_id != 0{
                file[kFileType] =  "\(item)"
            }
            arr_Documents[sender.tag] = file
            (self.parentVc as! VehicleIUTableViewController).reload()
        }
    
    }
   
    @IBAction func actionClose(_ sender: UIButton){
       
        arr_Documents.remove(at: sender.tag)
        DispatchQueue.main.async {
            (self.parentVc as! VehicleIUTableViewController).table_Document.reloadData()
            (self.parentVc as! VehicleIUTableViewController).tableView.reloadData()
               }
        
    }
    @IBAction func actionUploadFile(_ sender: UIButton){
        let file = arr_Documents[sender.tag]
        if file[kFilePath] as? URL == nil{
            
            
            
            
            pickerIndex = sender.tag
            let types:  [UTType] = [UTType.pdf]
            //[String] = [kUTTypePDF as String, "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"]
            let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
            documentPicker.delegate = self
            documentPicker.allowsMultipleSelection = false
            documentPicker.shouldShowFileExtensions = true
            (self.parentVc as! VehicleIUTableViewController).present(documentPicker, animated: true, completion: nil)

          /*
            let importMenu: UIDocumentPickerViewController = UIDocumentPickerViewController(documentTypes: [String(kUTTypePDF), "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"], in: .import)
            if #available(iOS 11.0, *) {
                importMenu.allowsMultipleSelection = false
            }
            importMenu.shouldShowFileExtensions = true
            
            importMenu.modalPresentationStyle = .formSheet
            (self.parentVc as! VehicleIUTableViewController).present(importMenu, animated: true)
            
            */
            
            
            
        }
                                    }
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 290
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
       

    }
    
   
    
}
extension DataSource_VehicleIU: UIDocumentMenuDelegate,UIDocumentPickerDelegate,UINavigationControllerDelegate{
    
//    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
//            var selectedFileData = [String:String]()
//            let file = urls[0]
//            do{
//                let fileData = try Data.init(contentsOf: file.absoluteURL)
//
//                selectedFileData["filename"] = file.lastPathComponent
//                selectedFileData["data"] = fileData.base64EncodedString(options: .lineLength64Characters)
//
//            }catch{
//                print("contents could not be loaded")
//            }
//        }
    
    public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        print("import result : \(myURL)")
        var file = arr_Documents[pickerIndex]
        file[kFilePath] = myURL
        var fileData = Data()
        do {
            fileData = try Data(contentsOf: myURL)
           
        }
        catch {
            print("Unable to read file data: ", error)
        }
        file[kFileData] = fileData
        
        let filename = myURL.lastPathComponent
        file[kFileName] = filename
        arr_Documents[pickerIndex] = file
        (self.parentVc as! VehicleIUTableViewController).reload()
    }
          

    public func documentMenu(_ documentMenu:UIDocumentMenuViewController, didPickDocumentPicker documentPicker: UIDocumentPickerViewController) {
        documentPicker.delegate = self
        (self.parentVc as! VehicleIUTableViewController).present(documentPicker, animated: true, completion: nil)
    }


    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        print("view was cancelled")
        (self.parentVc as! VehicleIUTableViewController).dismiss(animated: true, completion: nil)
    }

}
