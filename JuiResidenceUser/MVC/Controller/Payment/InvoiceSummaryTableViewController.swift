//
//  InvoiceSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 08/11/22.
//

import UIKit
import DropDown
class InvoiceSummaryTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var array_Invoices = [InvoiceModal]()
    var array_PaymentHistory = [InvoiceModal]()
    var due_Invoice :InvoiceModal!
    var recent_Invoice :InvoiceModal!
    var documentInteractionController = UIDocumentInteractionController()
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_InvoiceSummary: UITableView!
    @IBOutlet weak var table_PaymentHistory: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    
    
//    @IBOutlet weak var lblRecent_InvoiceDate: UILabel!
//    @IBOutlet weak var lblRecent_InvoiceNo: UILabel!
//    @IBOutlet weak var lblRecent_AmountPaid: UILabel!
//    @IBOutlet weak var lblRecent_PaymentDate: UILabel!
//    @IBOutlet weak var btn_pdf: UIButton!
    
    @IBOutlet weak var lblDue_InvoiceDate: UILabel!
    @IBOutlet weak var lblDue_DueDate: UILabel!
    @IBOutlet weak var lblDue_InvoiceNo: UILabel!
    @IBOutlet weak var lblDue_AmountDue: UILabel!
    @IBOutlet weak var lblDue_Status: UILabel!
    @IBOutlet weak var btnDue_pdf: UIButton!
    
    @IBOutlet  var arr_viewOuter: [UIView]!
    @IBOutlet  var view_due: [UIView]!
