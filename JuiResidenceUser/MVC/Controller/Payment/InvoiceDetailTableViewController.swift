//
//  InvoiceDetailTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/11/22.
//

import UIKit
import DropDown
class InvoiceDetailTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    
    @IBOutlet weak var imgView_Logo: UIImageView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var lbl_AmountTotal: UILabel!
    @IBOutlet weak var lbl_AmountTotalTitle: UILabel!
    @IBOutlet weak var lbl_Total: UILabel!
    @IBOutlet weak var lbl_Date: UILabel!
    @IBOutlet weak var lbl_InvoiceNo: UILabel!
    @IBOutlet weak var btn_PayNow: UIButton!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    var invoicedata : InvoiceModal!
    var invoicedetail : InvoiceDetailModal!
    var invoiceId = 0
    @IBOutlet weak var table_InvoiceDetail: UITableView!
    var dataSource = DataSource_InvoiceDetail()
    var showPayment = false
    var heightSet = false
    var tableHeight: CGFloat = 0
    var arrayInvoiceData = [InvoiceDetails]()
    override func viewDidLoad() {
        super.viewDidLoad()
        btn_PayNow.isHidden = showPayment == false
        lbl_Total.text = "Amount"
        //showPayment == false ? "Total Amount" : "Total Amount Due"
        //lbl_AmountTotal.text = "$" + invoicedata.invoice_amount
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
        if invoicedata != nil{
            self.lbl_InvoiceNo.text = invoicedata.invoice_no
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd"
            let date = formatter.date(from: invoicedata.due_date)
            formatter.dateFormat = "dd/MM/yy"
            self.lbl_Date.text = formatter.string(from: date ?? Date())
        }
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
       
       
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        
        //self.table_InvoiceDetail.rowHeight = UITableView.automaticDimension;
       // self.table_InvoiceDetail.estimatedRowHeight = 90.0;
        table_InvoiceDetail.dataSource = dataSource
        table_InvoiceDetail.delegate = dataSource
        dataSource.parentVc = self
       // self.tableView.rowHeight = UITableView.automaticDimension;
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        getInvoiceDetail()
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        self.tableHeight = self.table_InvoiceDetail.contentSize.height + 300
        // self.table_InvoiceDetail.contentSize.height == 0 ? self.table_InvoiceDetail.contentSize.height + 300 : self.table_InvoiceDetail.contentSize.height + 300
        if self.tableHeight > 0 && heightSet == false{
        DispatchQueue.main.async {
            self.tableView.reloadData()
            self.heightSet = true
        }
       }
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            
            if invoicedetail != nil{
                
                let width = kScreenSize.width - 100
                let typeWidth = width / 2 + (0.2 * (width / 2))
                let descWidth = width - typeWidth
                var ht = 0
                for det in arrayInvoiceData{
                    let   htdesc = self.heightForView(text:det.desciption, font:UIFont(name: "Helvetica", size: 16.0)!, width:descWidth) + 20
                    let   htType = self.heightForView(text:det.type, font:UIFont(name: "Helvetica-Bold", size: 14.0)!, width:descWidth)  + 20
                    var height = htdesc > htType ? htdesc : htType
                    height = height > 110 ? height : 110
                    ht = ht + Int(height)
                }
            
                return  CGFloat(ht + 320)
               
            }
            else{
                return  self.table_InvoiceDetail.contentSize.height + 320
            }
            
            
            
            
//            self.table_InvoiceDetail.layoutIfNeeded()
//            self.tableHeight = self.table_InvoiceDetail.contentSize.height + 250
//            //self.table_InvoiceDetail.contentSize.height == 0 ? self.table_InvoiceDetail.contentSize.height + 100 : self.table_InvoiceDetail.contentSize.height + 100
//            print(self.table_InvoiceDetail.contentSize)
//            return  invoicedetail == nil ? self.table_InvoiceDetail.contentSize.height + 320 : self.table_InvoiceDetail.contentSize.height + 320 - CGFloat((10 * invoicedetail.details.count))
//           // tableHeight > 0 ?  tableHeight + 20  :  super.tableView(tableView, heightForRowAt: indexPath)
        }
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
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.facilities_bg ?? ""
        
        return imgdefault
    }
   
 
    
    //MARK: ******  PARSING *********
    
    func getInvoiceDetail(){
        ActivityIndicatorView.show("Loading")
        self.heightSet = false
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let roleId =  UserInfoModalBase.currentUser?.data.role.id ?? 0
      
        
        let invoice_id = invoicedata == nil ? invoiceId : invoicedata.invoice_id == 0 ? invoicedata.id : invoicedata.invoice_id
        ApiService.get_InvoiceDetail(parameters: ["user_id":userId, "role_id":roleId ,"invoice_id":invoice_id  ], completion: { status, result, error in
            
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? InvoiceDetailModalBase){
                    self.invoicedetail = response.result
                    if self.invoicedata == nil{
                        self.lbl_InvoiceNo.text = self.invoicedetail.invoice_no
                        let formatter = DateFormatter()
                        formatter.locale = Locale(identifier: "en_US_POSIX")
                        formatter.dateFormat = "yyyy-MM-dd"
                        let date = formatter.date(from: self.invoicedetail.due_date)
                        formatter.dateFormat = "dd/MM/yy"
                        self.lbl_Date.text = formatter.string(from: date ?? Date())
                    }
                    self.dataSource.invoicedetail = response.result
                    self.dataSource.arrayData = self.invoicedetail.details.previous_lists + self.invoicedetail.details.previous_payments  + self.invoicedetail.details.current_lists + self.invoicedetail.details.current_payments
                    self.arrayInvoiceData = self.invoicedetail.details.previous_lists + self.invoicedetail.details.previous_payments  + self.invoicedetail.details.current_lists + self.invoicedetail.details.current_payments
                    self.heightSet = true
                    DispatchQueue.main.async {
                        self.lbl_Total.text = "\(self.invoicedetail.balance_lable) :"
                        self.lbl_AmountTotal.text = "$\(self.invoicedetail.balance_amount)"
                    self.table_InvoiceDetail.reloadData()
                    self.tableView.reloadData()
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
    @IBAction func actionPay(_ sender: UIButton){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let roleId =  UserInfoModalBase.currentUser?.data.role.id ?? 0
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.check_InvoiceType(parameters: ["user_id":userId, "role_id":roleId ,"property":propertyId  ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? InvoiceTypeModalBase){
                   
                    if response.qrtype == 1{
                        self.goToPayNow()
                    }
                    else{
                        let invoiceQrTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ManualInvoiceQRTableViewController") as! ManualInvoiceQRTableViewController
                        if let imgUrl = URL(string: "\(response.file_path)/\(response.settings.qrcode_file)"){
                            invoiceQrTVC.qrUrl = imgUrl
                        }
                        invoiceQrTVC.due_Invoice = self.invoicedata
                        self.navigationController?.pushViewController(invoiceQrTVC, animated: true)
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
        
        
        
        /*
        if self.invoicedata != nil{
            let username = OMISE_SECRET_KEY
            let password = ""
            let loginString = "\(username):\(password)"

            guard let loginData = loginString.data(using: String.Encoding.utf8) else {
                return
            }
            let base64LoginString = loginData.base64EncodedString()

            
            let url = URL(string: "https://api.omise.co/charges")!
            ///skey_test_5tkeke469g5tgl0yzn2
            var request = URLRequest(url: url)
            request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            request.httpMethod = "POST"
            request.setValue("Basic \(base64LoginString)", forHTTPHeaderField: "Authorization")
            let parameters: [String: Any] = [
                "amount": Int(Float(self.invoicedata.invoice_amount) ?? 0),
                "currency": "SGD",
                "source[type]": "paynow"
                
            ]
            request.httpBody = parameters.percentEncoded()

            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                guard let data = data,
                    let response = response as? HTTPURLResponse,
                    error == nil else {                                              // check for fundamental networking error
                    print("error", error ?? "Unknown error")
                    return
                }

                

                let responseString = String(data: data, encoding: .utf8)
                let jsonDict = self.convertStringToDictionary(text: responseString!)
                if jsonDict != nil{
                 print(jsonDict)
                    
                    if jsonDict != nil{
                     print(jsonDict)
                        if let source = jsonDict!["source"] as? [String: Any]{
                            if let scannable_code = source["scannable_code"] as? [String: Any]{
                                if let image = scannable_code["image"] as? [String: Any]{
                                    let imgUrlStr = image["download_uri"] as! String
                                    if let imgUrl = URL(string: imgUrlStr) {
                                        DispatchQueue.main.async {
                                           
                                        let invoiceQrTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceQRTableViewController") as! InvoiceQRTableViewController
                                        invoiceQrTVC.qrUrl = imgUrl
                                        self.navigationController?.pushViewController(invoiceQrTVC, animated: true)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    
                }
              
                print("responseString = \(responseString)")
            }

            task.resume()
        }
         */
    }
    func goToPayNow(){
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let userEmail =  UserInfoModalBase.currentUser?.data.user.email ?? ""
        if self.invoicedata != nil{
            let username = OMISE_SECRET_KEY
            let password = ""
            let loginString = "\(username):\(password)"

            guard let loginData = loginString.data(using: String.Encoding.utf8) else {
                return
            }
            let base64LoginString = loginData.base64EncodedString()

            
            let url = URL(string: "https://api.omise.co/charges")!
            ///skey_test_5tkeke469g5tgl0yzn2
            var request = URLRequest(url: url)
            request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            request.httpMethod = "POST"
            request.setValue("Basic \(base64LoginString)", forHTTPHeaderField: "Authorization")
            let parameters: [String: Any] = [
                "amount": Int(Float(self.invoicedata.invoice_amount) ?? 0),
                "currency": "SGD",
                "source[type]": "paynow",
                "metadata[invoice_id]": self.invoicedata.id,
                "metadata[purchaser_id]": userId,
                "metadata[purchaser_email]": userEmail,
                
            ]
            request.httpBody = parameters.percentEncoded()

            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                guard let data = data,
                    let response = response as? HTTPURLResponse,
                    error == nil else {                                              // check for fundamental networking error
                    print("error", error ?? "Unknown error")
                    return
                }

                

                let responseString = String(data: data, encoding: .utf8)
                let jsonDict = self.convertStringToDictionary(text: responseString!)
                if jsonDict != nil{
                 print(jsonDict)
                    
                    if jsonDict != nil{
                     print(jsonDict)
                        if let source = jsonDict!["source"] as? [String: Any]{
                            if let scannable_code = source["scannable_code"] as? [String: Any]{
                                if let image = scannable_code["image"] as? [String: Any]{
                                    let imgUrlStr = image["download_uri"] as! String
                                    if let imgUrl = URL(string: imgUrlStr) {
                                        DispatchQueue.main.async {
                                        let invoiceQrTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceQRTableViewController") as! InvoiceQRTableViewController
                                        invoiceQrTVC.qrUrl = imgUrl
                                        self.navigationController?.pushViewController(invoiceQrTVC, animated: true)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                print("responseString = \(responseString)")
            }

            task.resume()
        }
    }
    func convertStringToDictionary(text: String) -> [String:Any]? {
                      if let data = text.data(using: .utf8) {
                          do {
                              let json = try JSONSerialization.jsonObject(with: data, options: .allowFragments) as? [String:Any]
                              return json
                          } catch {
                              print("Something went wrong")
                          }
                      }
                      return nil
                }
    //MARK: - Add image to Library
    @objc func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
           if let error = error {
               // we got back an error!
               let ac = UIAlertController(title: "Save error", message: error.localizedDescription, preferredStyle: .alert)
               ac.addAction(UIAlertAction(title: "OK", style: .default))
               present(ac, animated: true)
           } else {
               let ac = UIAlertController(title: "Saved!", message: "Your qr code image has been saved to your photos", preferredStyle: .alert)
               ac.addAction(UIAlertAction(title: "OK", style: .default))
               present(ac, animated: true)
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
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: InvoiceSummaryTableViewController.self) {
                controller = cntroller
                break
            }
        }
        if controller != nil{
            self.navigationController!.popToViewController(controller, animated: true)
        }
        else{
            let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceSummaryTableViewController") as! InvoiceSummaryTableViewController
            self.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
        }
      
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
      //      UserDefaults.standard.removeObject(forKey: "AccessToken")
//UserDefaults.standard.set(nil, forKey: kUserDetails)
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
class DataSource_InvoiceDetail: NSObject, UITableViewDataSource, UITableViewDelegate {
    var invoicedetail : InvoiceDetailModal!
    var parentVc: UIViewController!
    var arrayData = [InvoiceDetails]()
    
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return invoicedetail != nil ? arrayData.count : 0
         //(invoicedetail.details.previous_lists.count + invoicedetail.details.previous_payments.count + invoicedetail.details.current_lists.count + invoicedetail.details.current_payments.count) : 0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "detailCell") as! InvoiceDetailTableViewCell
        //var invoice : InvoiceDetails!
       
        let invoice = arrayData[indexPath.row]
        
      
        cell.selectionStyle = .none
        cell.lbl_Type.text = invoice.type
        cell.lbl_Desc.text = invoice.desciption
        if invoice.desciption.contains("payment"){
            cell.lbl_Amount.text = "$" + "\(invoice.paid)"
        }
        else{
            cell.lbl_Amount.text = "$" + "\(invoice.total_amount)"
        }// "$" + invoice.total_amount
      //  cell.lbl_BalAmount.text = "$" + invoice.balance
       // cell.lbl_PaidAmount.text = "$" + "\(invoice.paid)"
        
       
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let width = kScreenSize.width - 100
        let typeWidth = width / 2 + (0.2 * (width / 2))
        let descWidth = width - typeWidth
        let det = arrayData[indexPath.row]
     
            let   htdesc = self.heightForView(text:det.desciption, font:UIFont(name: "Helvetica", size: 16.0)!, width:descWidth) + 20
            let   htType = self.heightForView(text:det.type, font:UIFont(name: "Helvetica-Bold", size: 14.0)!, width:descWidth)  + 20
            let height = htdesc > htType ? htdesc : htType
        return height > 110 ? height : 110
        
        //return UITableView.automaticDimension
        //return 140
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
    
    
       
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
       
    }
    
}
extension InvoiceDetailTableViewController: PopUpMenuDelegate{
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
extension InvoiceDetailTableViewController: MenuViewDelegate{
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
