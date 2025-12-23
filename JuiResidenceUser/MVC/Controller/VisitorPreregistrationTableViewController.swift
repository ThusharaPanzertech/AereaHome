//
//  VisitorPreregistrationTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 28/10/21.
//

import UIKit
import DropDown

let kName = "name"
let kMobile = "mobile"
let kEmail = "email"
let kId = "id"
let kContactId = "contactId"
let kVehicleNo = "vehicleNo"
var selected_Purpose = ""
var isId_Required = 0
var array_Visitors = [[String:Any?]]()
class VisitorPreregistrationTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    var indxSelected = 0
    var contact: ContactdData!
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    var array_Feedbacks = [FeedbackListModal]()
    var array_VisitorSummary = [VisitorsModal]()
    let simpleAlert: SimpleAlert = SimpleAlert.getInstance
    var isEndDate_Required = false
    @IBOutlet weak var txt_DateOfVisit: UITextField!
    @IBOutlet weak var txt_VisitingToDate: UITextField!
    @IBOutlet weak var txt_Purpose: UITextField!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background1: UIView!
    @IBOutlet weak var datePicker1:  UIDatePicker!
 //   @IBOutlet weak var view_NoRecords: UIView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var top_Space_ToDate: NSLayoutConstraint!
    @IBOutlet  var arr_views_ToDate: [UIView]!
    @IBOutlet weak var table_VisitorPreregistration: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_From: UILabel!
    @IBOutlet weak var lbl_To: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
   // @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var timePicker:  UIDatePicker!
    @IBOutlet weak var view_Validation: UIView!
    @IBOutlet weak var top_Space: NSLayoutConstraint!
    @IBOutlet weak var btn_Checkbox: UIButton!
    @IBOutlet weak var btn_Question: UIButton!
    @IBOutlet weak var txt_From: UITextField!
    @IBOutlet weak var txt_To: UITextField!
    var array_VisitingPurpose = [VisitingPurpose]()
    var dataSource = DataSource_VisitorPreregistration()
    var filePath = ""
    var visitor_limit = 0
    var isLimitSet = false
    var count_Visitors = 0
    var isToShowSucces = false
    var isValidityNeeded = false
    var start = ""
    var end = ""
    override func viewDidLoad() {
        
        super.viewDidLoad()
        for vw in arr_views_ToDate{
            vw.isHidden = true
        }
        lbl_From.text = ""
        lbl_To.text = ""
        top_Space_ToDate.constant = 20
        let ht = isEndDate_Required ? 130  : 0
        self.top_Space.constant = CGFloat(isValidityNeeded ? 150 + ht : 60  + ht)
        view_Validation.isHidden = self.isValidityNeeded == false
        self.isLimitSet = UserInfoModalBase.currentUser?.data.property.visitor_limit ?? false
        self.visitor_limit =   UserInfoModalBase.currentUser?.data.property.visitors_allowed ?? 0
       // lbl_Title.text = "Visitor\n Pre-Registration".uppercased()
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
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderWidth = 1.0
        imgView_Profile.layer.borderColor = themeColor.cgColor
        self.showDatePicker()
        array_Visitors = [[String:Any]]()
        
        table_VisitorPreregistration.dataSource = dataSource
        table_VisitorPreregistration.delegate = dataSource
        dataSource.parentVc = self
        array_Visitors = [[kName:"",kMobile:"", kEmail: "", kId: "", kVehicleNo: "", kContactId : ""]]
        
        for field in arr_TextFields{
            field.layer.cornerRadius = 21.0
               field.layer.masksToBounds = true
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
     
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        getVisitingPurpose()
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    func showDatePicker(){
      //Formate Date
       datePicker.datePickerMode = .date
       datePicker1.datePickerMode = .date
        // Get right now as it's `DateComponents`.
        let now = Calendar.current.dateComponents(in: .current, from: Date())

        // Create the start of the day in `DateComponents` by leaving off the time.
        let today = DateComponents(year: now.year, month: now.month, day: now.day)
        let dateToday = Calendar.current.date(from: today)!
        print(dateToday.timeIntervalSince1970)

        // Add 1 to the day to get tomorrow.
        // Don't worry about month and year wraps, the API handles that.
        let oneDayhead = DateComponents(year: now.year, month: now.month, day: now.day! + 0)
        let date_oneDayhead = Calendar.current.date(from: oneDayhead)!
        
        
        
        datePicker.minimumDate = date_oneDayhead
      
        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
         let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

        toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)

   // add toolbar to textField
        txt_DateOfVisit.inputAccessoryView = toolbar
    // add datepicker to textField
        txt_DateOfVisit.inputView = datePicker
        
        // add toolbar to textField
             txt_VisitingToDate.inputAccessoryView = toolbar
         // add datepicker to textField
        txt_VisitingToDate.inputView = datePicker1
       
        
        let toolbar1 = UIToolbar();
        toolbar1.sizeToFit()
        let doneButton1 = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker1));
      toolbar1.setItems([cancelButton,spaceButton,doneButton1], animated: false)
        timePicker.datePickerMode = .time
        timePicker.minuteInterval = 10
        txt_To.inputAccessoryView = toolbar1
        txt_To.inputView = timePicker
        txt_From.inputAccessoryView = toolbar1
        txt_From.inputView = timePicker

      }
    @objc func donedatePicker(){
        
        self.start = ""
        self.end = ""
        txt_From.text = ""
        txt_To.text = ""
        timePicker.minimumDate = nil
        if txt_DateOfVisit.isFirstResponder{
        count_Visitors = 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        txt_DateOfVisit.text = formatter.string(from: datePicker.date)
            lbl_From.text = "On \(formatter.string(from: datePicker.date))"
            if !isEndDate_Required{
                lbl_To.text = "On \(formatter.string(from: datePicker.date))"
            }
        self.view.endEditing(true)
        txt_VisitingToDate.text = ""
        datePicker1.minimumDate =  datePicker.date
        if txt_Purpose.text != ""{
            let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
            if option != nil{
                if option!.limit_set == 1{
                    self.validateVisitorCount(isToSubmit: false)
                }
                else{
                    //
                    self.visitor_limit =   UserInfoModalBase.currentUser?.data.property.visitors_allowed ?? 0
                    for booking in  self.array_VisitorSummary{
                        let formatter1 = DateFormatter()
                        formatter1.locale = Locale(identifier: "en_US_POSIX")
                        formatter1.dateFormat = "yyyy-MM-dd"
                        let bookeddate = formatter1.date(from: booking.visiting_date)
                        if bookeddate != nil{
                            let diff = bookeddate!.interval(ofComponent: .day, fromDate:  datePicker.date)
                            if diff == 0{
                                count_Visitors = count_Visitors + booking.visitors.count
                            }
                        }
                    }
                    if self.isLimitSet == true && count_Visitors > 0{
                        let remainingVisitors = count_Visitors > 0 ? self.visitor_limit - count_Visitors : self.visitor_limit
                        if remainingVisitors == 0{
                            let msg =  "You have reached the visitor limit for the selected date"
                            self.displayErrorAlert(alertStr: msg, title: "Max Visitor Exceeded")
                        }
                    }
                    //
                }
            }
        }
        
    }
        else{
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
            txt_VisitingToDate.text = formatter.string(from: datePicker1.date)
            lbl_To.text = "On \(txt_VisitingToDate.text!)"
            self.view.endEditing(true)
        }
        
        
        
    }
    @objc func donedatePicker1(){
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "hh:mm a"
        if txt_From.isFirstResponder{
            txt_From.text = formatter.string(from: timePicker.date)
            /*if isEndDate_Required{
                if txt_DateOfVisit.text != ""{
                    let formatter1 = DateFormatter()
                    formatter1.locale = Locale(identifier: "en_US_POSIX")
                    formatter1.dateFormat = "dd/MM/yy hh:mm a"
                    let dateStr = "\(txt_DateOfVisit.text!) \(txt_From.text!)"
                    let date = formatter1.date(from: dateStr)
                    if date != nil{
                        timePicker.minimumDate = date
                    }
                }
                else{
                    timePicker.minimumDate = timePicker.date
                }
            }
            else{
                timePicker.minimumDate = timePicker.date
            }*/
            if isEndDate_Required{
                
                if txt_DateOfVisit.text == txt_VisitingToDate.text{
                    timePicker.minimumDate = timePicker.date
                }
                
                    else{
                        timePicker.minimumDate = nil
                    }
                
            }
            else{
                timePicker.minimumDate = timePicker.date
            }
            let formatter1 = DateFormatter()
            formatter1.locale = Locale(identifier: "en_US_POSIX")
            formatter1.dateFormat = "HH:mm"
            self.start = formatter1.string(from: timePicker.date)
           
           
        }
        else{
            txt_To.text = formatter.string(from: timePicker.date)
          
            let formatter1 = DateFormatter()
            formatter1.locale = Locale(identifier: "en_US_POSIX")
            formatter1.dateFormat = "HH:mm"
            self.end = formatter1.string(from: timePicker.date)
        }
    
       
            self.view.endEditing(true)
        
    }
    @objc func cancelDatePicker(){
       self.view.endEditing(true)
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
        table_VisitorPreregistration.reloadData()
        self.tableView.reloadData()
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.visitor_management_bg ?? ""
        
        return imgdefault
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
           
            let ht = isEndDate_Required ? 130 : 0
            
            let ht_Row = isValidityNeeded ? 730  : 580
          let rowht = isId_Required == 1 ? 640 : 490
            return CGFloat(self.isToShowSucces == true ? 0 :  CGFloat(rowht * array_Visitors.count + ht_Row + ht))
        }
        else  if indexPath.row == 2{
            return self.isToShowSucces == false ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        }
     
       return super.tableView(tableView, heightForRowAt: indexPath)
        
        
       
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    @IBAction func actionAddVisitor(_ sender: UIButton){
        if self.txt_DateOfVisit.text == ""{
            self.displayErrorAlert(alertStr: "Please enter the date of visit", title: "Oops")
        }
        else  if self.txt_Purpose.text == ""{
            self.displayErrorAlert(alertStr: "Please select the purpose of visit", title: "Oops")
        }
        else{
        if self.isLimitSet == true{
            let remainingVisitors = count_Visitors > 0 ? self.visitor_limit - count_Visitors : self.visitor_limit
            if array_Visitors.count < remainingVisitors{
                let new_visitor  = [kName:"",kMobile:"", kEmail: "", kId: "", kVehicleNo: "", kContactId: ""]
                array_Visitors.append(new_visitor)
                table_VisitorPreregistration.reloadData()
                self.tableView.reloadData()
            }
            else{
                let msg = count_Visitors > 0 ? "You have reached the visitor limit for the selected date" :  "You can invite a maximum of \(self.visitor_limit) visitors per day"
                self.displayErrorAlert(alertStr: msg, title: "Max Visitor Exceeded")
            }
        }
        else{
            
            //if array_Visitors.count < remainingVisitors{
            let new_visitor  = [kName:"",kMobile:"", kEmail: "", kId: "", kVehicleNo: "", kContactId: ""]
                array_Visitors.append(new_visitor)
            table_VisitorPreregistration.reloadData()
            self.tableView.reloadData()
        //    }
        }
        }
    }
    @IBAction func actionPurpose(_ sender: UIButton){
        self.view.endEditing(true)
        let dropDown_DefectType = DropDown()
        dropDown_DefectType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_DefectType.dataSource = array_VisitingPurpose.map { $0.visiting_purpose }
        dropDown_DefectType.show()
        
        dropDown_DefectType.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            self.start = ""
            self.end = ""
            txt_From.text = ""
            txt_To.text = ""
            timePicker.minimumDate = nil
            txt_Purpose.text = item
            selected_Purpose = item
            let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == item})
            if option != nil{
                if option!.end_date_required == 1{
                    isEndDate_Required = true
                    for vw in arr_views_ToDate{
                        vw.isHidden = false
                    }
                    self.top_Space_ToDate.constant = 104
                    
                }
                else{
                    isEndDate_Required = false
                    for vw in arr_views_ToDate{
                        vw.isHidden = true
                    }
                    txt_VisitingToDate.text = ""
                    self.top_Space_ToDate.constant = 20
                }
                let ht = isEndDate_Required ? 130  : 0
                self.top_Space.constant = CGFloat(isValidityNeeded ? 150 + ht : 60 + ht)
            }
            
            self.tableView.reloadData()
            isId_Required = option!.id_required
            table_VisitorPreregistration.reloadData()
            if txt_DateOfVisit.text != ""{
                let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
                if option != nil{
                    if option!.limit_set == 1{
                        self.validateVisitorCount(isToSubmit: false)
                    }
                    else{
                        self.visitor_limit =   UserInfoModalBase.currentUser?.data.property.visitors_allowed ?? 0
                    }
                }
            }
            
            
            
        }
    }
    @IBAction func actionSummary(_ sender: UIButton){
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: VisitorsSummaryTableViewController.self) {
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
        let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\nleave this page?\nYour changes would not\nbe saved."
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Back", cancelTitle: "Yes")
        
    }
   
    @IBAction func actionSubmit(_ sender: UIButton){
       
        if txt_DateOfVisit.text == ""{
            self.displayErrorAlert(alertStr: "Please enter the date of visit", title: "")
        }
        else if txt_Purpose.text!.count == 0{
            self.displayErrorAlert(alertStr: "Please select the purpose of visit", title: "")
        }
        else if   isEndDate_Required == true && txt_VisitingToDate.text == ""{
            self.displayErrorAlert(alertStr: "Please enter the visiting to date", title: "")
        }
        else{
        var flag = false
            var message = ""
        if array_Visitors.count > 0{
            if  isId_Required == 1 {
                for obj in array_Visitors{
                    if (obj[kMobile] as! String).count > 0{
                        if  (obj[kMobile] as! String).isValidPhone() == false{
                            message = "Please enter a valid mobile number"
                            flag = true
                                break
                        }
                    }
                    if (obj[kId] as! String).count > 0{
                        let isValidID = self.validateID(string: obj[kId] as! String)
                        
                        if  isValidID.isValid == false{
                            message = isValidID.errMessage
                            flag = true
                            break
                        }
                    }
                    // let isValid1 = self.validateNRIC(string: txt_Person1.text!).isValid
                    if obj[kName] as! String == "" ||  obj[kMobile] as? String == "" ||  obj[kId] as? String == ""{
                        message = "Please fill all the required fields"
                        flag = true
                            break
                    }
                    else if (obj[kEmail] as! String).count > 0{
                        if  (obj[kEmail] as! String).isValidEmail() == false{
                            message = "Please enter a valid email"
                            flag = true
                                break
                        }
                    }
                }
            }
            else{
                for obj in array_Visitors{
                    if (obj[kMobile] as! String).count > 0{
                        if  (obj[kMobile] as! String).isValidPhone() == false{
                            message = "Please enter a valid mobile number"
                            flag = true
                                break
                        }
                    }
                    if obj[kName] as! String == "" ||  obj[kMobile] as? String == ""{
                        message = "Please fill all the required fields"
                        flag = true
                            break
                    }
                    else if (obj[kEmail] as! String).count > 0{
                        if  (obj[kEmail] as! String).isValidEmail() == false{
                            message = "Please enter a valid email"
                            flag = true
                                break
                        }
                    }
                }
            }
            if flag == true || txt_Purpose.text == "" || txt_DateOfVisit.text == "" {
            self.displayErrorAlert(alertStr: message, title: "")
        }
        else{
          /*  if self.visitor_limit <= 0{
                self.displayErrorAlert(alertStr: "Slot not available for the selected date", title: "Slot not available")
            }
            else{*/
            if self.isLimitSet == true && count_Visitors > 0{
                let remainingVisitors = count_Visitors > 0 ? self.visitor_limit - count_Visitors : self.visitor_limit
                if remainingVisitors == 0{
                    let msg =  "You have reached the visitor limit for the selected date"
                    self.displayErrorAlert(alertStr: msg, title: "Max Visitor Exceeded")
                }
                else{
                    let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
                    if option != nil{
                        if option!.limit_set == 1{
                            self.validateVisitorCount(isToSubmit: true)
                        }
                        else{
                            submitVistorInfo()
                        }
                    }
               
                }
            }
            else{
                let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
                if option != nil{
                    if option!.limit_set == 1{
                        self.validateVisitorCount(isToSubmit: true)
                    }
                    else{
                        submitVistorInfo()
                    }
                }
            
           // submitVistorInfo()
          //  }
            }
        }
        }
        else{
            self.displayErrorAlert(alertStr: "Please add alteast one visitor", title: "")
        }
        }

    }
    func validateNRIC(string: String) -> (isValid: Bool, errMessage: String){
        if string.count < 4{
            return (false,"Please enter the last 4 characters of your Id number")
        }
        else if string.count > 4{
            return (false,"Please enter only the last 4 characters of your Id number")
        }
        else
        {
            if self.validate(code: string) == true{
                return (true,"")
            }
            else{
                return (false,"The NRIC / FIN number you entered is invalid")
            }
        }
    }
    func validateID(string: String) -> (isValid: Bool, errMessage: String){
        if string.count != 4{//9
            return (false,"Please enter a valid ID")
        }
       
        else
        {
            if self.validate(code: string) == true{
                return (true,"")
            }
            else{
                return (false,"The Id you entered is invalid")
            }
        }
    }
    func validate(code : String) -> Bool {
        let regex = try! NSRegularExpression(pattern: "^[0-9]{3}[A-Za-z]")
        return regex.numberOfMatches(in: code, range: NSRange(code.startIndex..., in: code)) == 1
      }
