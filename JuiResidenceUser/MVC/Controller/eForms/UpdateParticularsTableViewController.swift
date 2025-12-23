//
//  UpdateParticularsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 29/01/22.
//

import UIKit
import DropDown
var arr_Owners = [[String:String]]()
var arr_Tenants = [[String:String]]()

let kPassportNo = "PassportNo"



class UpdateParticularsTableViewController: NewBaseTableViewController {
    var eFormDetail: eFormDetailModalBase!
    var eForm : String!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var isToShowSucces = false
     //Outlets
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_Info1: UILabel!
    @IBOutlet weak var lbl_Info2: UILabel!
     @IBOutlet weak var table1_Ht: NSLayoutConstraint!
     @IBOutlet weak var table2_Ht: NSLayoutConstraint!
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
    @IBOutlet weak var txt_Unit: UITextField!
    @IBOutlet weak var txt_MailingAddress: UITextField!
    @IBOutlet weak var txt_Address: UITextField!
    @IBOutlet weak var txt_TenancyStart: UITextField!
    @IBOutlet weak var txt_TenancyEnd: UITextField!
    
    @IBOutlet weak var table_Owners: UITableView!
    @IBOutlet weak var table_Tenants: UITableView!

    @IBOutlet weak var imgView_signature1 : UIImageView!

    let view_Signature: SignatureView = SignatureView.getInstance
    var signature1 : UIImage!
    var owner = ""
    var dataSource = DataSource_UpdateParticulars()

    override func viewDidLoad() {
         super.viewDidLoad()
        arr_Owners = [[kName: "", kPassportNo: "", kContactNo: "", kVehicleNo: ""]]
        arr_Tenants = [[kName: "", kPassportNo: "", kContactNo: "", kVehicleNo: ""]]
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
       
      
           // * If residing at Jui Residences.
       //Mailing Address(if not residing at Jui Residences)
        let propertyName =  UserInfoModalBase.currentUser?.data.property.company_name ?? ""
        lbl_Info1.text = "* If residing at \(propertyName)"
        lbl_Info2.text = "Mailing Address(if not residing at \(propertyName))"
        
        
      //  txt_Resident.text = "\(fname) \(lname)"
      //  txt_Contact.text = UserInfoModalBase.currentUser?.data.moreInfo.phone
        txt_Address.text = UserInfoModalBase.currentUser?.data.user.email
            
        table_Owners.dataSource = dataSource
        table_Owners.delegate = dataSource
        dataSource.parentVc = self
        table_Owners.reloadData()
        table_Tenants.dataSource = dataSource
        table_Tenants.delegate = dataSource
        table_Tenants.reloadData()
        self.tableView.reloadData()
        let msg = IS_IPAD ?  "Update of Particulars has been submitted" :  "Update of Particulars\nhas been submitted"
        let msg1 = IS_IPAD ?  "Your form has been submitted and we will get back to you on the status of the application" :  "Your form has been submitted and we \nwill get back to you on the status of the\napplication"
        lbl_SuccessTitle.text = msg
        lbl_SuccessSubTitle.text = msg1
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
            //UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        txt_Unit.backgroundColor = .white
        txt_Address.backgroundColor = .white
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

        txt_TenancyStart.inputAccessoryView = toolbar
        txt_TenancyStart.inputView = datePicker

        txt_TenancyEnd.inputAccessoryView = toolbar
        txt_TenancyEnd.inputView = datePicker
        
   
      }
    @objc func done(){self.view.endEditing(true)
    }
    @objc func donedatePicker(){
        
            let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
        if txt_TenancyStart.isFirstResponder{
            txt_TenancyStart.text = formatter.string(from: datePicker.date)
            
        }

        else{
            txt_TenancyEnd.text = formatter.string(from: datePicker.date)
        }
        self.view.endEditing(true)
    }

    @objc func cancelDatePicker(){
       self.view.endEditing(true)
     }

     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            table1_Ht.constant = CGFloat(self.isToShowSucces == true ? 0 : 320 * arr_Owners.count + 10)
            table2_Ht.constant = CGFloat(self.isToShowSucces == true ? 0 : 320 * arr_Tenants.count)
            return CGFloat(self.isToShowSucces == true ? 0 : CGFloat(1210 + table1_Ht.constant + table2_Ht.constant))
                            //super.tableView(tableView, heightForRowAt: indexPath))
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
    func reload(){
        table_Owners.reloadData()
        table_Tenants.reloadData()
    }
     //MARK: ******  PARSING *********
  
