//
//  RenovationForm2TableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 21/01/22.
//

import UIKit
import DropDown
import MobileCoreServices
import UniformTypeIdentifiers
let kDateOfSign = "DateOfSign"
let kOwnerName = "OwnerName"
let kNomineeName = "NomineeName"
let kOwnerSign = "OwnerSign"
let kNomineeSign = "NomineeSign"
let kContactDetails = "ContactDetails"

class RenovationForm2TableViewController: NewBaseTableViewController {
   // @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet var arr_Views: [UIView]!
    @IBOutlet weak var table_Workers: UITableView!
    @IBOutlet weak var table_Ht: NSLayoutConstraint!
    @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var img_File: UIImageView!
    @IBOutlet weak var txt_Date: UITextField!
    @IBOutlet weak var imgView_Logo: UIImageView!
    let view_Signature: SignatureView = SignatureView.getInstance
    var dataSource = DataSource_RenovationForm2()
    var docDetails = [String: Any]()
    @IBOutlet weak var imgView_signature1 : UIImageView!
    @IBOutlet weak var imgView_signature2 : UIImageView!
    @IBOutlet weak var txtView_Details: UITextView!
    var signature1 : UIImage!
    var signature2 : UIImage!
    var owner = ""
    var nominee = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        table_Workers.dataSource = dataSource
        table_Workers.delegate = dataSource
        dataSource.parentVc = self
        table_Workers.reloadData()
        view_Outer.layer.cornerRadius = 10
        view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
      let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
      toolbar.setItems([spaceButton,doneButton], animated: false)
        txtView_Details.inputAccessoryView = toolbar
        txtView_Details.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        txtView_Details.text = "Contact no"
        txtView_Details.delegate = self
        txtView_Details.textColor = placeholderColor
//        for field in arr_TextFields{
//            field.layer.cornerRadius = 20.0
//               field.layer.masksToBounds = true
//              
//               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
//               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
//               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
//        }
        for vw in arr_Views{
            vw.layer.cornerRadius = 20.0
            vw.layer.masksToBounds = true
        }
        configureDatePicker()
        if arr_Workers.count == 0{
        let workerInfo = [kWorkerIdType: "", kWorkerId: "", kWorkerName: "", kWorkerExpDate: ""]
        arr_Workers.append(workerInfo)
        }
        self.table_Workers.reloadData()
        self.tableView.reloadData()
        
    }
    override func viewWillAppear(_ animated: Bool) {
       // super.viewWillAppear(animated)
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
//        if form2Data[kDateOfSign] as! String != ""{
//            txt_Date.text = form2Data[kDateOfSign] as? String
//        }
        if form2Data[kOwnerName] as! String != ""{
            owner = form2Data[kOwnerName] as! String
        }
        if form2Data[kNomineeName] as! String != ""{
            nominee = form2Data[kNomineeName] as! String
        }
        if form2Data[kOwnerSign] as? UIImage != nil{
            signature1 = form2Data[kOwnerSign] as? UIImage
            imgView_signature1.image = signature1
        }
        if form2Data[kNomineeSign] as? UIImage != nil{
            signature2 = form2Data[kNomineeSign] as? UIImage
            imgView_signature2.image = signature2
        }
        if form2Data[kContactDetails] as! String != ""{
            txtView_Details.text = form2Data[kContactDetails] as? String
        }
        if  txtView_Details.text == "Contact no"{
            txtView_Details.textColor = placeholderColor
        }
        else{
            txtView_Details.textColor = textColor
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        form2Data = [kDateOfSign: "",//txt_Date.text!,
                    kOwnerName: owner,
                    kNomineeName: nominee,
                    kOwnerSign: signature1 ?? "",
                    kNomineeSign: signature2 ?? "",
                    kContactDetails: txtView_Details.text!,
             ]
        NotificationCenter.default.removeObserver(self)
    }
    @objc override func keyboardWillShow(notification: NSNotification) {
    }
    @objc override func keyboardWillHide(notification: NSNotification) {
        let indexPath = NSIndexPath(row: 0, section: 0)
    self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
    }
    @objc func done(){
        self.view.endEditing(true)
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

//        txt_Date.inputAccessoryView = toolbar
//        txt_Date.inputView = datePicker

       

      }
    @objc func donedatePicker(){
        
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
         //   txt_Date.text = formatter.string(from: datePicker.date)
       
        self.view.endEditing(true)
    }

    @objc func cancelDatePicker(){
       self.view.endEditing(true)
     }
    @IBAction func actionSign1(_ sender: UIButton){
        self.view.endEditing(true)
        self.view_Signature.delegate = self
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.view_Signature.showInView(self.view, parent:self, tag: 1, name:  "\(fname) \(lname)")
      //  self.view_Signature.showInView(self.view, parent:self, tag: 1, name: "")
       
        
    }
    @IBAction func actionSign2(_ sender: UIButton){
        self.view.endEditing(true)
        self.view_Signature.delegate = self
        self.view_Signature.showInView(self.view, parent:self, tag: 2, name: "")
       
        
    }
    @IBAction func actionUploadFile(_ sender: UIButton){
                                    if docDetails[kFilePath] as? URL == nil{
                                        let types:  [UTType] = [UTType.pdf]
                                        //[String] = [kUTTypePDF as String, "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"]
                                        let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
                                        documentPicker.delegate = self
                                        documentPicker.allowsMultipleSelection = false
                                        documentPicker.shouldShowFileExtensions = true
                                        self.present(documentPicker, animated: true, completion: nil)

                                      /*  let importMenu: UIDocumentPickerViewController = UIDocumentPickerViewController(documentTypes: [String(kUTTypePDF), "com.microsoft.word.doc","org.openxmlformats.wordprocessingml.document"], in: .import)
                                        if #available(iOS 11.0, *) {
                                            importMenu.allowsMultipleSelection = false
                                        }
                                        importMenu.shouldShowFileExtensions = true
                                      
                                        importMenu.modalPresentationStyle = .formSheet
                                   self.present(importMenu, animated: true)*/
                                    }
                                    }
    
    @IBAction func actionNew(_ sender: UIButton){
        let workerInfo = [kWorkerIdType: "", kWorkerId: "", kWorkerName: "", kWorkerExpDate: ""]
        arr_Workers.append(workerInfo)
        self.table_Workers.reloadData()
        self.tableView.reloadData()
        
        let cellHt = (320 * arr_Workers.count) + 1050
        (self.parent?.parent as! RenovationTableViewController).reload(cellHeight: cellHt)
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
      if indexPath.row == 0{
       
        var height: CGFloat = 0
        for (indx,data) in arr_Workers.enumerated(){
            let data = arr_Workers[indx]
            let rowHt: CGFloat =  data[kWorkerIdType] == "Work Permit" ? 420 : 320
            height = height + rowHt
        }
        table_Ht.constant = CGFloat(height + 10)
          form2Ht = CGFloat(height + 1200)
        return CGFloat(height + 1200)
      }
      return super.tableView(tableView, heightForRowAt: indexPath)
   }
}