//      let regex = try! NSRegularExpression(pattern: "^[A-Za-z]{1}[0-9]{7}[A-Za-z]{1}")
//      return regex.numberOfMatches(in: code, range: NSRange(code.startIndex..., in: code)) == 1
//    }
    func generateQRCode(from string: String) -> UIImage? {
        let data = string.data(using: String.Encoding.ascii)

        if let filter = CIFilter(name: "CIQRCodeGenerator") {
            filter.setValue(data, forKey: "inputMessage")
            let transform = CGAffineTransform(scaleX: 3, y: 3)

            if let output = filter.outputImage?.transformed(by: transform) {
                return UIImage(ciImage: output)
            }
        }

        return nil
    }
    
    @IBAction func actionHelpValidityTime(_ sender: UIButton){
        let msg =  "Setting a validity time would means the QR Code is valid only during the stipulated timing.\nIf you are unsure of the arrival time, you may choose not to set the validity time. QR code will be valid during the stipulated date instead.\n*All QR codes are subjected to the limit (no of scans) as defined in the settings page."
        self.simpleAlert.showInView( self.view_Background, title: msg, btnTitle: "")
    }
    @IBAction func actionToggleValidityTime(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
        self.isValidityNeeded = sender.isSelected == true
        let ht = isEndDate_Required ? 100  : 0
        self.top_Space.constant = CGFloat(isValidityNeeded ? 150 + ht : 60 + ht)
        view_Validation.isHidden = self.isValidityNeeded == false
        if self.isValidityNeeded == false{
            txt_To.text = ""
            txt_From.text = ""
            lbl_From.text = ""
            lbl_To.text = ""
            self.start = ""
            self.end = ""
        }
        else{
            if txt_DateOfVisit.text != ""{
                lbl_From.text = "On \(txt_DateOfVisit.text!)"
            }
            if isEndDate_Required{
                if txt_VisitingToDate.text != ""{
                    lbl_To.text = "On \(txt_VisitingToDate.text!)"
                }
            }
            else{
                lbl_To.text = "On \(txt_DateOfVisit.text!)"
            }
        }
        self.tableView.reloadData()
    }
    //MARK: ******  PARSING *********
    func validateVisitorCount(isToSubmit: Bool){
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        let date = formatter.date(from:txt_DateOfVisit.text!)
        formatter.dateFormat =  "yyyy-MM-dd"
        let dateOfVisit = formatter.string(from: date ?? Date())
        let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
        let id = option?.id ?? 0
        
        ActivityIndicatorView.show("Loading")
        
        ApiService.validate_VisitorCount(parameters:["property":propertyId,"visiting_date": dateOfVisit, "purpose": "\(id)"] , completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? VisitorCountModalBase){
                    if response.response == 1{
                        self.visitor_limit = response.slot_available
                        if response.slot_available >= 1{
                            if isToSubmit == true{
                                self.submitVistorInfo()
                            }
                        }
                        else{
                            self.displayErrorAlert(alertStr: "Slot not available for the selected date", title: "Slot not available")
                        }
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
    func submitVistorInfo(){
        if self.isLimitSet == false{
            var imageFiles = [[String:Any]]()
            ActivityIndicatorView.show("Loading")
            let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
            let params = NSMutableDictionary()
            params.setValue("\(userId)", forKey: "user_id")
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
            let date = formatter.date(from:txt_DateOfVisit.text!)
            formatter.dateFormat =  "yyyy-MM-dd"
            let dateOfVisit = formatter.string(from: date ?? Date())
            params.setValue(dateOfVisit, forKey: "visiting_date")
            
            let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
            let id = option?.id ?? 0
            params.setValue("\(id)", forKey: "visiting_purpose")
            params.setValue(isValidityNeeded ? "1" : "0", forKey: "validity_time_required")
            params.setValue("\(self.start)", forKey: "start_time")
            params.setValue("\(self.end)", forKey: "end_time")
            if isEndDate_Required
            {
                formatter.dateFormat = "dd/MM/yy"
                let date1 = formatter.date(from:txt_VisitingToDate.text!)
                formatter.dateFormat =  "yyyy-MM-dd"
                let dateOfVisit1 = formatter.string(from: date1 ?? Date())
                params.setValue("\(dateOfVisit1)", forKey: "visiting_to_date")
            }
            for (indx, obj) in array_Visitors.enumerated(){

                params.setValue(obj[kName] as! String, forKey: "name_\(indx+1)")
                params.setValue(obj[kMobile] as! String, forKey: "mobile_\(indx+1)")
                params.setValue(obj[kEmail] as! String, forKey: "email_\(indx+1)")
                params.setValue(obj[kId] as! String, forKey: "id_number_\(indx+1)")
                params.setValue(obj[kVehicleNo] as! String, forKey: "vehicle_no_\(indx+1)")
                
                let dict = obj
                var error: NSError?
         
                
               
            }
           
            ApiService.submit_VisitorsList(  parameters: params as! [String : Any]) { status, result, error in
                ActivityIndicatorView.hiding()
                
                if status  && result != nil{
                    if let response = (result as? SubmitVisitorBase){
                        if response.response ==  1{
                            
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
        else {
            if array_VisitorsEmail.count <= self.visitor_limit{
                var imageFiles = [[String:Any]]()
                ActivityIndicatorView.show("Loading")
                let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
                let params = NSMutableDictionary()
                params.setValue("\(userId)", forKey: "user_id")
                let formatter = DateFormatter()
                formatter.locale = Locale(identifier: "en_US_POSIX")
                formatter.dateFormat = "dd/MM/yy"
                let date = formatter.date(from:txt_DateOfVisit.text!)
                formatter.dateFormat =  "yyyy-MM-dd"
                let dateOfVisit = formatter.string(from: date ?? Date())
                params.setValue(dateOfVisit, forKey: "visiting_date")
                params.setValue(isValidityNeeded ? "1" : "0", forKey: "validity_time_required")
                params.setValue("\(self.start)", forKey: "start_time")
                params.setValue("\(self.end)", forKey: "end_time")
                let option = self.array_VisitingPurpose.first(where:{ $0.visiting_purpose == selected_Purpose})
                let id = option?.id ?? 0
                params.setValue("\(id)", forKey: "visiting_purpose")
                if isEndDate_Required
                {
                    formatter.dateFormat = "dd/MM/yy"
                    let date1 = formatter.date(from:txt_VisitingToDate.text!)
                    formatter.dateFormat =  "yyyy-MM-dd"
                    let dateOfVisit1 = formatter.string(from: date1 ?? Date())
                    params.setValue("\(dateOfVisit1)", forKey: "visiting_to_date")
                }
                
                for (indx, obj) in array_Visitors.enumerated(){
                    
                    params.setValue(obj[kName] as! String, forKey: "name_\(indx+1)")
                    params.setValue(obj[kMobile] as! String, forKey: "mobile_\(indx+1)")
                    params.setValue(obj[kEmail] as! String, forKey: "email_\(indx+1)")
                    params.setValue(obj[kId] as! String, forKey: "id_number_\(indx+1)")
                    params.setValue(obj[kVehicleNo] as! String, forKey: "vehicle_no_\(indx+1)")
                    
                    let dict = obj
                    var error: NSError?
                    
                    
                    
                }
                
                ApiService.submit_VisitorsList(  parameters: params as! [String : Any]) { status, result, error in
                    ActivityIndicatorView.hiding()
                    
                    if status  && result != nil{
                        if let response = (result as? SubmitVisitorBase){
                            if response.response ==  1{
                                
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
            else{
                
                self.displayErrorAlert(alertStr: "You can invite a maximum of \(self.visitor_limit) visitors per day", title: "Max Visitor Exceeded")
            }
            
        }
    }
    func getVisitingPurpose(){
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_visitingPurpose(parameters: ["property":propertyId], completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? VisitingPurposeModalBase){
                   self.array_VisitingPurpose = response.data
                    
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
  /*  func getFeedbackList(){
        self.view_tableOuter.isHidden = true
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_FeedbackList(parameters: ["user":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FeedbackListModalBase){
                    self.filePath = response.file_path +  "/"
                    self.dataSource.filePath = response.file_path +  "/"
                    self.array_Feedbacks = response.data
                    self.dataSource.array_Defects = self.array_Feedbacks
                    if self.array_Feedbacks.count == 0{
                        self.view_Background.addSubview(self.view_NoRecords)
                        let frame = CGRect(x: 20, y: 0, width: kScreenSize.width - 80, height: 60)
                        self.view_NoRecords.frame = frame
                        self.view_tableOuter.isHidden = true
                        self.view_NoRecords.center.y = self.view_tableOuter.center.y
                        self.view_Background.bringSubviewToFront(self.view_NoRecords)
                    }
                    else{
                        self.view_NoRecords.removeFromSuperview()
                        self.view_tableOuter.isHidden = false
                    }
                    self.table_FeedbacksSummary.reloadData()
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
    */
    //MARK: MENU ACTIONS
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
        let condoTVC = kStoryBoardMain.instantiateViewController(identifier: "CondoDocListTableViewController") as! CondoDocListTableViewController
        self.navigationController?.pushViewController(condoTVC, animated: true)
    }
    @IBAction func actionResidents(_ sender: UIButton){
        let condoTVC = kStoryBoardMain.instantiateViewController(identifier: "FileSummaryTableViewController") as! FileSummaryTableViewController
        self.navigationController?.pushViewController(condoTVC, animated: true)
       }
    @IBAction func actionVisitorSummary(_ sender: UIButton){
         
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: VisitorsSummaryTableViewController.self) {
                controller = cntroller
               
                break
            }
        }
        if controller != nil{
            self.navigationController!.popToViewController(controller, animated: true)
        }
        else{
       
        }
      
      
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
class DataSource_VisitorPreregistration: NSObject, UITableViewDataSource, UITableViewDelegate {

  //  var array_Visitors =  [FeedbackListModal]()
    var parentVc: UIViewController!
    var filePath = ""
    @IBAction func actionEye(_ sender: UIButton){
//        let feedback = array_Defects[sender.tag]
//        let submittedDefectsVC = self.parentVc.storyboard?.instantiateViewController(identifier: "FeedbackDetailsTableViewController") as! FeedbackDetailsTableViewController
//        submittedDefectsVC.feedback = feedback
//        submittedDefectsVC.filePath = self.filePath
//        self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
//
    }
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Visitors.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let identifier = isId_Required  == 1 ? "contractorCell" : "visitorCell"
      //  let identifier = selected_Purpose == "Contractor" ? "contractorCell" : "visitorCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as! VisitorPreregistrationTableViewCell
        let visitor = array_Visitors[indexPath.row]
        if cell.txt_Id != nil{
        cell.txt_Id.text = visitor[kId] as? String
            cell.txt_Id.addTarget(self, action: #selector(idValueChanged), for: .editingChanged)
            cell.txt_Id.delegate = self
            cell.txt_Id.tag = indexPath.row
        }
        cell.txt_Mobile.delegate = self
        cell.txt_VehicleNo.delegate = self
        cell.txt_Name.delegate = self
        cell.txt_Email.delegate = self
        cell.btn_Delete.tag = indexPath.row
        cell.btn_Delete.addTarget(self, action: #selector(self.actionDeleteRow(_:)), for: .touchUpInside)
        cell.txt_Name.addTarget(self, action: #selector(nameValueChanged), for: .editingChanged)
        cell.txt_Email.addTarget(self, action: #selector(emailValueChanged), for: .editingChanged)
        cell.txt_VehicleNo.addTarget(self, action: #selector(vehValueChanged), for: .editingChanged)
        cell.txt_Mobile.addTarget(self, action: #selector(mobileValueChanged), for: .editingChanged)
        
        cell.txt_Name.tag = indexPath.row
        cell.txt_Email.tag = indexPath.row
        cell.txt_VehicleNo.tag = indexPath.row
        cell.txt_Mobile.tag = indexPath.row
        
        
        cell.txt_Name.text = visitor[kName] as? String
        cell.txt_Email.text = visitor[kEmail] as? String
        cell.txt_VehicleNo.text = visitor[kVehicleNo] as? String
        cell.txt_Mobile.text = visitor[kMobile] as? String
        cell.lbl_Visitor.text = "Visitor \(indexPath.row + 1) Details"
        cell.view_Outer.tag = indexPath.row
        cell.selectionStyle = .none
        let toolbarDone = UIToolbar.init()
        toolbarDone.sizeToFit()
        let barBtnDone = UIBarButtonItem.init(barButtonSystemItem: UIBarButtonItem.SystemItem.done,
                                              target: self, action: #selector(doneButtonAction))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbarDone.items = [spaceButton, barBtnDone] // You can even add cancel button too
        cell.txt_Mobile.inputAccessoryView = toolbarDone
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.gray, radius: 5.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
        
        cell.btn_Contact.tag = indexPath.row
        cell.btn_Contact.addTarget(self, action: #selector(self.actionAddressBook(_:)), for: .touchUpInside)
        
            return cell
      
    }
    @IBAction func actionAddressBook(_ sender: UIButton){
        var arr_Contacts = [String]()
        var arr_Emails = [String]()
        for obj in array_Visitors{
            if obj[kContactId] as! String != ""{
                arr_Contacts.append(obj[kContactId] as! String)
                arr_Emails.append(obj[kEmail] as! String)
            }
        }
        (self.parentVc as! VisitorPreregistrationTableViewController).indxSelected = sender.tag
        let announcementTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "SelectContactViewController") as! SelectContactViewController
       // announcementTVC.isForSelection = true
        announcementTVC.delegate = self.parentVc as! VisitorPreregistrationTableViewController
        announcementTVC.array_SelectedIds = arr_Contacts
        announcementTVC.array_Emails = arr_Emails
        let nav = UINavigationController(rootViewController: announcementTVC)
        self.parentVc.navigationController?.present(nav, animated: true)
            //.navigationController?.pushViewController(announcementTVC, animated: true)
    }
    @objc func doneButtonAction(){
        self.parentVc.view.endEditing(true)
    }
    @IBAction func actionDeleteRow(_ sender: UIButton){
        self.parentVc.view.endEditing(true)
        
        array_Visitors.remove(at: sender.tag)
        (self.parentVc as! VisitorPreregistrationTableViewController).reloadData()
    
    }
    @objc func idValueChanged(_ textField: UITextField){
        var data = array_Visitors[textField.tag]
        data[kId] = textField.text
        array_Visitors[textField.tag] = data
    }
    @objc func nameValueChanged(_ textField: UITextField){
        var data = array_Visitors[textField.tag]
        data[kName] = textField.text
        array_Visitors[textField.tag] = data
    }
    @objc func emailValueChanged(_ textField: UITextField){
        var data = array_Visitors[textField.tag]
        data[kEmail] = textField.text
        array_Visitors[textField.tag] = data
    }
    @objc func vehValueChanged(_ textField: UITextField){
        var data = array_Visitors[textField.tag]
        data[kVehicleNo] = textField.text
        array_Visitors[textField.tag] = data
    }
    @objc func mobileValueChanged(_ textField: UITextField){
        var data = array_Visitors[textField.tag]
        data[kMobile] = textField.text
        array_Visitors[textField.tag] = data
    }
    
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return isId_Required == 1 ? 640 : 490
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        self.parentVc.view.endEditing(true)
    }
    
}

extension DataSource_VisitorPreregistration: UITextFieldDelegate{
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
        else {
            let maxLength = 50
            let currentString: NSString = (textField.text ?? "") as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
            return newString.length <= maxLength
            }
       // return true
    }
}
extension VisitorPreregistrationTableViewController: UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
extension VisitorPreregistrationTableViewController: PopUpMenuDelegate{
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
extension VisitorPreregistrationTableViewController: MenuViewDelegate{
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
extension VisitorPreregistrationTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
extension VisitorPreregistrationTableViewController: ContactSelectedDelegate{
    func onContactSelected(contact: ContactdData) {
        self.contact = contact
        
        var data = array_Visitors[indxSelected]
        data[kId] = contact.id_number
        data[kName] = contact.name
        data[kMobile] = contact.mobile
        data[kVehicleNo] = contact.vehicle_no
        data[kEmail] = contact.email
        data[kContactId] = "\(contact.id)"
        
        array_Visitors[indxSelected] = data
        
        self.table_VisitorPreregistration.reloadData()
    }
}
