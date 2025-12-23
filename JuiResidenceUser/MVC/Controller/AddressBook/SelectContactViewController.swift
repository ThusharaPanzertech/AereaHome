//
//  SelectContactViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 16/02/24.
//

import UIKit

class SelectContactViewController: UIViewController {
    var delegate: ContactSelectedDelegate!
    var rowSelected = -1
    var array_ContactLists = [ContactdData]()
    @IBOutlet weak var txt_Search: UITextField!
    var contctSelected: ContactdData!
    var array_SelectedIds = [String]()
    var array_Emails = [String]()
    @IBOutlet weak var table_ContactList: UITableView!
    @IBOutlet weak var view_NewContact: UIView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        self.navigationController?.isNavigationBarHidden = true
        view_NewContact.layer.cornerRadius = 21
        view_NewContact.layer.masksToBounds = true
        // Do any additional setup after loading the view.
        table_ContactList.dataSource = self
        table_ContactList.delegate = self
        
        txt_Search.delegate = self
        self.modifyClearButtonWithImage(image: UIImage(named: "clear")!)
        table_ContactList.backgroundColor = .clear
        
        txt_Search.attributedPlaceholder = NSAttributedString(string: txt_Search.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
     
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.lbl_NoRecords.isHidden = true
        self.getContactList()
    }
    func modifyClearButtonWithImage(image : UIImage) {
        let clearButton = UIButton(type: .custom)
        clearButton.setImage(image, for: .normal)
        clearButton.frame = CGRect(x: 0, y: 0, width: 12, height: 12)
        clearButton.contentMode = .scaleAspectFit
        clearButton.addTarget(self, action: #selector(self.clear(sender:) ), for: .touchUpInside)
        txt_Search.rightView = clearButton
        clearButton.alpha = 0.7
        txt_Search.rightViewMode = .whileEditing
    }
    @objc func clear(sender : AnyObject) {
        self.txt_Search.text = ""
        self.getContactList()
    }
    @IBAction func actionAddNew(_ sender: UIButton){
        
        let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "AddContactTableViewController") as! AddContactTableViewController
       
        self.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
      
        
    }
    //MARK: ******  PARSING *********
    
   
   
    func getContactList(){
        self.array_ContactLists.removeAll()
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        //
        ApiService.get_AddressBookList(parameters: ["user_id":userId ?? "0"], completion: { status, result, error in
            self.lbl_NoRecords.isHidden = true
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ContactListBase){
                   
                      self.array_ContactLists = response.data
                    
                    self.table_ContactList.reloadData()
                     if self.array_ContactLists.count == 0{
                         self.lbl_NoRecords.isHidden = false
                     }
                     else{
                         self.lbl_NoRecords.isHidden = true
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
    func searchContacts(){
        self.array_ContactLists.removeAll()
        self.table_ContactList.reloadData()
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        //
        ApiService.search_AddressBookList(parameters: ["user_id":userId ?? "0", "keyword": txt_Search.text!], completion: { status, result, error in
            self.lbl_NoRecords.isHidden = true
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ContactListBase){
                   
                      self.array_ContactLists = response.data
                    
                     
                   
                     if self.array_ContactLists.count == 0{
                         self.lbl_NoRecords.isHidden = false
                     }
                     else{
                         self.lbl_NoRecords.isHidden = true
                     }
                     DispatchQueue.main.async {
                         self.table_ContactList.reloadData()
                         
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
    @IBAction func actionclose(_ sender: UIButton){
        self.dismiss(animated: true)
    }
    @IBAction func actionSubmit(_ sender: UIButton){
        if self.contctSelected == nil{
            self.displayErrorAlert(alertStr: "Please select a contact", title: "")
        }
        else{
            if self.delegate != nil{
                self.delegate.onContactSelected(contact: self.contctSelected)
                self.dismiss(animated: true)
            }
        }
    }
}
extension SelectContactViewController: UITextFieldDelegate{
func textFieldShouldReturn(_ textField: UITextField) -> Bool {
    if txt_Search.isFirstResponder{
        searchContacts()
    }
    textField.resignFirstResponder()
    return true
}
func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
    if textField == txt_Search{
       
        let textFieldRange = NSRange(location: 0, length: textField.text?.count ?? 0)
            if NSEqualRanges(range, textFieldRange) && string.count == 0 {
                // Do whatever you want when text field is empty.
           
                self.getContactList()
        }
//        else{
//            self.searchContacts()
//        }
    }
    return true
}

}
extension SelectContactViewController: UITableViewDelegate, UITableViewDataSource{
        
        
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {

        return 1;
    }

         func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
             return  array_ContactLists.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "contactCell") as! ContactTableViewCell
            
            
            cell.view_Outer.tag = indexPath.row
            let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
            cell.view_Outer.addGestureRecognizer(tap)
               
            
            let data = array_ContactLists[indexPath.row]
            cell.lbl_Name.text = "\(data.name)"
            cell.lbl_Id.text = "\(data.id_number)"
            cell.lbl_Email.text = "\(data.email)"
            cell.lbl_Mobile.text = "\(data.mobile)"
            cell.lbl_VehicleNo.text = "\(data.vehicle_no)"
            
           
            cell.btn_Select.tag = indexPath.row
            cell.btn_Select.addTarget(self, action: #selector(self.actionSelect(_:)), for: .touchUpInside)
            
            cell.btn_Select.isSelected = indexPath.row == rowSelected
            
            cell.selectionStyle = .none
            
           
            cell.view_Outer.layer.cornerRadius = 10.0
            cell.view_Outer.layer.borderColor = UIColor.lightGray.cgColor
            cell.view_Outer.layer.borderWidth = 1.0
            cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            if self.array_SelectedIds.contains("\(data.id)") && self.array_Emails.contains("\(data.email)")
            {
                cell.contentView.alpha = 0.5
            }
            else{
                cell.contentView.alpha = 1.0
            }
                return cell
          
        }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        let data = self.array_ContactLists[(sender! as UITapGestureRecognizer).view!.tag]
        if self.array_SelectedIds.contains("\(data.id)") && self.array_Emails.contains("\(data.email)")
        {
        }
        else{
            rowSelected = (sender! as UITapGestureRecognizer).view!.tag
            self.contctSelected = self.array_ContactLists[(sender! as UITapGestureRecognizer).view!.tag]
            self.table_ContactList.reloadData()
        }
    }
        @IBAction func actionSelect(_ sender: UIButton){
            let data = self.array_ContactLists[sender.tag]
            if self.array_SelectedIds.contains("\(data.id)") && self.array_Emails.contains("\(data.email)")
            {
            }
            else{
                rowSelected = sender.tag
                self.contctSelected = self.array_ContactLists[sender.tag]
                self.table_ContactList.reloadData()
            }
            
        }
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            
            return 170
        }
      
}
