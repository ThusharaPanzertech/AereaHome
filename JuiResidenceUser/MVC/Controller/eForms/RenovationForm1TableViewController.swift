//
//  RenovationForm1TableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 21/01/22.
//

import UIKit

var arr_RenovationDesc = [""]
let kResidentName = "ResidentName"
let kUnitNo = "UnitNo"
let kContactNo = "ContactNo"
let kEmailAddress = "Email"
let kCompanyName = "Companyame"
let kPersonName = "PersonName"
let kCompanyAddress = "CompanyAddress"
let kCompanyContact = "CompanyContact"
let kStartDate = "StartDate"
let kEndDate = "EndDate"
let kRenovationStartDate = "RenovationStartDate"
let kRenovationEndDate = "RenovationEndDate"
let kRenovationDescription = "RenovationDescription"


class RenovationForm1TableViewController: UITableViewController {
    @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var txt_Resident: UITextField!
    @IBOutlet weak var txt_Unit: UITextField!
    @IBOutlet weak var txt_Contact: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var txt_Company: UITextField!
    @IBOutlet weak var txt_Person: UITextField!
    @IBOutlet weak var txt_PersonContact: UITextField!
    @IBOutlet weak var txt_PersonAddress: UITextField!
    @IBOutlet weak var txt_StartDate: UITextField!
    @IBOutlet weak var txt_EndDate: UITextField!
    @IBOutlet weak var txt_RenovationStartDate: UITextField!
    @IBOutlet weak var txt_RenovationEndDate: UITextField!
    @IBOutlet weak var lbl_NoHackingInfo: UILabel!
    var parentController: UIViewController!
    @IBOutlet weak var table_Ht: NSLayoutConstraint!
    @IBOutlet weak var table_Workers: UITableView!
    var dataSource = DataSource_RenovationForm1()
    @IBOutlet weak var lbl_HackingInfo: UILabel!
    var eFormDetail: eFormDetailModalBase!
    override func viewDidLoad() {
        super.viewDidLoad()
       
      
        configureDatePicker()
        table_Workers.dataSource = dataSource
        table_Workers.delegate = dataSource
        dataSource.parentVc = self
        table_Workers.reloadData()
        self.table_Workers.reloadData()
        self.tableView.reloadData()
        let role =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
        self.txt_Unit.text = role != "" ? "#" + role : ""
        self.txt_Unit.isUserInteractionEnabled = false
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
       
        txt_Resident.text = "\(fname) \(lname)"
        txt_Contact.text = UserInfoModalBase.currentUser?.data.moreInfo.phone
        txt_Email.text = UserInfoModalBase.currentUser?.data.user.email
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
            field.delegate = self
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
            field.backgroundColor = field.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
            
        }
    }
    @objc func keyboardWillShow(notification: NSNotification) {
    }
    @objc func keyboardWillHide(notification: NSNotification) {
        let indexPath = NSIndexPath(row: 0, section: 0)
    self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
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
     let days = (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_permitted_days
      //  txt_StartDate.text = (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_start_time
     //   txt_EndDate.text = (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_end_time
        
        let start = (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_start_time
        let end = (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_end_time
        lbl_HackingInfo.text =
        "We acknowledge the permitted demolition works, hot works, hacking works or any other works that cause disturbances to other residents are restricted to between \(start) and \(end) and to a maximum of \(days) days commencing from"
        
        var notAllowedOn = ""
        if (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_not_permitted_saturday == 1 {
            notAllowedOn = "Saturday, "
        }
        if (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_not_permitted_sunday == 1 {
            notAllowedOn = notAllowedOn + "Sunday and "
        }
        if (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_not_permitted_holiday == 1 {
            notAllowedOn = notAllowedOn + "Public Holidays"
        }
        notAllowedOn = notAllowedOn.trimmingTrailingSpaces
        if notAllowedOn != ""{
            if notAllowedOn.last == ","{
                notAllowedOn = notAllowedOn.replacingOccurrences(of: ",", with: "")
            }
            else if notAllowedOn.last == "d"{
                notAllowedOn = notAllowedOn.replacingOccurrences(of: "and", with: "")
            }
            lbl_NoHackingInfo.text = "Permitted demolition works, hot works, hacking works or any other works that cause disturbances to other residents are not allow on \(notAllowedOn)."
        }
        else{
            lbl_NoHackingInfo.text = "Permitted demolition works, hot works, hacking works or any other works that cause disturbances to other residents are allow on Saturday, Sunday and Public Holidays."
        }
        txt_StartDate.inputAccessoryView = toolbar
        txt_StartDate.inputView = datePicker

        txt_EndDate.inputAccessoryView = toolbar
        txt_EndDate.inputView = datePicker
        
        txt_RenovationStartDate.inputAccessoryView = toolbar
        txt_RenovationStartDate.inputView = datePicker

             txt_RenovationEndDate.inputAccessoryView = toolbar
        txt_RenovationEndDate.inputView = datePicker
        
        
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
    override func viewWillAppear(_ animated: Bool) {
       // super.viewWillAppear(animated)
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
        if form1Data[kResidentName] as! String != ""{
            txt_Resident.text = form1Data[kResidentName] as? String
        }
        if form1Data[kUnitNo] as! String != ""{
            txt_Unit.text = form1Data[kUnitNo] as? String
        }
        if form1Data[kContactNo] as! String != ""{
            txt_Contact.text = form1Data[kContactNo] as? String
        }
        if form1Data[kEmailAddress] as! String != ""{
            txt_Email.text = form1Data[kEmailAddress] as? String
        }
        if form1Data[kCompanyName] as! String != ""{
            txt_Company.text = form1Data[kCompanyName] as? String
        }
        if form1Data[kPersonName] as! String != ""{
            txt_Person.text = form1Data[kPersonName] as? String
        }
        if form1Data[kCompanyAddress] as! String != ""{
            txt_PersonAddress.text = form1Data[kCompanyAddress] as? String
        }
        if form1Data[kCompanyContact] as! String != ""{
            txt_PersonContact.text = form1Data[kCompanyContact] as? String
        }
        if form1Data[kStartDate] as! String != ""{
            txt_StartDate.text = form1Data[kStartDate] as? String
        }
        if form1Data[kEndDate] as! String != ""{
            txt_EndDate.text = form1Data[kEndDate] as? String
        }
        if form1Data[kRenovationStartDate] as! String != ""{
            txt_RenovationStartDate.text = form1Data[kRenovationStartDate] as? String
        }
        if form1Data[kRenovationEndDate] as! String != ""{
            txt_RenovationEndDate.text = form1Data[kRenovationEndDate] as? String
        }
       
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        form1Data = [kResidentName: txt_Resident.text!,
                     kUnitNo: txt_Unit.text!,
                     kContactNo: txt_Contact.text!,
                     kEmailAddress: txt_Email.text!,
                     kCompanyName: txt_Company.text!,
                     kPersonName: txt_Person.text!,
                     kCompanyAddress: txt_PersonAddress.text!,
                     kCompanyContact: txt_PersonContact.text!,
                     kStartDate: txt_StartDate.text!,
                     kEndDate: txt_EndDate.text!,
                     kRenovationStartDate: txt_RenovationStartDate.text!,
                     kRenovationEndDate: txt_RenovationEndDate.text!]
       
        //kRenovationDescription
        var arr_decs = [String]()
        for obj in arr_RenovationDesc{
            arr_decs.append(obj)
        }
        form1Data[kRenovationDescription] = arr_decs
        
        NotificationCenter.default.removeObserver(self)
    }
    @objc func donedatePicker(){
        
            let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
        if txt_StartDate.isFirstResponder{
                    txt_StartDate.text = formatter.string(from: datePicker.date)
                    
           
                }
        else if txt_EndDate.isFirstResponder{
            txt_EndDate.text = formatter.string(from: datePicker.date)
            
        }
        else if txt_RenovationStartDate.isFirstResponder{
            txt_RenovationStartDate.text = formatter.string(from: datePicker.date)
            formatter.dateFormat = "yyyy-MM-dd"
            let start = formatter.string(from: datePicker.date)
            self.get_RenovationHackingEndDate(startDate: start)
            
//            let days = (self.parentController as! RenovationTableViewController).eFormDetail.data.hacking_work_permitted_days - 1
//            let modifiedDate = Calendar.current.date(byAdding: .day, value: days, to: datePicker.date)!
//            print(modifiedDate)
//            txt_RenovationEndDate.text = formatter.string(from: modifiedDate)
        }
        else{
            txt_RenovationEndDate.text = formatter.string(from: datePicker.date)
        }
        self.view.endEditing(true)
    }

    @objc func cancelDatePicker(){
       self.view.endEditing(true)
     }
    func get_RenovationHackingEndDate(startDate: String){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_RenovationHackingEndDate(parameters: ["hacking_work_start":startDate, "property" : propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let hackingData = (result as? RenovationHackingBase){
                    if hackingData.date as? String != nil{
                        let formatter = DateFormatter()
                        formatter.locale = Locale(identifier: "en_US_POSIX")
                        formatter.dateFormat = "yyyy-MM-dd"
                            let hacking_end = formatter.date(from: hackingData.date as! String)
                        formatter.dateFormat = "dd/MM/yy"
                            let hacking_endStr = formatter.string(from: hacking_end ?? Date())
                        self.txt_RenovationEndDate.text = hacking_endStr
                    }
                    else{
                        self.txt_RenovationStartDate.text = ""
                        self.txt_RenovationEndDate.text = ""
                        let msg = hackingData.message
                      //  msg = msg.replacingOccurrences(of: "Selected day is ", with: "Hacking is not allowed on ")
                        self.displayErrorAlert(alertStr: "\(msg)", title: "Oops")
               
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
    @IBAction func actionNew(_ sender: UIButton){
        
        arr_RenovationDesc.append("")
        self.table_Workers.reloadData()
        self.tableView.reloadData()
        
       // let cellHt = (320 * arr_RenovationDesc.count) + 1200
        (self.parentController as! RenovationTableViewController).reload(cellHeight: 0)
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
      if indexPath.row == 0{
        //let count = arr_RenovationDesc.count == 0 ? 1 : arr_RenovationDesc.count
        table_Ht.constant = CGFloat((250 * arr_RenovationDesc.count) + 0)
          form1Ht = CGFloat((250 * arr_RenovationDesc.count) + 1450)
        return CGFloat((250 * arr_RenovationDesc.count) + 1450)
      }
      return super.tableView(tableView, heightForRowAt: indexPath)
   }
}


class DataSource_RenovationForm1: NSObject, UITableViewDataSource, UITableViewDelegate, UITextViewDelegate {
    var parentVc: UIViewController!
    
 
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {

        return 1;
    }

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      return  arr_RenovationDesc.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "renovationCell") as! RenovationTableViewCell
       
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        //dropShadow()
        cell.view_Outer.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        cell.txtDescription.tag = indexPath.row
        if arr_RenovationDesc[indexPath.row] != ""{
        cell.txtDescription.text = arr_RenovationDesc[indexPath.row]
            cell.txtDescription.textColor = textColor
        }
        else{
            cell.txtDescription.textColor = placeholderColor
        }
        cell.txtDescription.delegate = self
        cell.view_Outer.addGestureRecognizer(tap)
        cell.lbl_Index.text = "\(indexPath.row + 1)"
        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        cell.txtDescription.inputAccessoryView = toolbar
        cell.selectionStyle = .none
       
        cell.btn_Close.tag = indexPath.row
        cell.btn_Close.addTarget(self, action: #selector(self.actionClose(_:)), for: .touchUpInside)
        
        
       
            return cell
      
    }
    @objc func done(){
        self.parentVc.view.endEditing(true)
    }
    @IBAction func actionClose(_ sender: UIButton){
       
        arr_RenovationDesc.remove(at: sender.tag)
        DispatchQueue.main.async {
            (self.parentVc as! RenovationForm1TableViewController).table_Workers.reloadData()
            (self.parentVc as! RenovationForm1TableViewController).tableView.reloadData()
            ( (self.parentVc as! RenovationForm1TableViewController).parentController as! RenovationTableViewController).reload(cellHeight: 0)
        }
        
    }
    
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return 250
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
       

    }
    func textViewDidChange(_ textView: UITextView) {
        arr_RenovationDesc[textView.tag] = textView.text!
    }
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
        //textView.backgroundColor = .white
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Enter description"
               textView.textColor = placeholderColor
        //    textView.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
           }
//        else{
//            textView.backgroundColor = .white
//        }
    }
    
}
extension RenovationForm1TableViewController: UITextFieldDelegate{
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
