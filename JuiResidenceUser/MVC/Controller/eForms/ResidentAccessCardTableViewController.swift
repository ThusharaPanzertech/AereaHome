//
//  ResidentAccessCardTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 24/01/22.
//

import UIKit
import DropDown

class ResidentAccessCardTableViewController: NewBaseTableViewController {
    var eFormDetail: eFormDetailModalBase!
    var eForm : String!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var isToShowSucces = false
     //Outlets
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
     @IBOutlet weak var lbl_Title: UILabel!
     @IBOutlet weak var lbl_SubTitle: UILabel!
    @IBOutlet weak var lbl_Info: UILabel!
    @IBOutlet weak var lbl_SuccessTitle: UILabel!
    @IBOutlet weak var lbl_SuccessSubTitle: UILabel!
     @IBOutlet weak var btn_Next: UIButton!
     @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
     @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet var arr_Buttons: [UIButton]!
    @IBOutlet var arr_Views: [UIView]!
    @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet weak var txt_Date: UITextField!
    @IBOutlet weak var txt_Owner: UITextField!
    @IBOutlet weak var txt_Unit: UITextField!
    @IBOutlet weak var txt_Contact: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var txt_Particulars: UITextField!
    @IBOutlet weak var txt_NomineeName: UITextField!
    @IBOutlet weak var txt_NomineeRelationship: UITextField!
    @IBOutlet weak var txt_NomineePassport: UITextField!
    @IBOutlet weak var txt_StartDate: UITextField!
    @IBOutlet weak var txt_EndDate: UITextField!
    @IBOutlet weak var txt_NomineeContact: UITextField!
    @IBOutlet weak var txt_NomineeEmail: UITextField!
    @IBOutlet weak var txt_AccessCardCount: UITextField!
    @IBOutlet weak var txt_SchlageCardCount: UITextField!
    //@IBOutlet weak var txt_SignDate: UITextField!
    @IBOutlet weak var imgView_signature1 : UIImageView!
    @IBOutlet weak var imgView_signature2 : UIImageView!
    @IBOutlet weak var btnCheckbox: UIButton!
  //  @IBOutlet weak var txtView_Details: UITextView!
    @IBOutlet var nomineeFields: [UIView]!
    let view_Signature: SignatureView = SignatureView.getInstance
    var signature1 : UIImage!
    var signature2 : UIImage!
    var owner = ""
    var nominee = ""
    
     var unitsData = [String: String]()
     override func viewDidLoad() {
         super.viewDidLoad()
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
         for fiekd in nomineeFields{
             fiekd.isUserInteractionEnabled = false
             fiekd.alpha = 0.5
         }
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
      /*  txtView_Details.inputAccessoryView = toolbar
        txtView_Details.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        txtView_Details.text = "Contact no"
        txtView_Details.delegate = self
        txtView_Details.textColor = placeholderColor
       */
        //ToolBar
          let toolbar1 = UIToolbar();
          toolbar1.sizeToFit()
          let doneButton1 = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton1 = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar1.setItems([spaceButton1,doneButton1], animated: false)
     
        txt_Contact.inputAccessoryView = toolbar1
        txt_NomineeContact.inputAccessoryView = toolbar1
        txt_AccessCardCount.inputAccessoryView = toolbar1
        txt_SchlageCardCount.inputAccessoryView = toolbar1
         let msg = IS_IPAD ? "Resident Access Card & Main Door Access has been submitted" : "Resident Access\nCard & Main Door\nAccess has been\n submitted"
         let msg1 = IS_IPAD ?  "Your form has been submitted and we will get back to you on the status of the application" :  "Your form has been submitted and we \nwill get back to you on the status of the\napplication"
        lbl_SuccessTitle.text = msg
        lbl_SuccessSubTitle.text = msg1
       let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
       let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
         txt_Particulars.text = "\(fname) \(lname)"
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
        
        let proertyName =  UserInfoModalBase.currentUser?.data.property.company_name ?? ""
        //hereby nominate my immediate **Family / Tenant whose particular is given below for the application of the Resident Access Card / Uni Main Door Digital Lock Access Card ** at Jui Residences.
        let text = NSMutableAttributedString(string: "hereby nominate my immediate ")
        text.addAttribute(NSAttributedString.Key.font,
                          value: UIFont(name: "Helvetica", size: 16)!,
                          range: NSRange(location: 0, length: text.length))
       

        
        
        let text1 = NSMutableAttributedString(string: "**Family / Tenant ")
        text1.addAttribute(NSAttributedString.Key.font,
                                      value: UIFont(name: "Lato-Bold", size: 16)!,
                                      range: NSRange(location: 0, length: text1.length))
         text.append(text1)
        
        let text2 = NSMutableAttributedString(string: "whose particular is given below for the application of the Resident Access Card / Uni Main Door Digital Lock Access Card ** at \(proertyName).")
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
        default:
            break
        }
        self.lbl_Title.text = title
        self.lbl_SubTitle.text = subtitle
        