class DataSource_RenovationForm2: NSObject, UITableViewDataSource, UITableViewDelegate , UITextFieldDelegate{
    var parentVc: UIViewController!
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
       
        return true
    }
   
 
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
        
        cell.txt_Id.text  = arr_Workers[indexPath.row][kWorkerId]
        cell.txt_Id.addTarget(self, action: #selector(idValueChanged), for: .editingChanged)
        cell.txt_ExpDate.text  = arr_Workers[indexPath.row][kWorkerExpDate]
        cell.txt_ExpDate.addTarget(self, action: #selector(dateValueChanged), for: .editingChanged)
        cell.txt_WorkerName.text  = arr_Workers[indexPath.row][kWorkerName]
        cell.txt_WorkerName.addTarget(self, action: #selector(nameValueChanged), for: .editingChanged)
        for field in cell.arr_Textfield{
            field.delegate = self
        }
        cell.txt_Id.text = arr_Workers[indexPath.row][kWorkerId]
        cell.txt_ExpDate.text = arr_Workers[indexPath.row][kWorkerExpDate]
        cell.txt_WorkerName.text = arr_Workers[indexPath.row][kWorkerName]
      
        cell.view_Outer.addGestureRecognizer(tap)
        cell.lbl_Index.text = "\(indexPath.row + 1)"
        cell.txt_IdType.text  = arr_Workers[indexPath.row][kWorkerIdType]
        cell.txt_IdType.isUserInteractionEnabled = false
        cell.btn_IdType.tag = indexPath.row
        cell.btn_IdType.addTarget(self, action: #selector(self.actionIdType(_:)), for: .touchUpInside)
       
        cell.selectionStyle = .none
       
        cell.btn_Close.tag = indexPath.row
        cell.btn_Close.addTarget(self, action: #selector(self.actionClose(_:)), for: .touchUpInside)
        
        
        //ToolBar
                 let toolbar = UIToolbar();
                 toolbar.sizeToFit()
                 let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker(sender:)));
        doneButton.tag = indexPath.row
               let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
                let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

               toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)

        cell.txt_ExpDate.inputAccessoryView = toolbar
        cell.txt_ExpDate.inputView = (self.parentVc as! RenovationForm2TableViewController).datePicker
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
        let cell = (self.parentVc as! RenovationForm2TableViewController).table_Workers.cellForRow(at: IndexPath(row: sender.tag, section: 0)) as! MoveInOutTableViewCell
        cell.txt_ExpDate.text = formatter.string(from: (self.parentVc as! RenovationForm2TableViewController).datePicker.date)
        arr_Workers[sender.tag][kWorkerExpDate] = formatter.string(from: (self.parentVc as! RenovationForm2TableViewController).datePicker.date)

        self.parentVc.view.endEditing(true)
    }

    @objc func cancelDatePicker(){
        self.parentVc.view.endEditing(true)
     }
    @IBAction func actionClose(_ sender: UIButton){
       
        arr_Workers.remove(at: sender.tag)
        DispatchQueue.main.async {
            (self.parentVc as! RenovationForm2TableViewController).table_Workers.reloadData()
            (self.parentVc as! RenovationForm2TableViewController).tableView.reloadData()
            let cellHt = (320 * arr_Workers.count) + 800
            ((self.parentVc as! RenovationForm2TableViewController).parent?.parent as! RenovationTableViewController).reload(cellHeight: cellHt)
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
                (self.parentVc as! RenovationForm2TableViewController).table_Workers.reloadData()
                (self.parentVc as! RenovationForm2TableViewController).tableView.reloadData()
                ((self.parentVc as! RenovationForm2TableViewController).parent?.parent as! RenovationTableViewController).reload(cellHeight: 0)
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
        
        return   data[kWorkerIdType] == "Work Permit" ? 420 : 320
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
       

    }
    
   
    
}
extension RenovationForm2TableViewController:SignatureViewDelegate{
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
extension RenovationForm2TableViewController: UITextViewDelegate{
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
          
            textView.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
            textView.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
            //        }
           }
        else{
            textView.backgroundColor = .white
        }
    }
}
extension RenovationForm2TableViewController: UIDocumentMenuDelegate,UIDocumentPickerDelegate,UINavigationControllerDelegate{
    public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        print("import result : \(myURL)")
        docDetails[kFilePath] = myURL
        var fileData = Data()
        do {
            fileData = try Data(contentsOf: myURL)
           
        }
        catch {
            print("Unable to read file data: ", error)
        }
        docDetails[kFileData] = fileData
        
        let filename = myURL.lastPathComponent
        docDetails[kFileName] = filename
        
        img_File.image = UIImage(named: "doc1")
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
