//
//  MoveInOutTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 20/01/22.
//

import UIKit
import DropDown
var arr_Workers = [[String: String]]()
let kWorkerId = "Id"
let kWorkerIdType = "IdType"
let kWorkerExpDate = "ExpiryDate"
let kWorkerName = "WorkerName"

class MoveInOutTableViewController: NewBaseTableViewController {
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
    @IBOutlet weak var lbl_SuccessTitle: UILabel!
    @IBOutlet weak var lbl_SuccessSubTitle: UILabel!
     @IBOutlet weak var btn_Next: UIButton!
     @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
     @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet var arr_Buttons: [UIButton]!
    @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet weak var txt_Date: UITextField!
    @IBOutlet weak var txt_Resident: UITextField!
    @IBOutlet weak var txt_Unit: UITextField!
    @IBOutlet weak var txt_Contact: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var txt_Company: UITextField!
    @IBOutlet weak var txt_Person: UITextField!
    @IBOutlet weak var txt_PersonContact: UITextField!
    @IBOutlet weak var txt_StartDate: UITextField!
    @IBOutlet weak var txt_EndDate: UITextField!
    
    @IBOutlet weak var table_Workers: UITableView!
    var dataSource = DataSource_MoveInOut()
     var unitsData = [String: String]()
     override func viewDidLoad() {
         super.viewDidLoad()
        arr_Workers = [[String: String]]()
        //ToolBar
          let toolbar1 = UIToolbar();
          toolbar1.sizeToFit()
          let doneButton1 = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton1 = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar1.setItems([spaceButton1,doneButton1], animated: false)
     
        txt_Contact.inputAccessoryView = toolbar1
        txt_PersonContact.inputAccessoryView = toolbar1
         let msg = IS_IPAD ?  "Moving in & out Application has been submitted" :  "Moving in & out\nApplication has\nbeen submitted"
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
         let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
         if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
             self.imgView_Logo.af_setImage(withURL: url)
               
         }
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
        default:
            break
        }
        self.lbl_Title.text = title
        self.lbl_SubTitle.text = subtitle
        
        table_Workers.dataSource = dataSource
        table_Workers.delegate = dataSource
        dataSource.parentVc = self
        table_Workers.reloadData()
        
       
        configureDatePicker()
        let workerInfo = [kWorkerIdType: "", kWorkerId: "", kWorkerName: "", kWorkerExpDate: ""]
        arr_Workers.append(workerInfo)
        self.table_Workers.reloadData()
        self.tableView.reloadData()
        
        
        self.txt_Unit.text = role != "" ? "#" + role : ""
        self.txt_Unit.isUserInteractionEnabled = false
        
        txt_Resident.text = "\(fname) \(lname)"
        txt_Contact.text = UserInfoModalBase.currentUser?.data.moreInfo.phone
        txt_Email.text = UserInfoModalBase.currentUser?.data.user.email
         for field in arr_TextFields{
             field.layer.cornerRadius = 20.0
                field.layer.masksToBounds = true
               
                field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
                field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
             field.backgroundColor = field.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
             field.delegate = self
         }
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

        //ToolBar
          let toolbar1 = UIToolbar();
          toolbar1.sizeToFit()
          let doneButton1 = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton1 = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar1.setItems([spaceButton1,doneButton1], animated: false)
     
        txt_Contact.inputAccessoryView = toolbar1
        txt_PersonContact.inputAccessoryView = toolbar1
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
            var ht: CGFloat = 0
            for (indx,data) in arr_Workers.enumerated(){
                let data = arr_Workers[indx]
                let rowHt: CGFloat =  data[kWorkerIdType] == "Work Permit" ? 400 : 320
                ht = ht + rowHt
            }
            
            
           
          
            return CGFloat(self.isToShowSucces == true ? 0 :  CGFloat((ht) + 1135))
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
        
        
        
                ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        params.setValue(txt_Resident.text!, forKey: "resident_name")
        params.setValue(txt_Unit.text!, forKey: "unit_no")
        params.setValue(txt_Contact.text!, forKey: "contact_no")
        params.setValue(txt_Email.text!, forKey: "email")
        params.setValue(txt_Company.text!, forKey: "mover_comp")
        params.setValue(txt_Person.text!, forKey: "in_charge_name")
        params.setValue("", forKey: "comp_address")
        params.setValue(txt_PersonContact.text, forKey: "comp_contact_no")
        params.setValue("\(dateStr_start)", forKey: "moving_start")
        params.setValue("\(dateStr_end)", forKey: "moving_end")
        
        
        for (indx, obj) in arr_Workers.enumerated(){
            formatter.dateFormat = "dd/MM/yy"
            let date = formatter.date(from: obj[kWorkerExpDate]!)
            var  dateStr = ""
            if date != nil{
                formatter.dateFormat = "yyyy-MM-dd"
             dateStr = formatter.string(from: date!)
            }
            let id = obj[kWorkerIdType] == "Passport" ? 1 :
                obj[kWorkerIdType] == "NRIC" ? 2 :
                3
            params.setValue("\(id)", forKey: "id_type_\(indx+1)")
            params.setValue(obj[kWorkerName], forKey: "workman_\(indx+1)")
            params.setValue(obj[kWorkerId], forKey: "id_number_\(indx+1)")
            params.setValue(dateStr, forKey: "permit_expiry_\(indx+1)")
        
        }
        
        
        
        ApiService.submit_MoveInOut(parameters: params as! [String : Any], completion: { [self] status, result, error in
                   
                    ActivityIndicatorView.hiding()
                    if status  && result != nil{
                        if let response = (result as? MoveInOutBase){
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
                })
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
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionSubmittedForms(_ sender: UIButton){
            let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
            infoVC.formName = kMovingInOut
            infoVC.unitsData = self.unitsData
           // infoVC.eForm = self.eForm
            infoVC.eFormDetail = self.eFormDetail
            
            //    infoVC.formType = .moveInOut
                
           
          
            self.navigationController?.pushViewController(infoVC, animated: true)
            
        
    }
    @IBAction func actionNew(_ sender: UIButton){
        let workerInfo = [kWorkerIdType: "", kWorkerId: "", kWorkerName: "", kWorkerExpDate: ""]
        arr_Workers.append(workerInfo)
        self.table_Workers.reloadData()
        self.tableView.reloadData()
    }
    @IBAction func actionSubmit(_sender: UIButton){
       
//        self.isToShowSucces =  true
//        DispatchQueue.main.async {
//        self.tableView.reloadData()
//            let indexPath = NSIndexPath(row: 0, section: 0)
//            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
//        }
            guard txt_Resident.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide the name of resident", title: "")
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
        guard txt_Company.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the name of mover company", title: "")
            return
        }
        guard txt_Person.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the name of person in charge", title: "")
            return
        }
        guard txt_PersonContact.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide mover company's contact no.", title: "")
            return
        }
    guard txt_StartDate.text!.count  > 0 else {
        displayErrorAlert(alertStr: "Please select \"from date\"", title: "")
        return
    }
    guard txt_EndDate.text!.count  > 0 else {
        displayErrorAlert(alertStr: "Please select \"to date\"", title: "")
        return
    }
        guard arr_Workers.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter atleast one worker info", title: "")
            return
        }
        var flag = false
        var errType = ""
        for obj in arr_Workers{
            if obj[kWorkerIdType] != "Work Permit"{
                if obj[kWorkerId]  == "" || obj[kWorkerIdType]  == "" || obj[kWorkerName]  == "" {
                    flag = true
                    errType = obj[kWorkerId]  == "" ? "id" :
                    obj[kWorkerIdType]  == "" ? "idtype" :
                    obj[kWorkerName]  == "" ? "name" : ""
                    
                    
                    break
                }
            }
            else if obj[kWorkerIdType] == "Work Permit"{
                if obj[kWorkerId]  == "" || obj[kWorkerIdType]  == "" || obj[kWorkerName]  == "" || obj[kWorkerExpDate]  == "" {
                    flag = true
                    errType = obj[kWorkerId]  == "" ? "id" :
                    obj[kWorkerIdType]  == "" ? "idtype" :
                    obj[kWorkerName]  == "" ? "name" :
                    obj[kWorkerExpDate]  == "" ? "expiry" : ""
                    break
                }
            }
        }
        if flag == true{
            let msg = errType == "name" ? "Please provide the name of Workman/Sub-Contractors" :
            errType == "idtype" ? "Please select Id Type" :
            errType == "id" ? "Please provide NRIC/Passport no./Work permit no." :
            errType == "expiry" ? "Please select the  expiry date of Work permit" :
            "Please fill all the fields of workmen/sub contractor details"
            self.displayErrorAlert(alertStr: msg, title: "")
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
         //   UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension MoveInOutTableViewController: PopUpMenuDelegate{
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
        case 12:
             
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
extension MoveInOutTableViewController: MenuViewDelegate{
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
class DataSource_MoveInOut: NSObject, UITableViewDataSource, UITableViewDelegate {
    var parentVc: UIViewController!
    
 
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {

        return 1;
    }

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      return  arr_Workers.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "workerCell") as! MoveInOutTableViewCell
       
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
       
        //dropShadow()
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        cell.txt_Id.tag = indexPath.row
        cell.txt_ExpDate.tag = indexPath.row
        cell.txt_WorkerName.tag = indexPath.row
        
        cell.txt_IdType.text  = arr_Workers[indexPath.row][kWorkerIdType]
        cell.txt_Id.text  = arr_Workers[indexPath.row][kWorkerId]
        cell.txt_Id.addTarget(self, action: #selector(idValueChanged), for: .editingChanged)
        cell.txt_ExpDate.text  = arr_Workers[indexPath.row][kWorkerExpDate]
        cell.txt_ExpDate.addTarget(self, action: #selector(dateValueChanged), for: .editingChanged)
        cell.txt_WorkerName.text  = arr_Workers[indexPath.row][kWorkerName]
        cell.txt_WorkerName.addTarget(self, action: #selector(nameValueChanged), for: .editingChanged)
   
        
        cell.txt_Id.text = arr_Workers[indexPath.row][kWorkerId]
        cell.txt_ExpDate.text = arr_Workers[indexPath.row][kWorkerExpDate]
        cell.txt_WorkerName.text = arr_Workers[indexPath.row][kWorkerName]
      
        cell.view_Outer.addGestureRecognizer(tap)
        cell.lbl_Index.text = "\(indexPath.row + 1)"
     
        cell.selectionStyle = .none
       
        cell.btn_Close.tag = indexPath.row
        cell.btn_Close.addTarget(self, action: #selector(self.actionClose(_:)), for: .touchUpInside)
                
        cell.txt_IdType.isUserInteractionEnabled = false
        cell.btn_IdType.tag = indexPath.row
        cell.btn_IdType.addTarget(self, action: #selector(self.actionIdType(_:)), for: .touchUpInside)
        
        //ToolBar
                 let toolbar = UIToolbar();
                 toolbar.sizeToFit()
                 let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker(sender:)));
        doneButton.tag = indexPath.row
               let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
                let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

               toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)

        cell.txt_ExpDate.inputAccessoryView = toolbar
        cell.txt_ExpDate.inputView = (self.parentVc as! MoveInOutTableViewController).datePicker

        if arr_Workers[indexPath.row][kWorkerIdType] != "Work Permit"{
            for vw in   cell.arr_ViewsToHide{
                vw.isHidden = true
            }
        }
        else{
            for vw in   cell.arr_ViewsToHide{
                vw.isHidden = false
            }
        }
            return cell
      
    }
    @objc func donedatePicker(sender: UIBarButtonItem){
        
            let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
        let cell = (self.parentVc as! MoveInOutTableViewController).table_Workers.cellForRow(at: IndexPath(row: sender.tag, section: 0)) as! MoveInOutTableViewCell
        cell.txt_ExpDate.text = formatter.string(from: (self.parentVc as! MoveInOutTableViewController).datePicker.date)
        arr_Workers[sender.tag][kWorkerExpDate] = formatter.string(from: (self.parentVc as! MoveInOutTableViewController).datePicker.date)

        self.parentVc.view.endEditing(true)
    }

    @objc func cancelDatePicker(){
        self.parentVc.view.endEditing(true)
     }
    @IBAction func actionClose(_ sender: UIButton){
       
            arr_Workers.remove(at: sender.tag)
        DispatchQueue.main.async {
            (self.parentVc as! MoveInOutTableViewController).table_Workers.reloadData()
            (self.parentVc as! MoveInOutTableViewController).tableView.reloadData()
        }
        
    }
    @IBAction func actionIdType(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
        let dropDown_IdType = DropDown()
        dropDown_IdType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_IdType.dataSource = ["Passport", "NRIC", "Work Permit"]
        dropDown_IdType.show()
        dropDown_IdType.selectionAction = { [unowned self] (index: Int, item: String) in
            
            var workerData = arr_Workers[sender.tag]
            workerData[kWorkerIdType] = item
            
            arr_Workers[sender.tag] = workerData
            DispatchQueue.main.async {
                (self.parentVc as! MoveInOutTableViewController).table_Workers.reloadData()
                (self.parentVc as! MoveInOutTableViewController).tableView.reloadData()
            }
        }
      
        
    }
   
    
    @objc func idValueChanged(_ textField: UITextField){
        arr_Workers[textField.tag][kWorkerId] = textField.text!
    }
    @objc func dateValueChanged(_ textField: UITextField){
        arr_Workers[textField.tag][kWorkerExpDate] = textField.text!
    }
    @objc func nameValueChanged(_ textField: UITextField){
        arr_Workers[textField.tag][kWorkerName] = textField.text!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let data = arr_Workers[indexPath.row]
        
        return   data[kWorkerIdType] == "Work Permit" ? 400 : 320
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
       

    }
    
   
    
}
extension MoveInOutTableViewController: UITextFieldDelegate{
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