    func submitAppication(){
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        let date_start = formatter.date(from: txt_TenancyStart.text!)
        let date_end = formatter.date(from: txt_TenancyEnd.text!)
        formatter.dateFormat = "yyyy-MM-dd"
        let dateStr_start = formatter.string(from: date_start ?? Date())
        let dateStr_end = formatter.string(from: date_end ?? Date())
        let dateStr_today = formatter.string(from:  Date())
        
        
        
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        params.setValue(txt_Unit.text!, forKey: "unit_no")
        params.setValue("", forKey: "contact_no")
        params.setValue(txt_MailingAddress.text!, forKey: "address")
        params.setValue(txt_Address.text!, forKey: "email")
        
        params.setValue(owner, forKey: "owner_name")
        params.setValue("99999", forKey: "contact_no")
        
        
        
      
        params.setValue(dateStr_today, forKey: "date_of_sign")
        params.setValue("\(dateStr_start)", forKey: "tenancy_start")
        params.setValue("\(dateStr_end)", forKey: "tenancy_end")
        var arrData = [Data]()
     if signature1 != nil{
         arrData.append(signature1.jpegData(compressionQuality: 0.5)! as NSData as Data)
     }
    
        
      
        for (indx, obj) in arr_Owners.enumerated(){
            
            
            
        params.setValue(obj[kName], forKey: "owner_name_\(indx+1)")
            params.setValue(obj[kPassportNo], forKey: "owner_nric_\(indx+1)")
            params.setValue(obj[kContactNo], forKey: "owner_contact_no_\(indx+1)")
                params.setValue(obj[kVehicleNo], forKey: "owner_vehicle_no_\(indx+1)")
        
        }

        for (indx, obj) in arr_Tenants.enumerated(){
            
            
            
        params.setValue(obj[kName], forKey: "tenant_name_\(indx+1)")
            params.setValue(obj[kPassportNo], forKey: "tenant_nric_\(indx+1)")
            params.setValue(obj[kContactNo], forKey: "tenant_contact_no_\(indx+1)")
                params.setValue(obj[kVehicleNo], forKey: "tenant_vehicle_no_\(indx+1)")
        
        }

        
        
        
        ApiService.submit_Particulars(parameters: params as! [String : Any], datas: arrData) { status, result, error in
          
        
      
                   
                    ActivityIndicatorView.hiding()
                    if status  && result != nil{
                        if let response = (result as? ParticularsBase){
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
                
                self.switchUnitForUser()
                
                self.navigationController?.popToRootViewController(animated: true)
            }
        }
    }
    @IBAction func actionNewOwner(_ sender: UIButton){
        let ownerInfo = [kName: "", kPassportNo: "", kContactNo: "", kVehicleNo: ""]
        arr_Owners.append(ownerInfo)
        self.table_Owners.reloadData()
        self.tableView.reloadData()
        
        }
    @IBAction func actionNewTenant(_ sender: UIButton){
        let tenantInfo = [kName: "", kPassportNo: "", kContactNo: "", kVehicleNo: ""]
        arr_Tenants.append(tenantInfo)
        self.table_Tenants.reloadData()
        self.tableView.reloadData()
        
        }
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionSubmittedForms(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        infoVC.formName = kUpdateParticulars
       // infoVC.unitsData = /[Str]/self.unitsData
       // infoVC.eForm = self.eForm
        infoVC.eFormDetail = self.eFormDetail
        
         //   infoVC.formType = .updateParticulars
            
       
      
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionSign1(_ sender: UIButton){
        self.view.endEditing(true)
        self.view_Signature.delegate = self
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.view_Signature.showInView(self.view, parent:self, tag: 1, name:  "\(fname) \(lname)")
       
        
    }
    
    @IBAction func actionSubmit(_sender: UIButton){
       

            guard txt_Unit.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide unit", title: "")
                return
            }
//            guard txt_MailingAddress.text!.count  > 0 else {
//                displayErrorAlert(alertStr: "Please enter mailing address", title: "")
//                return
//            }
        guard txt_Address.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide email address", title: "")
            return
        }
       
        
            guard txt_Address.text!.isValidEmail() == true else {
                displayErrorAlert(alertStr: "Please provide a valid email address", title: "")
                return
            }
        
     
        
           
      
        guard txt_TenancyStart.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please select tenancy start Date", title: "")
            return
        }
        guard txt_TenancyEnd.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please select tenancy end date", title: "")
            return
        }
      
        if signature1 == nil{
            displayErrorAlert(alertStr: "Owner's signature is required", title: "")
            return
        }
        else{
            var flag = false
            var err = ""
            if arr_Owners.count > 0{
            for obj in arr_Owners{
                if obj[kName]  == "" || obj[kPassportNo]  == "" || obj[kContactNo] == "" {
                    flag = true
                    err = obj[kName]  == "" ? "name" :
                    obj[kPassportNo]  == "" ? "passport" :
                    obj[kContactNo] == "" ? "contact" : ""
                    break
                }
            }
                if flag == true {
                    let msg = err == "name" ? "Please provide the owner's name" :
                    err == "passport" ? "Please provide  the owner's NRIC/Passport no." :
                    err == "contact" ? "Please provide owner's contact no." :
                    "Please provide the owner details"
                self.displayErrorAlert(alertStr: msg, title: "")
            }
            else{
                
                var flag1 = false
                var err = ""
                if arr_Tenants.count > 0{
                for obj in arr_Tenants{
                    if obj[kName]  == "" || obj[kPassportNo]  == "" || obj[kContactNo] == "" {
                        flag1 = true
                        err = obj[kName]  == "" ? "name" :
                        obj[kPassportNo]  == "" ? "passport" :
                        obj[kContactNo] == "" ? "contact" : ""
                        break
                    }
                }
                    if flag1 == true {
                        let msg = err == "name" ? "Please provide tenant's name" :
                        err == "passport" ? "Please provide  the tenant's NRIC/Passport no." :
                        err == "contact" ? "Please provide tenant's contact no." :
                        "Please provide the tenant details"
                    self.displayErrorAlert(alertStr: msg, title: "")
                }
                
                    else{
                submitAppication()
                    }
            }
                else{
                   
                    self.displayErrorAlert(alertStr: "Please provide alteast one tenant details", title: "")
                }
            }
            }
            else{
                self.displayErrorAlert(alertStr: "Please provide alteast one owner details", title: "")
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
extension UpdateParticularsTableViewController: PopUpMenuDelegate{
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
extension UpdateParticularsTableViewController: MenuViewDelegate{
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

extension UpdateParticularsTableViewController: UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Contact no"
               textView.textColor = placeholderColor
           }
    }
}
extension UpdateParticularsTableViewController:SignatureViewDelegate{
    func onDoneClicked(image: UIImage, name: String, signView: SignatureView) {
        if signView.tag == 1{
            self.signature1 = image
            owner = name
            self.imgView_signature1.image = image
        }
        else{
           
        }
    }
    
    
}
extension UpdateParticularsTableViewController: UITextFieldDelegate{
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



class DataSource_UpdateParticulars: NSObject, UITableViewDataSource, UITableViewDelegate , UITextFieldDelegate{
    var parentVc: UIViewController!
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
       
        return true
    }
  
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField.keyboardType == .phonePad{
        let maxLength = 14
        let currentString: NSString = (textField.text ?? "") as NSString
        let newString: NSString =
            currentString.replacingCharacters(in: range, with: string) as NSString
        return newString.length <= maxLength
        }
//        else {
//            let maxLength = 9
//            let currentString: NSString = (textField.text ?? "") as NSString
//            let newString: NSString =
//                currentString.replacingCharacters(in: range, with: string) as NSString
//            return newString.length <= maxLength
//            }
        return true
    }
 
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {

        return 1;
    }

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  tableView.tag == 1 ? arr_Owners.count : arr_Tenants.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView.tag == 1{
        let cell = tableView.dequeueReusableCell(withIdentifier: "ownerCell") as! OwnerTableViewCell
       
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
        cell.btn_Close.addTarget(self, action: #selector(self.actionCloseOwner(_:)), for: .touchUpInside)
        
        
        cell.txt_Name.tag = indexPath.row
        cell.txt_Name.addTarget(self, action: #selector(ownerNameValueChanged), for: .editingChanged)
            cell.txt_PassportNo.tag = indexPath.row
            cell.txt_PassportNo.addTarget(self, action: #selector(ownerPassportValueChanged), for: .editingChanged)
            
            cell.txt_ContactNo.tag = indexPath.row
            cell.txt_ContactNo.addTarget(self, action: #selector(ownerContactValueChanged), for: .editingChanged)
            
            
            //ToolBar
              let toolbar = UIToolbar();
              toolbar.sizeToFit()
              let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
            let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
            

            toolbar.setItems([spaceButton,doneButton], animated: false)

       // add toolbar to textField
            cell.txt_ContactNo.inputAccessoryView = toolbar
            
            cell.txt_VehicleNo.tag = indexPath.row
            cell.txt_VehicleNo.addTarget(self, action: #selector(ownerVehicleValueChanged), for: .editingChanged)
            
            
      
       // cell.txt_FileCategory.text = arr_Documents[indexPath.row][kFileType] as? String
            if arr_Owners[indexPath.row][kName] != ""{
                       
                       cell.txt_Name.text = arr_Owners[indexPath.row][kName]
            }
            if arr_Owners[indexPath.row][kPassportNo] != ""{
                
                cell.txt_PassportNo.text = arr_Owners[indexPath.row][kPassportNo]
            }
            if arr_Owners[indexPath.row][kContactNo] != ""{
                
                cell.txt_ContactNo.text = arr_Owners[indexPath.row][kContactNo]
            }
            if arr_Owners[indexPath.row][kVehicleNo] != ""{
                
                cell.txt_VehicleNo.text = arr_Owners[indexPath.row][kVehicleNo]
            }
       
            return cell
        }
        else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "tenantCell") as! OwnerTableViewCell
           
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
            cell.btn_Close.addTarget(self, action: #selector(self.actionCloseOwner(_:)), for: .touchUpInside)
            
            
            cell.txt_Name.tag = indexPath.row
            cell.txt_Name.addTarget(self, action: #selector(tenantNameValueChanged), for: .editingChanged)
                cell.txt_PassportNo.tag = indexPath.row
                cell.txt_PassportNo.addTarget(self, action: #selector(tenantPassportValueChanged), for: .editingChanged)
                
                cell.txt_ContactNo.tag = indexPath.row
                cell.txt_ContactNo.addTarget(self, action: #selector(tenantContactValueChanged), for: .editingChanged)
            //ToolBar
              let toolbar = UIToolbar();
              toolbar.sizeToFit()
              let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
            let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
            

            toolbar.setItems([spaceButton,doneButton], animated: false)

       // add toolbar to textField
            cell.txt_ContactNo.inputAccessoryView = toolbar
                cell.txt_VehicleNo.tag = indexPath.row
                cell.txt_VehicleNo.addTarget(self, action: #selector(tenantVehicleValueChanged), for: .editingChanged)
                
                
          
           // cell.txt_FileCategory.text = arr_Documents[indexPath.row][kFileType] as? String
                if arr_Tenants[indexPath.row][kName] != ""{
                           
                           cell.txt_Name.text = arr_Tenants[indexPath.row][kName]
                }
                if arr_Tenants[indexPath.row][kPassportNo] != ""{
                    
                    cell.txt_PassportNo.text = arr_Tenants[indexPath.row][kPassportNo]
                }
                if arr_Tenants[indexPath.row][kContactNo] != ""{
                    
                    cell.txt_ContactNo.text = arr_Tenants[indexPath.row][kContactNo]
                }
                if arr_Tenants[indexPath.row][kVehicleNo] != ""{
                    
                    cell.txt_VehicleNo.text = arr_Tenants[indexPath.row][kVehicleNo]
                }
           
                return cell
        }
      
    }
    @objc func done(){
        self.parentVc.view.endEditing(true)
    }
    @objc func ownerNameValueChanged(_ textField: UITextField){
        arr_Owners[textField.tag][kName] = textField.text!
    }
    @objc func ownerPassportValueChanged(_ textField: UITextField){
        arr_Owners[textField.tag][kPassportNo] = textField.text!
    }
    @objc func ownerContactValueChanged(_ textField: UITextField){
        arr_Owners[textField.tag][kContactNo] = textField.text!
    }
    @objc func ownerVehicleValueChanged(_ textField: UITextField){
        arr_Owners[textField.tag][kVehicleNo] = textField.text!
    }
    
    @objc func tenantNameValueChanged(_ textField: UITextField){
        arr_Tenants[textField.tag][kName] = textField.text!
    }
    @objc func  tenantPassportValueChanged(_ textField: UITextField){
        arr_Tenants[textField.tag][kPassportNo] = textField.text!
    }
    @objc func  tenantContactValueChanged(_ textField: UITextField){
        arr_Tenants[textField.tag][kContactNo] = textField.text!
    }
    @objc func  tenantVehicleValueChanged(_ textField: UITextField){
        arr_Tenants[textField.tag][kVehicleNo] = textField.text!
    }
    @IBAction func actionCloseOwner(_ sender: UIButton){
       
        arr_Owners.remove(at: sender.tag)
        DispatchQueue.main.async {
            (self.parentVc as! UpdateParticularsTableViewController).table_Owners.reloadData()
            (self.parentVc as! UpdateParticularsTableViewController).tableView.reloadData()
               }
        
    }
   
    @IBAction func actionCloseTenant(_ sender: UIButton){
       
        arr_Owners.remove(at: sender.tag)
        DispatchQueue.main.async {
            (self.parentVc as! UpdateParticularsTableViewController).table_Tenants.reloadData()
            (self.parentVc as! UpdateParticularsTableViewController).tableView.reloadData()
               }
        
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 320
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
       

    }
    
   
    
}
