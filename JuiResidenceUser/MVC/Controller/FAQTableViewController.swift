//
//  FAQTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 01/10/21.
//

import UIKit
import DropDown

class FAQTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var dataSource = DataSource_FAQ()
    var array_FAQ =  [[String: String]]()
    var faqData = [FAQExpandableItem]()
    var type = ""
    var tableHeight: CGFloat = 0
    var heightSet = false
    var isContactUs = false
    var isContactViewExpanded = false
    
    @IBOutlet var array_ViewsToToggle: [UIView]!
    @IBOutlet weak var txtView: UITextView!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var imgView_Arrow: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var table_FAQ: UITableView!
    @IBOutlet weak var height_MessageView: NSLayoutConstraint!
    @IBOutlet weak var height_ContactView: NSLayoutConstraint!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.isContactUs = self.type == "Contact Us"
        lbl_Title.text = "FAQ - \(self.type)".uppercased()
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
       // table_FAQ.rowHeight = UITableView.automaticDimension
      //  table_FAQ.estimatedRowHeight = 600
        if !self.isContactUs{
        table_FAQ.dataSource = dataSource
        table_FAQ.delegate = dataSource
        dataSource.parentVc = self
       // self.array_FAQ = arr_FAQ[kProfile] as! [[String : String]]
        for obj in self.array_FAQ{
            self.faqData.append(FAQExpandableItem(question: obj[kFAQ_Question]!, answer: obj[kFAQ_Answer]!))
        }
        dataSource.faqData = self.faqData
        self.table_FAQ.reloadData()
        }
        else{
            /* Add done button to keyboard */
            let toolbarDone = UIToolbar.init()
            toolbarDone.sizeToFit()
            let barBtnDone = UIBarButtonItem.init(barButtonSystemItem: UIBarButtonItem.SystemItem.done,target: self, action: #selector(self.doneButtonClicked))
            barBtnDone.tintColor = #colorLiteral(red: 0.1764705926, green: 0.4980392158, blue: 0.7568627596, alpha: 1)
            let flexSpace = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
            toolbarDone.items = [flexSpace,barBtnDone]
            
            self.txtView.inputAccessoryView      = toolbarDone
            txtView.layer.borderWidth = 1.0
            txtView.layer.borderColor = UIColor.black.cgColor
            txtView.layer.masksToBounds = true
            txtView.text = "Message"
            txtView.textColor = UIColor.lightGray
            txtView.delegate = self
            for vw in self.array_ViewsToToggle{
                vw.isHidden = true
            }
            height_ContactView.constant = 45
            height_MessageView.constant = 0
         //   bottomSpace_ContactView.constant = 10
            imgView_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
            self.tableView.reloadData()
        }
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.faq_bg ?? ""
        
        return imgdefault
    }
    @objc func doneButtonClicked(){
        self.view.endEditing(true)
    }
    func reload(indexPsth: IndexPath){
        self.table_FAQ.reloadData()
        heightSet = false
        self.tableView.reloadData()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if !self.isContactUs{
            self.tableHeight = self.table_FAQ.contentSize.height
            if self.tableHeight > 0 && heightSet == false{
            DispatchQueue.main.async {
                self.tableView.reloadData()
                self.heightSet = true
            }
            }
        }
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if !self.isContactUs{
        self.tableHeight = self.table_FAQ.contentSize.height
            if indexPath.row == 1{
                return tableHeight + 250
                //    return tableHeight > 0 ?  tableHeight + 230 > 800 ? super.tableView(tableView, heightForRowAt: indexPath) : tableHeight + 230 :  super.tableView(tableView, heightForRowAt: indexPath)
            }
            else if indexPath.row == 2{
                return 0
            }
        return super.tableView(tableView, heightForRowAt: indexPath)
        }
        else{
            if indexPath.row == 1{
               return 0
           }
            else if indexPath.row == 2{
                return isContactViewExpanded ? 582 : 285
            }
            return super.tableView(tableView, heightForRowAt: indexPath)
        }
    }
    //MARK: BUTTON ACTIONS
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
    @IBAction func actionToggleContactUs(_ sender: UIButton){
        isContactViewExpanded = !isContactViewExpanded
        if isContactViewExpanded{
            for vw in self.array_ViewsToToggle{
                vw.isHidden = false
            }
          //  bottomSpace_ContactView.constant = 68
            height_ContactView.constant = 337
            height_MessageView.constant = kScreenSize.width == 375 ? 70 : 55
            imgView_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(M_PI))
            self.tableView.reloadData()
//            UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseOut, animations: { [self] in
//                // rotation
//                imgView_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(M_PI))
//
//            }, completion: { finished in
//                self.tableView.reloadData()
//            })
            
        }
        else{
            for vw in self.array_ViewsToToggle{
                vw.isHidden = true
            }
            height_ContactView.constant = 45
            height_MessageView.constant = 0
           // bottomSpace_ContactView.constant = 10
            imgView_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
            self.tableView.reloadData()
//            UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseOut, animations: { [self] in
//                // rotation
//                imgView_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
//
//            }, completion: { finished in
//                self.tableView.reloadData()
//            })
//            bottomSpace_ContactView.constant = 15
        }
    }
    @IBAction func actionSubmit(_ sender: UIButton){
        if txtView.text.isEmpty || txtView.text == "Message" && txtView.textColor == .lightGray{
            displayErrorAlert(alertStr: "Please enter message", title: "")
        }
        else {
            let stripped = txtView.text.trimmingCharacters(in: .whitespacesAndNewlines)
            if stripped.isEmpty{
                displayErrorAlert(alertStr: "Please enter a valid message", title: "")
            }
            else{
                submitMessage()
            }
        }
    }
    func isValidMessage() -> Bool {
        let passwordRegex = ".*[^A-Za-z0-9].*"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: self)
    }
    func submitMessage(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.send_Enquiry(parameters: ["user_id": userId, "enquiry": txtView.text!]) { (status, result, error) in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let enqBase = (result as? EnquiryResponseModal){
                    if enqBase.response == 1{
                        let alert = UIAlertController(title: "Message sent succesfully", message: "", preferredStyle: UIAlertController.Style.alert)
                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                            self.navigationController?.popViewController(animated: true)
                           
                        }))
                        
                        self.present(alert, animated: true, completion: nil)
                      //  self.displayErrorAlert(alertStr: "", title: loginBase.message)
                   
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: enqBase.message)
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
        
        self.navigationController?.popViewController(animated: true)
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

