//
//  AddContactTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 23/02/24.
//

import UIKit

class AddContactTableViewController: BaseTableViewController {
    
   
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
    @IBOutlet weak var vw: UIView!
    @IBOutlet weak var btn_Save: UIButton!
   
    var isToShowSuccess = false
   
    @IBOutlet weak var txt_Name: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var txt_Mobile: UITextField!
    @IBOutlet weak var txt_Id: UITextField!
    @IBOutlet weak var txt_Vehicle: UITextField!
    @IBOutlet var arr_TextFields: [UITextField]!
        
    override func viewDidLoad() {
        super.viewDidLoad()
        for field in arr_TextFields{
            field.layer.cornerRadius = 21.0
               field.layer.masksToBounds = true
            field.delegate = self
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
       
//        vw.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
//
//        vw.layer.cornerRadius = 10.0
       
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        txt_Mobile.inputAccessoryView = toolbar
       
    }
    @objc func done(){
        self.txt_Mobile.resignFirstResponder()
        self.view.endEditing(true)
       
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
       
       
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
       
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       if indexPath.row == 0{
          
           return CGFloat(self.isToShowSuccess == true ? 0 :  super.tableView(tableView, heightForRowAt: indexPath))
       }
       else  if indexPath.row == 1{
           return self.isToShowSuccess == false ? 0 : kScreenSize.height
       }
        else{
            return super.tableView(tableView, heightForRowAt: indexPath)
        }
   }
   
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.announcement_bg ?? ""
        return imgdefault
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)

     //   view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
       }
   
    @IBAction func actionBackPressed(_ sender: UIButton){
       
        self.navigationController?.popViewController(animated: false)
        
    }
   
    @IBAction func actionSubmit(_ sender: UIButton){
        guard txt_Name.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter the contact name", title: "")
            return
        }
        guard txt_Email.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter the contact email", title: "")
            return
        }
        
        
        guard txt_Email.text!.isValidEmail() == true else {
            displayErrorAlert(alertStr: "Please enter a valid email address", title: "")
            return
        }
        guard txt_Mobile.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter the contact mobile", title: "")
            return
        }
        if txt_Id.text!.count > 0{
            let isValid1 = self.validateNRIC(string: txt_Id.text!).isValid
            if isValid1{
                
                    self.addContact()
               
            }
            else{
                displayErrorAlert(alertStr: "Please enter a valid id number", title: "")
            }
        }
        else{
           
                self.addContact()
            
        }
        
       
      
    }
func validateNRIC(string: String) -> (isValid: Bool, errMessage: String){
    if string.count < 4{
        return (false,"Please enter the last 4 characters of your NRIC / FIN number")
    }
    else if string.count > 4{
        return (false,"Please enter only the last 4 characters of your NRIC / FIN number")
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
func validate(code : String) -> Bool {
  let regex = try! NSRegularExpression(pattern: "^[0-9]{3}[A-Za-z]")
  return regex.numberOfMatches(in: code, range: NSRange(code.startIndex..., in: code)) == 1
}
    //MARK: ******  PARSING *********
    
   
   
    func addContact(){
      
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        //
        ApiService.add_Contact(parameters: ["user_id":userId ?? "0", "name": txt_Name.text!, "email": txt_Email.text!,"vehicle_no": txt_Vehicle.text!,"mobile": txt_Mobile.text!,"id_number": txt_Id.text!,
                                           ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1{
                         self.isToShowSuccess = true
                         DispatchQueue.main.async {
                         self.tableView.reloadData()
                             let indexPath = NSIndexPath(row: 0, section: 0)
                             self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                         }
                     }
                     else{
                         self.displayErrorAlert(alertStr: "\(response.message)", title: "")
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


extension AddContactTableViewController: UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        textField.resignFirstResponder()
        return true
    }
}