//    @IBOutlet weak var view_Recent: UIView!
    @IBOutlet weak var lblDue_NoRecords: UILabel!
    @IBOutlet weak var lblRecent_NoRecords: UILabel!
   // @IBOutlet weak var space_Due: NSLayoutConstraint!
  //  @IBOutlet weak var space_Recent: NSLayoutConstraint!
    @IBOutlet weak var ht_table: NSLayoutConstraint!
    @IBOutlet weak var ht_Paymenttable: NSLayoutConstraint!
    
    @IBOutlet weak var txt_Month: UITextField!
    var selectedMonth = ""
    var dataSource = DataSource_InvoiceSummary()
    var dataSource_Payment = DataSource_PaymentHistory()
    var filePath = ""
    override func viewDidLoad() {
        super.viewDidLoad()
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
       
        table_InvoiceSummary.dataSource = dataSource
        table_InvoiceSummary.delegate = dataSource
        dataSource.parentVc = self
       
        
        table_PaymentHistory.dataSource = dataSource_Payment
        table_PaymentHistory.delegate = dataSource_Payment
        dataSource_Payment.parentVc = self
        
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        for vw in arr_viewOuter{
            vw.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 5.0, opacity: 0.35)
            vw.layer.cornerRadius = 10
        }
        let expiryDatePicker = MonthYearPickerView()

        let currentyear = Calendar(identifier: .gregorian).component(.year, from: Date())
        expiryDatePicker.selectRow(currentyear, inComponent: 1, animated: false)
        
        
        expiryDatePicker.onDateSelected = { (month: Int, year: Int) in
            let string = String(format: "%02d/%d", month, year)
            NSLog(string) // should show something like 05/2015
            self.txt_Month.text = string
            
            self.selectedMonth = String(format: "%02d/%d", month, year%100)
            
           
        }
        txt_Month.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        txt_Month.attributedPlaceholder = NSAttributedString(string: txt_Month.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
      
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
          let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

         toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)
    // add toolbar to textField
        txt_Month.inputAccessoryView = toolbar
     // add datepicker to textField
        txt_Month.inputView = expiryDatePicker
    }
    @objc func cancelDatePicker(){
        self.selectedMonth = ""
        self.txt_Month.text = ""
        self.getInvoiceList()
    }
    @objc func donedatePicker(){
        view.endEditing(true)
        
        
        let string = String(format: "%02d/%d", ( (txt_Month.inputView) as! MonthYearPickerView).month,  ( (txt_Month.inputView) as! MonthYearPickerView).year)
        NSLog(string) // should show something like 05/2015
        self.txt_Month.text = string
  
        self.selectedMonth = String(format: "%02d/%d",   ((txt_Month.inputView) as! MonthYearPickerView).month, ((txt_Month.inputView) as! MonthYearPickerView).year%100)
        
        
        if self.selectedMonth != ""{
            self.filterInvoices()
        }
        
        
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_NoRecords.isHidden = true
        lbl_SwitchProperty.text = kCurrentUnitName
        for vw in view_due{
            vw.isHidden = true
        }
     //   space_Due.constant = 200
     //   view_Recent.isHidden = true
     //   space_Recent.constant = 300
        self.lblDue_NoRecords.isHidden = true
        self.lblRecent_NoRecords.isHidden = true
        self.getInvoiceList()
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        ht_table.constant = CGFloat(215 * array_Invoices.count)
        ht_Paymenttable.constant = array_PaymentHistory.count > 0 ? CGFloat(140 * array_PaymentHistory.count) : 70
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
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            return CGFloat((215 * array_Invoices.count) + 800 + (140 * array_PaymentHistory.count))
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
   
    //MARK: ******  PARSING *********
    
    func filterInvoices(){
       ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let roleId =  UserInfoModalBase.currentUser?.data.role.id ?? 0
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.filter_Invoices(parameters: ["user_id":userId, "role_id":roleId ,"property":propertyId , "month":self.selectedMonth ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? InvoiceSearchModalBase){
                    self.array_Invoices.removeAll()
                    self.array_Invoices = response.records
                   
                    self.dataSource.array_Invoices = self.array_Invoices
                    
                    if self.array_Invoices.count == 0{
                        self.lbl_NoRecords.isHidden = false
                    }
                    else{
                        self.lbl_NoRecords.isHidden = true
                        
                        
                        
                    //    self.view_tableOuter.isHidden = false
                    }
                    
                   
                  
                   // self.table_PaymentHistory.reloadData()
                    
                    self.table_InvoiceSummary.reloadData()
                    self.tableView.reloadData()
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
   
        func getInvoiceList(){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let roleId =  UserInfoModalBase.currentUser?.data.role.id ?? 0
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_InvoiceList(parameters: ["user_id":userId, "role_id":roleId ,"property":propertyId  ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? InvoiceListModalBase){
                    self.array_Invoices.removeAll()
                    self.array_Invoices = response.invoice_history
                   
                    self.dataSource.array_Invoices = self.array_Invoices
                    
                    
                    self.array_PaymentHistory.removeAll()
                    self.array_PaymentHistory = response.payment_history
                   
                    self.dataSource_Payment.array_Invoices = self.array_PaymentHistory
                    
                    
                    
                    if self.array_Invoices.count == 0{
                        self.lbl_NoRecords.isHidden = false
                    }
                    else{
                        self.lbl_NoRecords.isHidden = true
                        
                        
                        
                    //    self.view_tableOuter.isHidden = false
                    }
                    if response.due.count == 0{
                        for vw in self.view_due{
                            vw.isHidden = true
                        }
                        self.lblDue_NoRecords.isHidden = false
                        //self.view_Recent.isHidden = true
                   //     self.space_Due.constant = 200
                        
                    }
                    else{
                        self.due_Invoice = response.due[0]
                        for vw in self.view_due{
                            vw.isHidden = false
                        }
                        
                        
                        self.lblDue_Status.text = response.due[0].status
                        self.lblDue_InvoiceNo.text = response.due[0].invoice_no
                        self.lblDue_AmountDue.text = "$" + "\(response.due[0].balance_amount)"
                        
                        let formatter = DateFormatter()
                        formatter.locale = Locale(identifier: "en_US_POSIX")
                        formatter.dateFormat = "yyyy-MM-dd"
                        let date = formatter.date(from: response.due[0].due_date)
                        formatter.dateFormat = "dd/MM/yy"
                        self.lblDue_DueDate.text = formatter.string(from: date ?? Date())
                        
                        formatter.dateFormat = "yyyy-MM-dd"
                        let date1 = formatter.date(from: response.due[0].invoice_date)
                        formatter.dateFormat = "dd/MM/yy"
                        self.lblDue_InvoiceDate.text = formatter.string(from: date1 ?? Date())
                        
                        self.lblDue_NoRecords.isHidden = true
                      //  self.view_Recent.isHidden = false
                     //   self.space_Due.constant = 358
                    }
                    if response.payment_history.count == 0{
                        
                        
                        self.lblRecent_NoRecords.isHidden = false
//                        self.view_Recent.isHidden = true
                        self.ht_Paymenttable.constant = 70
                        //self.table_PaymentHistory.isHidden = true
                    }
                    else{
                        self.ht_Paymenttable.constant = CGFloat(140 * self.array_PaymentHistory.count)
//                        self.recent_Invoice = response.payment_history.last
//                        for vw in self.view_due{
//                            vw.isHidden = false
//                        }
//                        self.lblRecent_AmountPaid.text = "$" + "\(response.payment_history.last!.received_amount)"
//                        self.lblRecent_InvoiceNo.text = response.payment_history.last!.invoice_no
//                       
//                        
//                        let formatter = DateFormatter()
//                        formatter.locale = Locale(identifier: "en_US_POSIX")
//                        formatter.dateFormat = "yyyy-MM-dd"
//                        let date = formatter.date(from: response.payment_history.last!.invoice_date)
//                        formatter.dateFormat = "dd/MM/yy"
//                        self.lblRecent_InvoiceDate.text = formatter.string(from: date ?? Date())
//                        
//                        formatter.dateFormat = "yyyy-MM-dd"
//                        let date1 = formatter.date(from: response.payment_history.last!.payment_received_date)
//                        formatter.dateFormat = "dd/MM/yy"
//                        self.lblRecent_PaymentDate.text = formatter.string(from: date1 ?? Date())
//                        
//                        self.lblRecent_NoRecords.isHidden = true
                    //    self.table_PaymentHistory.isHidden = false
                      //  self.space_Recent.constant = 552
                    }
                    
                    self.table_PaymentHistory.reloadData()
                    self.table_InvoiceSummary.reloadData()
                    self.tableView.reloadData()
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
            dropDown_Unit.dataSource = kArrayUnits.map { "\($0.property),\($0.building),#\($0.unit)" }// Array(unitsData.)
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
    @IBAction func actionDueInvoiceDetail(_ sender: UIButton){
    let detailTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceDetailTableViewController") as! InvoiceDetailTableViewController
    detailTVC.showPayment = true
        detailTVC.invoicedata = due_Invoice
    self.navigationController?.pushViewController(detailTVC, animated: true)
    }
    @IBAction func actionRecentInvoiceDetail(_ sender: UIButton){
    let detailTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceDetailTableViewController") as! InvoiceDetailTableViewController
    detailTVC.showPayment = false
        detailTVC.invoicedata = recent_Invoice
    self.navigationController?.pushViewController(detailTVC, animated: true)
    }
    
    
    @IBAction func actionDownloadPdf(_ sender: UIButton){
        let info = sender.tag == 1 ? due_Invoice : recent_Invoice
        let urlString =  sender.tag == 1 ? due_Invoice.pdf_file : recent_Invoice.pdf_file
        
       
        let urlRequest = URLRequest(url: URL(string: urlString)!)
        // Create web view controller.
         
        let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
        webVC.urlString = urlString
        self.navigationController?.pushViewController(webVC, animated: true)
        
        
        
        
       /* guard let url = URL(string: urlString) else { return }
        ActivityIndicatorView.show("Loading")
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("invoice-\(info!.invoice_no).pdf")
            //(response?.suggestedFilename ?? "fileName.csv")
            do {
                try data.write(to: tmpURL)
                DispatchQueue.main.async {
                    self.share(url: tmpURL)
                }
            } catch {
                ActivityIndicatorView.hiding()
                print(error)
            }

        }.resume()*/
    }
    func share(url: URL) {
     ActivityIndicatorView.hiding()
        documentInteractionController.url = url
        documentInteractionController.uti = url.typeIdentifier ?? "public.data, public.content"
        documentInteractionController.name = url.localizedName ?? url.lastPathComponent
         documentInteractionController.delegate = self
        documentInteractionController.presentOptionsMenu(from: view.frame, in: view, animated: true)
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
                        invoiceQrTVC.due_Invoice = self.due_Invoice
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
        
        
        
        
        
        
        
        
        
       
    }
    
    func goToPayNow(){
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let userEmail =  UserInfoModalBase.currentUser?.data.user.email ?? ""
        if self.due_Invoice != nil{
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
                "amount": Int(Float(self.due_Invoice.invoice_amount) ?? 0),
                "currency": "SGD",
                "source[type]": "paynow",
                "metadata[invoice_id]": self.due_Invoice.id,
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
    @objc
    private func dismissController(sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
}
class DataSource_InvoiceSummary: NSObject, UITableViewDataSource, UITableViewDelegate {
    var array_Invoices =  [InvoiceModal]()
    var parentVc: UIViewController!
    var filePath = ""
    @IBAction func actionEye(_ sender: UIButton){

    }
    
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Invoices.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "invoiceSummaryCell") as! InvoiceSummaryTableViewCell
        let invoice = array_Invoices[indexPath.row]
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 5.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
      
        cell.selectionStyle = .none
        cell.lbl_InvoiceAmount.text = invoice.invoice_amount
        cell.lbl_InvoiceNo.text = invoice.invoice_no
        cell.lbl_AmountPaid.text = "$" + invoice.received_amount
       
        let arr = invoice.status.components(separatedBy: "/")
        if arr.count > 1{
            let obj = arr.last
            cell.lbl_Reference.text = obj?.replacingOccurrences(of: "ref.", with: "")
            cell.lbl_Status.text = arr.first
        }
        else{
            cell.lbl_Reference.text = "-"
            cell.lbl_Status.text = invoice.status
        }
        
        
        
        cell.btn_pdf.addTarget(self, action: #selector(self.actionDownloadPdf(_:)), for: .touchUpInside)
        cell.btn_pdf.tag = indexPath.row
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let date = formatter.date(from: invoice.due_date)
        formatter.dateFormat = "dd/MM/yy"
        cell.lbl_DueDate.text = formatter.string(from: date ?? Date())
       
        formatter.dateFormat = "yyyy-MM-dd"
        let date1 = formatter.date(from: invoice.invoice_date)
        formatter.dateFormat = "dd/MM/yy"
        cell.lbl_InvoiceDate.text = formatter.string(from: date1 ?? Date())
       
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 215
    }
    @IBAction func actionDownloadPdf(_ sender:UIButton){
        //"https://www.tutorialspoint.com/swift/swift_tutorial.pdf"//
        let info = array_Invoices[sender.tag]
        
         let urlString =   info.pdf_file
        let urlRequest = URLRequest(url: URL(string: urlString)!)
        // Create web view controller.
         
        let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
        webVC.urlString = urlString
        self.parentVc.navigationController?.pushViewController(webVC, animated: true)
        
        
       }
        
      /*  let info = array_Invoices[sender.tag]
      
       let urlString =   info.pdf_file
        let pdfVC = kStoryBoardSubMenu.instantiateViewController(identifier: "PDFViewController") as! PDFViewController
        pdfVC.pdfLink = urlString
        self.parentVc.navigationController?.pushViewController(pdfVC, animated: true)*/
      /*  guard let url = URL(string: urlString) else { return }
        ActivityIndicatorView.show("Loading")
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("invoice-\(info.invoice_no).pdf")
            //(response?.suggestedFilename ?? "fileName.csv")
            do {
                try data.write(to: tmpURL)
                DispatchQueue.main.async {
                    (self.parentVc as! InvoiceSummaryTableViewController).share(url: tmpURL)
                }
            } catch {
                ActivityIndicatorView.hiding()
                print(error)
            }

        }.resume()
        
    }*/
   
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        let detailTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceDetailTableViewController") as! InvoiceDetailTableViewController
        let invoice = array_Invoices[(sender! as UITapGestureRecognizer).view!.tag]
        detailTVC.invoicedata = invoice
        detailTVC.showPayment = false
        self.parentVc.navigationController?.pushViewController(detailTVC, animated: true)
    }
    
}


class DataSource_PaymentHistory: NSObject, UITableViewDataSource, UITableViewDelegate {
    var array_Invoices =  [InvoiceModal]()
    var parentVc: UIViewController!
    var filePath = ""
    
    
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {

        return 1;
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Invoices.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "paymentCell") as! PaymentHistoryTableViewCell
        let invoice = array_Invoices[indexPath.row]
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 5.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
      
        cell.selectionStyle = .none
        
        cell.lbl_InvoiceNo.text = invoice.invoice_no
        cell.lbl_AmountPaid.text = "$" + invoice.received_amount
        
        
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        let date = formatter.date(from: invoice.invoice_date)
        formatter.dateFormat = "dd/MM/yy"
        cell.lbl_InvoiceDate.text = formatter.string(from: date ?? Date())
        
        formatter.dateFormat = "yyyy-MM-dd"
        let date1 = formatter.date(from: invoice.payment_received_date)
        formatter.dateFormat = "dd/MM/yy"
        cell.lbl_PaymentDate.text = formatter.string(from: date1 ?? Date())
       
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 140
    }
    
        

    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        let detailTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceDetailTableViewController") as! InvoiceDetailTableViewController
        let invoice = array_Invoices[(sender! as UITapGestureRecognizer).view!.tag]
        detailTVC.invoicedata = invoice
        detailTVC.showPayment = false
        self.parentVc.navigationController?.pushViewController(detailTVC, animated: true)
        
    
    }
    
}

extension InvoiceSummaryTableViewController: PopUpMenuDelegate{
    
    func onCloseClicked(_ sender: UIButton) {
        self.popUpMenu.closeAlert()
    }
    
    func onPopUpMenuClicked(_ sender: UIButton) {
        switch sender.tag{
        case 5:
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
            break
        case 17:
             
            self.getThinmooDevices()
            break
        case 18:
            self.actionInvoiceSummary(sender)
            
            break
        case 20:
            self.goToSettings()
            break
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
       
            break
        default:
            break
        }
    }
    
    
}

extension InvoiceSummaryTableViewController: MenuViewDelegate{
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
extension Date {
    func get(_ components: Calendar.Component..., calendar: Calendar = Calendar.current) -> DateComponents {
        return calendar.dateComponents(Set(components), from: self)
    }

    func get(_ component: Calendar.Component, calendar: Calendar = Calendar.current) -> Int {
        return calendar.component(component, from: self)
    }
}
extension InvoiceSummaryTableViewController: UIDocumentInteractionControllerDelegate{
    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController
    {
        UINavigationBar.appearance().tintColor = UIColor.white
        return self
    }
   
   
    func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
          //  documentInteractionController = nil
       }
}