        for vw in arr_Views{
            vw.layer.cornerRadius = 20.0
            vw.layer.masksToBounds = true
        }
        self.txt_Unit.text = role != "" ? "#" + role : ""
        self.txt_Unit.isUserInteractionEnabled = false
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
            field.delegate = self
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
            field.backgroundColor = field.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
        }
        configureDatePicker()
        let workerInfo = [kWorkerId: "", kWorkerName: "", kWorkerExpDate: ""]
        arr_Workers.append(workerInfo)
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
           
            return CGFloat(self.isToShowSucces == true ? 0 :  super.tableView(tableView, heightForRowAt: indexPath))
        }
        else  if indexPath.row == 2{
            return self.isToShowSucces == false ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        }
     
       return super.tableView(tableView, heightForRowAt: indexPath)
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
     //MARK: ******  PARSING *********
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
        params.setValue(dateStr_today, forKey: "reno_date")
        params.setValue(txt_NomineeName.text!, forKey: "in_charge_name")
        params.setValue(txt_Particulars.text!, forKey: "declared_by")
        params.setValue(txt_NomineePassport.text!, forKey: "passport_no")
        params.setValue(txt_NomineeContact.text!, forKey: "nominee_contact_no")
        params.setValue(txt_NomineeEmail.text!, forKey: "nominee_email")
        params.setValue(txt_AccessCardCount.text!, forKey: "no_of_card_required")
        params.setValue(txt_SchlageCardCount.text!, forKey: "no_of_schlage_required")
        params.setValue(relation, forKey: "relationship")
        params.setValue(dateStr_today, forKey: "date_of_sign")
        params.setValue(txt_StartDate.text == "" ? "" :  "\(dateStr_start)", forKey: "tenancy_start")
        params.setValue(txt_EndDate.text == "" ? "" : "\(dateStr_end)", forKey: "tenancy_end")
        var arrData = [Data]()
     if signature1 != nil{
         arrData.append(signature1.jpegData(compressionQuality: 0.5)! as NSData as Data)
     }
     if signature2 != nil{
         arrData.append(signature2.jpegData(compressionQuality: 0.5)! as NSData as Data)
     }
        
       
        
        
        
        ApiService.submit_DoorAccess(parameters: params as! [String : Any], datas: arrData) { status, result, error in
          
        
      
                   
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
                lbl_SwitchProperty.text = kCurrentUnitName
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
    @IBAction func actionSubmittedForms(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        infoVC.formName = kResidentAccessCard
        infoVC.unitsData = self.unitsData
       // infoVC.eForm = self.eForm
        infoVC.eFormDetail = self.eFormDetail
        
        //    infoVC.formType = .doorAccess
            
       
      
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionNomineeChecked(_ sender: UIButton){
       
        sender.isSelected = !sender.isSelected
      //  btnCheckbox.isSelected = sender.isSelected
//        if sender.isSelected == true{
//            for fiekd in nomineeFields{
//                fiekd.isUserInteractionEnabled = true
//                fiekd.alpha = 1.0
//            }
//        }
//        else{
//            for fiekd in nomineeFields{
//                fiekd.isUserInteractionEnabled = false
//                fiekd.alpha = 0.5
//            }
//        }
    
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
                for fiekd in nomineeFields{
                    fiekd.isUserInteractionEnabled = true
                    fiekd.alpha = 1.0
                }
            }
            else{
                for fiekd in nomineeFields{
                    fiekd.isUserInteractionEnabled = false
                    fiekd.alpha = 0.5
                    txt_StartDate.text = ""
                    txt_EndDate.text = ""
                }
            }
        }
    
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
                displayErrorAlert(alertStr: "Please provide the name of owner", title: "")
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
        guard txt_Particulars.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide particulars details", title: "")
            return
        }
        if btnCheckbox.isSelected == true{
        guard txt_NomineeName.text!.count  > 0 else {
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
            displayErrorAlert(alertStr: "Please select tenancy start Date", title: "")
            return
        }
        guard txt_EndDate.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please select tenancy end date", title: "")
            return
        }
        }
        
//        guard txt_StartDate.text!.count  > 0 else {
//            displayErrorAlert(alertStr: "Please enter tenancy start date", title: "")
//            return
//        }
//        guard txt_EndDate.text!.count  > 0 else {
//            displayErrorAlert(alertStr: "Please enter tenancy end date", title: "")
//            return
//        }
        guard txt_NomineeContact.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide nominee's contact no.", title: "")
            return
        }
        guard txt_NomineeEmail.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide nominee's email", title: "")
            return
        }
        
            guard txt_NomineeEmail.text!.isValidEmail() == true else {
                displayErrorAlert(alertStr: "Please enter a valid nominee email address", title: "")
                return
            }
        }
        guard txt_AccessCardCount.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter no. of access card required", title: "")
            return
        }
        guard txt_SchlageCardCount.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter no. of schlage/fab card required", title: "")
            return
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
            submitAppication()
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
        //    UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension ResidentAccessCardTableViewController: PopUpMenuDelegate{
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
extension ResidentAccessCardTableViewController: MenuViewDelegate{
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

extension ResidentAccessCardTableViewController: UITextFieldDelegate{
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
extension ResidentAccessCardTableViewController: UITextViewDelegate{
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
            textView.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
           }
        else{
            textView.backgroundColor = .white
        }
    }
}
extension ResidentAccessCardTableViewController:SignatureViewDelegate{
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