class DataSource_FAQ: NSObject, UITableViewDataSource, UITableViewDelegate {

    var faqData = [FAQExpandableItem]()
    var parentVc: UIViewController!
    @IBAction func actionEye(_ sender: UIButton){
      
    }
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  faqData.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "faqCell") as! FAQTableViewCell
        let data = faqData[indexPath.row]
        cell.set(content: data)
        cell.selectionStyle = .none
        cell.btn_Details.tag = indexPath.row
        cell.btn_Details.addTarget(self, action: #selector(self.actionDetails(_:)), for: .touchUpInside)
        cell.view_Outer.layer.cornerRadius = 8.0
        cell.view_Outer.layer.masksToBounds = true
        cell.height_Question.constant  = self.heightForView(text:"\(data.question ?? "")", font:UIFont(name: "Lato-Bold", size: 13.0)!, width:kScreenSize.width - 118)
        if data.isExpanded == true{
            UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseOut, animations: { [self] in
                // rotation
                cell.img_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(M_PI))
               
            }, completion: { finished in
            
            })
        }
        else{
            UIView.animate(withDuration: 0.5, delay: 0.1, options: .curveEaseOut, animations: { [self] in
                // rotation
                cell.img_Arrow.transform =  CGAffineTransform(rotationAngle: CGFloat(0))
               
            }, completion: { finished in
            
            })
        }
        return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let data = faqData[indexPath.row]
        let ht_Question =  self.heightForView(text:"\(data.question ?? "")", font:UIFont(name: "Lato-Bold", size: 13.0)!, width:kScreenSize.width - 118)
        
        if data.isExpanded == true{
            let ht_Answer =  self.heightForView(text:"\(data.answer ?? "")", font:UIFont(name: "Lato-Regular", size: 13.0)!, width:kScreenSize.width - 80)
            return ht_Question + ht_Answer + 30
        }
        else{
            return ht_Question + 30
        }
        
    }
    
    @IBAction func actionDetails(_ sender: UIButton){
        let content = faqData[sender.tag]
        
        for obj in faqData{
            if obj.question != content.question{
            obj.isExpanded = false
            }
        }
        
        
        content.isExpanded = !content.isExpanded
        
        let indexPath = IndexPath(row: sender.tag, section: 0)
       ( self.parentVc as! FAQTableViewController).reload(indexPsth: indexPath)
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
extension FAQTableViewController: PopUpMenuDelegate{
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
extension FAQTableViewController: MenuViewDelegate{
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
class FAQExpandableItem {
    var question: String!
    var answer: String!
    var isExpanded: Bool!
    
    init(question: String, answer: String) {
        self.question = question
        self.answer = answer
        self.isExpanded = false
    }
}
extension FAQTableViewController: UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
                textView.text = nil
                textView.textColor = UIColor.black
            }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Message"
               textView.textColor = UIColor.lightGray
           }
    }
}
