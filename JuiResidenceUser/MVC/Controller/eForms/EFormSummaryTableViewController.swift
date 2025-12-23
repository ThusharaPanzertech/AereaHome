//
//  EFormSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 24/02/22.
//



import UIKit
import DropDown
enum eFormCategory{
    case moveInOut
    case renovation
    case doorAccess
    case vehicleReg
    case updateAddress
    case updateParticulars
}


class EFormSummaryTableViewController: NewBaseTableViewController {
    
    //Outlets
    var eFormDetail: eFormDetailModalBase!
    var eForm : eFormList!
    let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
    let userId =   UserInfoModalBase.currentUser?.data.user.id ?? 0
    @IBOutlet weak var view_Footer: UIView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet var arr_Textfields: [UITextField]!
    @IBOutlet weak var txt_Status: UITextField!
    @IBOutlet weak var txt_Ticket: UITextField!
    @IBOutlet weak var txt_Month: UITextField!
    @IBOutlet weak var txt_Category: UITextField!
    @IBOutlet weak var btn_NewList: UIButton!
    @IBOutlet weak var imgView_Logo: UIImageView!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    @IBOutlet weak var table_EFormSubmissions: UITableView!
    var dataSource = DataSource_EFormSubmissions()
      var formName = ""
    var selectedMonth = ""
  //  var formType : eFormCategory!
    var arr_EFormSummary = [EFormSummary]()
//    var arr_MoveInOut = [MoveInOutData]()
//    var arr_Renovation = [RenovationData]()
//    var arr_DoorAccess = [DoorAccessData]()
//    var arr_UpdateAddress = [UpdateAddress]()
//    var arr_UpdateParticulars = [UpdateParticulars]()
//    var arr_VehicleReg = [VehicleRegData]()
    var unitsData = [String: String]()
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_Title.text = "EForm Summary"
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
        table_EFormSubmissions.dataSource = dataSource
        table_EFormSubmissions.delegate = dataSource
        dataSource.parentVc = self
      //  dataSource.formType = self.formType
        dataSource.eFormDetail = eFormDetail
        setUpUI()
        self.getEFormSummary(isToSearch: false, param: ["login_id":userId,"property": propertyId])
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
       
                                                        //, "type": self.eFormDetail.data.eform_type])
       
        lbl_SwitchProperty.text = kCurrentUnitName
        
        self.showBottomMenu()
    }
    func getEFormSummary(isToSearch: Bool, param:[String : Any]?){
        
        
            getSummary_EForm(isToSearch: isToSearch, param: param)
        
       
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.closeMenu()
    }
    override func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        return view_Footer
    }
    override func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 0

    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let count = arr_EFormSummary.count
        /*formType == .moveInOut ?  arr_MoveInOut.count :
        formType == .renovation ?  arr_Renovation.count :
        formType == .vehicleReg ?  arr_VehicleReg.count :
        formType == .doorAccess ?  arr_DoorAccess.count :
        formType == .updateAddress ?  arr_UpdateAddress.count :
        formType == .updateParticulars ?  arr_UpdateParticulars.count : 0
        */
        if indexPath.row == 1{
            return CGFloat((280 * count) + 350) +  30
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
  

    func setUpUI(){
       
        let expiryDatePicker = MonthYearPickerView()

        let currentyear = Calendar(identifier: .gregorian).component(.year, from: Date())
        expiryDatePicker.selectRow(currentyear, inComponent: 1, animated: false)
        
        
        expiryDatePicker.onDateSelected = { (month: Int, year: Int) in
            let string = String(format: "%02d/%d", month, year)
            NSLog(string) // should show something like 05/2015
            self.txt_Status.text = ""
            self.txt_Month.text = string
            self.txt_Category.text = ""
            self.txt_Ticket.text = ""
            self.selectedMonth = String(format: "%d-%02d",  year, month)
           
        }
         
      
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
      let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
      toolbar.setItems([spaceButton,doneButton], animated: false)
    // add toolbar to textField
        txt_Month.inputAccessoryView = toolbar
     // add datepicker to textField
        txt_Month.inputView = expiryDatePicker
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
      
        imgView_Profile.addborder(radius: 25.0)
       
        for txtField in arr_Textfields{
            txtField.delegate = self
            txtField.layer.cornerRadius = 20.0
            txtField.layer.masksToBounds = true
            txtField.textColor = textColor
            txtField.attributedPlaceholder = NSAttributedString(string: txtField.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
        }
        btn_NewList.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
      
        btn_NewList.layer.cornerRadius = 10.0
    }
    @objc func donedatePicker(){
        view.endEditing(true)
        
        
        let string = String(format: "%02d/%d", ( (txt_Month.inputView) as! MonthYearPickerView).month,  ( (txt_Month.inputView) as! MonthYearPickerView).year)
        NSLog(string) // should show something like 05/2015
      //  self.txt_Status.text = ""
        self.txt_Month.text = string
        self.txt_Month.backgroundColor = .white
    //    self.txt_Category.text = ""
      //  self.txt_Ticket.text = ""
        self.selectedMonth = String(format: "%d-%02d",  ((txt_Month.inputView) as! MonthYearPickerView).year, ((txt_Month.inputView) as! MonthYearPickerView).month)
        
        
        self.searchEForms()
    }
    //MARK:************** PARSING ***********
    func getEFormDetail(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        let typeId = eForm.form.gettype.id
        ApiService.get_eformDetail(parameters: ["property":propertyId, "id" : typeId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? eFormDetailModalBase){
                    self.eFormDetail = response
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
    func getMoveIODetail(id: Int, isForPayment: Bool, formType: eFormCategory){
        ActivityIndicatorView.show("Loading")

        ApiService.get_MoveIODetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? MoveInOutSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                    if isForPayment == true && moveInOutData != nil{
                        if moveInOutData!.payment != nil{
                            if moveInOutData!.payment.cheque_amount != "" || moveInOutData!.payment.bt_amount_received != "" || moveInOutData!.payment.cash_amount_received != ""{
                                let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
                                //paymentTVC.eFormDetail = self.eFormDetail
                                paymentTVC.moveInOut = moveInOutData
                                self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                        else{
                            let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                            //paymentTVC.eFormDetail = self.eFormDetail
                         //   paymentTVC.moveInOut = moveInOutData
                            paymentTVC.formType = formType
                            self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                    }
                        else{
                            let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                            //paymentTVC.eFormDetail = self.eFormDetail
                         //   paymentTVC.moveInOut = moveInOutData
                            paymentTVC.formType = formType
                            self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                    
                    
                }
                    else{
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "MoveIODetailsTableViewController") as! MoveIODetailsTableViewController
                        moveIODetailsTVC.moveInOutData = moveInOutData
                        self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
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
    
    func getRenovationDetail(id: Int, isForPayment: Bool, formType: eFormCategory){
        ActivityIndicatorView.show("Loading")

        ApiService.get_RenovationDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? RenovationSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                    if isForPayment == true && moveInOutData != nil{
                        if moveInOutData!.payment != nil{
                            if moveInOutData!.payment.cheque_amount != "" || moveInOutData!.payment.bt_amount_received != "" || moveInOutData!.payment.cash_amount_received != ""{
                                let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
                                //paymentTVC.eFormDetail = self.eFormDetail
                                paymentTVC.renovation = moveInOutData
                                self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                        else{
                            let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                            //paymentTVC.eFormDetail = self.eFormDetail
                         //   paymentTVC.moveInOut = moveInOutData
                            paymentTVC.formType = formType
                            self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                    }
                    
                        else{
                            let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                            //paymentTVC.eFormDetail = self.eFormDetail
                         //   paymentTVC.moveInOut = moveInOutData
                            paymentTVC.formType = formType
                            self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                    
                }
                    else{
                        let renovationDetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "RenovationDetailsTableViewController") as! RenovationDetailsTableViewController
                        renovationDetailsTVC.renovationData = moveInOutData
                        self.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
                       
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
    
    func getDoorAccessDetail(id: Int, isForPayment: Bool, formType: eFormCategory){
        ActivityIndicatorView.show("Loading")

        ApiService.get_DoorAccessDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? DoorAccessSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                    if isForPayment == true && moveInOutData != nil{
                        if moveInOutData!.payment != nil{
                            if moveInOutData!.payment.cheque_amount != "" || moveInOutData!.payment.bt_amount_received != "" || moveInOutData!.payment.cash_amount_received != ""{
                                let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
                                //paymentTVC.eFormDetail = self.eFormDetail
                                paymentTVC.doorAccess = moveInOutData
                                self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                        else{
                            let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                            //paymentTVC.eFormDetail = self.eFormDetail
                         //   paymentTVC.moveInOut = moveInOutData
                            paymentTVC.formType = formType
                            self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                    }
                        else{
                            let paymentTVC = kStoryBoardeForms.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                            //paymentTVC.eFormDetail = self.eFormDetail
                         //   paymentTVC.moveInOut = moveInOutData
                            paymentTVC.formType = formType
                            self.navigationController?.pushViewController(paymentTVC, animated: true)
                        }
                    
                    
                }
                    else{
                        let doorAccessDetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "DoorAccessDetailsTableViewController") as! DoorAccessDetailsTableViewController
                        doorAccessDetailsTVC.doorAccessData = moveInOutData
                        self.navigationController?.pushViewController(doorAccessDetailsTVC, animated: true)
                       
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
    func getVehicleRegDetail(id: Int, formType: eFormCategory){
        ActivityIndicatorView.show("Loading")

        ApiService.get_VehicleRegDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? VehicleRegSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                 
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "VehicleRegDetailsTableViewController") as! VehicleRegDetailsTableViewController
                        moveIODetailsTVC.vehicleRegData = moveInOutData
                        self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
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
    
    func getUpdateAddressDetail(id: Int, formType: eFormCategory){
        ActivityIndicatorView.show("Loading")

        ApiService.get_UpdateAddressDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? UpdateAddressSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                 
                   
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateAddressTableViewController") as! UpdateAddressTableViewController
                        moveIODetailsTVC.updateAddressData = moveInOutData
                        self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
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
    
    func getParticularsDetail(id: Int,  formType: eFormCategory){
        ActivityIndicatorView.show("Loading")

        ApiService.get_UpdateParticularsDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? UpdateParticularsSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
            
                    
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateParticularsDetailsTableViewController") as! UpdateParticularsDetailsTableViewController
                        moveIODetailsTVC.updateParticularsData = moveInOutData
                        self.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
                    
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
    
    func getSummary_EForm(isToSearch: Bool, param:[String : Any]?){
        ActivityIndicatorView.show("Loading")
        
        //
        
        ApiService.get_EFormSummary(isToSearch: isToSearch, parameters: param!, completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
           // self.getEFormDetail()
            if status  && result != nil{
                if let response = (result as? EFormSummaryBase){
                   self.arr_EFormSummary = response.data
                   self.dataSource.arr_EFormSummary = response.data
                  
                   self.table_EFormSubmissions.reloadData()
                   self.tableView.reloadData()
               }
              /*   if let response = (result as? MoveInOutSummaryBase){
                    self.arr_MoveInOut = response.data
                    self.dataSource.arr_MoveInOut = response.data
                   
                    self.table_EFormSubmissions.reloadData()
                    self.tableView.reloadData()
                }
                if let response = (result as? RenovationSummaryBase){
                   self.arr_Renovation = response.data
                   self.dataSource.arr_Renovation = response.data
                  
                   self.table_EFormSubmissions.reloadData()
                   self.tableView.reloadData()
               }
                if let response = (result as? DoorAccessSummaryBase){
                   self.arr_DoorAccess = response.data
                   self.dataSource.arr_DoorAccess = response.data
                  
                   self.table_EFormSubmissions.reloadData()
                   self.tableView.reloadData()
               }
                if let response = (result as? VehicleRegSummaryBase){
                   self.arr_VehicleReg = response.data
                   self.dataSource.arr_VehicleReg = response.data
                  
                   self.table_EFormSubmissions.reloadData()
                   self.tableView.reloadData()
               }
                if let response = (result as? UpdateAddressSummaryBase){
                   self.arr_UpdateAddress = response.data
                   self.dataSource.arr_UpdateAddress = response.data
                  
                   self.table_EFormSubmissions.reloadData()
                   self.tableView.reloadData()
               }
                if let response = (result as? UpdateParticularsSummaryBase){
                   self.arr_UpdateParticulars = response.data
                   self.dataSource.arr_UpdateParticulars = response.data
                  
                   self.table_EFormSubmissions.reloadData()
                   self.tableView.reloadData()
               }*/
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func getFormId(formType: String) -> Int {
        switch formType {
        case "Move In Out":
            return 40
        case "Renovation":
            return 41
        case "Resident Access Card & Main Door Access":
            return 42
        case "Registration of Vehicle IU for Resident":
            return 43
        case "Update of Mailing Address":
            return 44
        case "Update of Particulars":
            return 45
        default:
            break
        }
        return 0
    }
    func searchEForms(){
       
            if txt_Ticket.text == "" && txt_Month.text == "" && txt_Category.text == "" && txt_Status.text == "" {
                self.getEFormSummary(isToSearch: false, param: ["login_id":userId,"property": propertyId])
                                                                //, "type": self.eFormDetail.data.eform_type])
            }
            else{
            
          
                
            ActivityIndicatorView.show("Loading")
            //let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
            var param = [String : Any]()
            if txt_Ticket.text != ""{
                param = [
                    "login_id" : userId,
                   // "option": "ticket",
                    "property": propertyId,
                    "ticket" : txt_Ticket.text!,
                    "status" :  txt_Status.text ==  "New" ? 0 :
                    txt_Status.text ==  "Cancelled" ? 1 :
                    txt_Status.text ==  "In Progress" ? 2 :
                    txt_Status.text ==  "Approved" ? 3 :
                        txt_Status.text ==  "Rejected" ? 4 :
                    txt_Status.text ==  "Payment Pending" ? 5 :
                    txt_Status.text ==  "Refunded" ? 6 : 0,
                    "type": self.getFormId(formType: txt_Category.text!) == 0 ? "" : self.getFormId(formType: txt_Category.text!),
                    "month" : self.selectedMonth
                ] as [String : Any]
            }
             if txt_Status.text != ""{
                param = [
                    "login_id" : userId,
                    "ticket": txt_Ticket.text!,
                    "property": propertyId,
                    "status" :  txt_Status.text ==  "New" ? 0 :
                    txt_Status.text ==  "Cancelled" ? 1 :
                    txt_Status.text ==  "In Progress" ? 2 :
                    txt_Status.text ==  "Approved" ? 3 :
                        txt_Status.text ==  "Rejected" ? 4 :
                    txt_Status.text ==  "Payment Pending" ? 5 :
                    txt_Status.text ==  "Refunded" ? 6 : 0,
                    "type": self.getFormId(formType: txt_Category.text!) == 0 ? "" : self.getFormId(formType: txt_Category.text!),
                    "month" : self.selectedMonth
                ] as [String : Any]
            }
             if txt_Month.text != ""{
                param = [
                    "login_id" : userId,
                    "ticket": txt_Ticket.text!,
                    "property": propertyId,
                    "status" :  txt_Status.text ==  "New" ? 0 :
                    txt_Status.text ==  "Cancelled" ? 1 :
                    txt_Status.text ==  "In Progress" ? 2 :
                    txt_Status.text ==  "Approved" ? 3 :
                        txt_Status.text ==  "Rejected" ? 4 :
                    txt_Status.text ==  "Payment Pending" ? 5 :
                    txt_Status.text ==  "Refunded" ? 6 : 0,
                    "type": self.getFormId(formType: txt_Category.text!) == 0 ? "" : self.getFormId(formType: txt_Category.text!),
                    "month" : self.selectedMonth
                ] as [String : Any]
            }
             if txt_Category.text != ""{
                param = [
                    "login_id" : userId,
                    
                    "status" :  txt_Status.text ==  "New" ? 0 :
                    txt_Status.text ==  "Cancelled" ? 1 :
                    txt_Status.text ==  "In Progress" ? 2 :
                    txt_Status.text ==  "Approved" ? 3 :
                        txt_Status.text ==  "Rejected" ? 4 :
                    txt_Status.text ==  "Payment Pending" ? 5 :
                    txt_Status.text ==  "Refunded" ? 6 : 0,
                    "property": propertyId,
                    "type": self.getFormId(formType: txt_Category.text!) == 0 ? "" : self.getFormId(formType: txt_Category.text!),
                    "ticket": txt_Ticket.text!,
                    "month" : self.selectedMonth
                ] as [String : Any]
            }
            
                    ActivityIndicatorView.show("Loading")
                    
                    //
                    
                ApiService.search_EFormSummary( parameters: param, completion: { status, result, error in
                       
                        ActivityIndicatorView.hiding()
                       // self.getEFormDetail()
                        if status  && result != nil{
                            if let response = (result as? EFormSummaryBase){
                               self.arr_EFormSummary = response.data
                               self.dataSource.arr_EFormSummary = response.data
                              
                               self.table_EFormSubmissions.reloadData()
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
                                                                //, "type": self.eFormDetail.data.eform_type])
             //   self.getEFormSummary(isToSearch: true, param: param)
        }
        
        
        
    }
    //MARK: UIBUTTON ACTION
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
    @IBAction func actionCategory(_ sender:UIButton) {
        let dropDown_Unit = DropDown()
        dropDown_Unit.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Unit.dataSource = ["Move In Out", "Renovation", "Resident Access Card & Main Door Access","Registration of Vehicle IU for Resident","Update of Mailing Address","Update of Particulars"]// Array(unitsData.values)
        dropDown_Unit.show()
        dropDown_Unit.selectionAction = { [unowned self] (index: Int, item: String) in
         //   txt_Ticket.text = ""
         //   txt_Status.text = ""
         //   txt_Month.text = ""
            txt_Category.text = item
            txt_Category.backgroundColor = .white
         //   self.selectedMonth = ""
            self.searchEForms()
            
        }
    }
//    @IBAction func actionMonth(_ sender: UIButton){
//        let expiryDatePicker = MonthYearPickerView()
//        expiryDatePicker.onDateSelected = { (month: Int, year: Int) in
//            let string = String(format: "%02d/%d", month, year)
//            NSLog(string) // should show something like 05/2015
//            self.txt_Status.text = ""
//            self.txt_Month.text = string
//            self.txt_Category.text = ""
//            self.txt_Ticket.text = ""
//            self.selectedMonth = String(format: "%d-%02d",  year, month)
//        }
//    }
    @IBAction func actionStatus(_ sender:UIButton) {
        
        let arrStatus = [ "New",   "Cancelled", "In Progress","Approved", "Rejected", "Payment Pending","Refunded"]
            //[ "New", "Approved", "In Progress", "Cancelled", "Rejected"]
        let dropDown_Status = DropDown()
        dropDown_Status.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Status.dataSource = arrStatus//statusData.map({$0.value})//Array(statusData.values)
        dropDown_Status.show()
        dropDown_Status.selectionAction = { [unowned self] (index: Int, item: String) in
            txt_Status.text = item
            txt_Status.backgroundColor = .white
         //   txt_Month.text = ""
         //   self.selectedMonth = ""
         //   txt_Ticket.text = ""
         //   txt_Category.text = ""
            self.searchEForms()
            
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
    //        UserDefaults.standard.removeObject(forKey: "AccessToken")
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
class DataSource_EFormSubmissions: NSObject, UITableViewDataSource, UITableViewDelegate {
   // var formType : eFormCategory!
    var eFormDetail: eFormDetailModalBase!
    var parentVc: UIViewController!
    var arr_EFormSummary = [EFormSummary]()
//    var arr_MoveInOut = [MoveInOutData]()
//    var arr_Renovation = [RenovationData]()
//    var arr_DoorAccess = [DoorAccessData]()
//    var arr_UpdateAddress = [UpdateAddress]()
//    var arr_UpdateParticulars = [UpdateParticulars]()
//    var arr_VehicleReg = [VehicleRegData]()
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return    arr_EFormSummary.count
        
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "eformSummaryCell") as! EFormSummaryTableViewCell
        cell.selectionStyle = .none
           
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        cell.btn_Edit.addTarget(self, action: #selector(self.actionEdit(_:)), for: .touchUpInside)
        cell.view_Outer.tag = indexPath.row
        cell.btn_Edit.tag = indexPath.row
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        formatter.dateFormat = "yyyy-MM-dd"
        cell.btn_Payment.addTarget(self, action: #selector(self.actionPayment(_:)), for: .touchUpInside)
        cell.btn_Payment.tag = indexPath.row
        
        cell.btn_Inspection.addTarget(self, action: #selector(self.actionInspection(_:)), for: .touchUpInside)
        cell.btn_Inspection.tag = indexPath.row
        cell.btn_Inspection.isHidden = true
        let info = arr_EFormSummary[indexPath.row]
        let formType = self.getFormType(formId: info.form_type)
        
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        let role =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
        cell.lbl_UnitNo.text = role
        cell.lbl_SubmittedBy.text = "\(fname) \(lname)"
        
        for vw in cell.arrTenancyViews{
            vw.isHidden = false
        }
        cell.topspace.constant = 72
        if formType == .moveInOut {
            
            cell.lbl_FormType.text = "Move In Out"
            let moving_date = formatter.date(from: info.created_at)
            let moving_start = formatter.date(from: info.moving_start)
            let moving_end = formatter.date(from: info.moving_end)
            formatter.dateFormat = "dd/MM/yy"
            
            let moving_dateStr = formatter.string(from: moving_date ?? Date())
            let moving_startStr = formatter.string(from: moving_start ?? Date())
            let moving_endStr = formatter.string(from: moving_end ?? Date())
            
            cell.lbl_TicketNo.text = info.ticket
            cell.lbl_Status.text = info.status == 0 ? "New" :
                info.status == 1 ? "Cancelled" :
                info.status == 2 ? "In Progress" :
                info.status == 3 ? "Approved" :
                info.status == 4 ? "Rejected" :
                info.status == 5 ? "Payment Pending" :
                info.status == 6 ? "Refunded" : ""
            
            
            cell.lbl_TenancyStartTitle.text = "Moving Start"
            cell.lbl_TenancyEndTitle.text = "Moving End"
            
            cell.lbl_SubmittedDate.text = moving_dateStr
            cell.lbl_TenancyStart.text = moving_startStr
            cell.lbl_TenancyEnd.text = moving_endStr
           
            
            cell.btn_Payment.isHidden = false
           // cell.btn_Inspection.isHidden = false
        }
        else if formType == .renovation{
            cell.lbl_FormType.text = "Renovation"
            cell.btn_Payment.isHidden = false
         //   cell.btn_Inspection.isHidden = false
            
            
            let moving_date = formatter.date(from: info.created_at)
            let moving_start = formatter.date(from: info.reno_start)
            let moving_end = formatter.date(from: info.reno_end)
            formatter.dateFormat = "dd/MM/yy"
            
            let moving_dateStr = formatter.string(from: moving_date ?? Date())
            let moving_startStr = formatter.string(from: moving_start ?? Date())
            let moving_endStr = formatter.string(from: moving_end ?? Date())
            cell.lbl_TenancyStartTitle.text = "Work Start"
            cell.lbl_TenancyEndTitle.text = "Work End"
            
            cell.lbl_TicketNo.text = info.ticket
            cell.lbl_Status.text = info.status == 0 ? "New" :
                info.status == 1 ? "Cancelled" :
                info.status == 2 ? "In Progress" :
                info.status == 3 ? "Approved" :
                info.status == 4 ? "Rejected" :
                info.status == 5 ? "Payment Pending" :
                info.status == 6 ? "Refunded" : ""
            cell.lbl_SubmittedDate.text = moving_dateStr
            cell.lbl_TenancyStart.text = moving_startStr
            cell.lbl_TenancyEnd.text =  moving_endStr
        }
        else if formType == .vehicleReg{
            cell.lbl_FormType.text = "Registration of Vehicle IU for Resident"
            cell.btn_Payment.isHidden = true
            cell.btn_Inspection.isHidden = true
            
            let moving_date = formatter.date(from: info.created_at)
            let moving_start = formatter.date(from: info.tenancy_start)
            let moving_end = formatter.date(from: info.tenancy_end)
            formatter.dateFormat = "dd/MM/yy"
            
            let moving_dateStr = formatter.string(from: moving_date ?? Date())
            let moving_startStr = formatter.string(from: moving_start ?? Date())
            let moving_endStr = formatter.string(from: moving_end ?? Date())
            
            cell.lbl_TicketNo.text = info.ticket
            cell.lbl_Status.text = info.status == 0 ? "New" :
                info.status == 1 ? "Cancelled" :
                info.status == 2 ? "In Progress" :
                info.status == 3 ? "Approved" :
                info.status == 4 ? "Rejected" :
                info.status == 5 ? "Payment Pending" :
                info.status == 6 ? "Refunded" : ""
            cell.lbl_SubmittedDate.text = moving_dateStr
            cell.lbl_TenancyStart.text = info.tenancy_start == "" ? "-" : moving_startStr
            cell.lbl_TenancyEnd.text =  info.tenancy_start == "" ? "-" : moving_endStr
            cell.lbl_TenancyStartTitle.text = "Tenancy Start"
            cell.lbl_TenancyEndTitle.text = "Tenancy End"
        }
        else if formType == .doorAccess {
            cell.lbl_FormType.text = "Resident Access Card & Main Door Access"
            cell.btn_Payment.isHidden = false
         //   cell.btn_Inspection.isHidden = false
            
            let moving_date = formatter.date(from: info.created_at)
            let moving_start = formatter.date(from: info.tenancy_start)
            let moving_end = formatter.date(from: info.tenancy_end)
            formatter.dateFormat = "dd/MM/yy"
            
            let moving_dateStr = formatter.string(from: moving_date ?? Date())
            let moving_startStr = formatter.string(from: moving_start ?? Date())
            let moving_endStr = formatter.string(from: moving_end ?? Date())
            
            cell.lbl_TicketNo.text = info.ticket
            cell.lbl_Status.text = info.status == 0 ? "New" :
                info.status == 1 ? "Cancelled" :
                info.status == 2 ? "In Progress" :
                info.status == 3 ? "Approved" :
                info.status == 4 ? "Rejected" :
                info.status == 5 ? "Payment Pending" :
                info.status == 6 ? "Refunded" : ""
            cell.lbl_SubmittedDate.text = moving_dateStr
            cell.lbl_TenancyStart.text = info.tenancy_start == "" ? "-" : moving_startStr
            cell.lbl_TenancyEnd.text = info.tenancy_end == "" ? "-" :moving_endStr
            cell.lbl_TenancyStartTitle.text = "Tenancy Start"
            cell.lbl_TenancyEndTitle.text = "Tenancy End"
        }
        else if formType == .updateAddress{
            cell.lbl_FormType.text = "Update of Mailing Address"
            cell.btn_Payment.isHidden = true
            cell.btn_Inspection.isHidden = true
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            let moving_date = formatter.date(from: info.created_at)
            let moving_start = formatter.date(from: info.created_at)// formatter.date(from: info.submission.date_of_sign)
            let moving_end = formatter.date(from: info.created_at)//formatter.date(from: info.submission.date_of_sign)
            formatter.dateFormat = "dd/MM/yy"
            
            let moving_dateStr = formatter.string(from: moving_date ?? Date())
            let moving_startStr = formatter.string(from: moving_start ?? Date())
            let moving_endStr = formatter.string(from: moving_end ?? Date())
            
            for vw in cell.arrTenancyViews{
                vw.isHidden = true
            }
            cell.topspace.constant = 16
            cell.lbl_TicketNo.text = info.ticket
            cell.lbl_Status.text = info.status == 0 ? "New" :
                info.status == 1 ? "Cancelled" :
                info.status == 2 ? "In Progress" :
                info.status == 3 ? "Approved" :
                info.status == 4 ? "Rejected" :
                info.status == 5 ? "Payment Pending" :
                info.status == 6 ? "Refunded" : ""
            cell.lbl_SubmittedDate.text = moving_dateStr
            cell.lbl_TenancyStart.text = moving_dateStr
            cell.lbl_TenancyEnd.text = moving_dateStr
        }
        else if formType == .updateParticulars{
            cell.lbl_FormType.text = "Update of Particulars"
            cell.btn_Payment.isHidden = true
            cell.btn_Inspection.isHidden = true
//            for vw in cell.arrTenancyViews{
//                vw.isHidden = true
//            }
           // cell.topspace.constant = 16
            
            let moving_start = formatter.date(from: info.tenancy_start)
            let moving_end = formatter.date(from: info.tenancy_end)
            
            
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            let moving_date = formatter.date(from: info.created_at)
            formatter.dateFormat = "dd/MM/yy"
            
            let moving_dateStr = formatter.string(from: moving_date ?? Date())
            let moving_startStr = formatter.string(from: moving_start ?? Date())
            let moving_endStr = formatter.string(from: moving_end ?? Date())
            
            cell.lbl_TicketNo.text = info.ticket
            cell.lbl_Status.text = info.status == 0 ? "New" :
                info.status == 1 ? "Cancelled" :
                info.status == 2 ? "In Progress" :
                info.status == 3 ? "Approved" :
                info.status == 4 ? "Rejected" :
                info.status == 5 ? "Payment Pending" :
                info.status == 6 ? "Refunded" : ""
            cell.lbl_SubmittedDate.text = moving_dateStr
            cell.lbl_TenancyStart.text = moving_startStr
            cell.lbl_TenancyEnd.text = moving_endStr

        }
        
        
        
        return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let info = arr_EFormSummary[indexPath.row]
        let formType = self.getFormType(formId: info.form_type)
       
        return formType == .updateAddress ? 220 : 280
    }
    func getFormType(formId: Int) -> eFormCategory {
        switch formId {
        case 40:
            return .moveInOut
        case 41:
            return .renovation
        case 42:
            return .doorAccess
        case 43:
            return .vehicleReg
        case 44:
            return .updateAddress
        case 45:
            return .updateParticulars
        default:
            break
        }
        return .moveInOut
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        let info = arr_EFormSummary[(sender! as UITapGestureRecognizer).view!.tag]
        let formType = self.getFormType(formId: info.form_type)
        if formType == .moveInOut {
            (self.parentVc as! EFormSummaryTableViewController).getMoveIODetail(id: info.id, isForPayment: false, formType: formType)
        }
        else  if formType == .renovation {
            (self.parentVc as! EFormSummaryTableViewController).getRenovationDetail(id: info.id, isForPayment: false, formType: formType)
        }
        else if formType == .doorAccess{
            (self.parentVc as! EFormSummaryTableViewController).getDoorAccessDetail(id: info.id, isForPayment: false, formType: formType)
        }
        else if formType == .updateAddress{
            (self.parentVc as! EFormSummaryTableViewController).getUpdateAddressDetail(id: info.id, formType: formType)
        }
        else if formType == .updateParticulars{
            (self.parentVc as! EFormSummaryTableViewController).getParticularsDetail(id: info.id, formType: formType)
        }
        else if formType == .vehicleReg{
            (self.parentVc as! EFormSummaryTableViewController).getVehicleRegDetail(id: info.id, formType: formType)
        }
      /*  if formType == .moveInOut {
            
            let moveIODetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "MoveIODetailsTableViewController") as! MoveIODetailsTableViewController
            moveIODetailsTVC.moveInOutData = arr_MoveInOut[(sender! as UITapGestureRecognizer).view!.tag]
            self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
           
        }
        else  if formType == .renovation {
            
            let renovationDetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "RenovationDetailsTableViewController") as! RenovationDetailsTableViewController
            renovationDetailsTVC.renovationData = arr_Renovation[(sender! as UITapGestureRecognizer).view!.tag]
            self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
           
        }
        else  if formType == .doorAccess {
            
            let renovationDetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "DoorAccessDetailsTableViewController") as! DoorAccessDetailsTableViewController
            renovationDetailsTVC.doorAccessData = arr_DoorAccess[(sender! as UITapGestureRecognizer).view!.tag]
            self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
           
        }
        else  if formType == .vehicleReg {
            
            let renovationDetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "VehicleRegDetailsTableViewController") as! VehicleRegDetailsTableViewController
            renovationDetailsTVC.vehicleRegData = arr_VehicleReg[(sender! as UITapGestureRecognizer).view!.tag]
            self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
           
        }
        else  if formType == .updateAddress {
            
            let renovationDetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "UpdateAddressTableViewController") as! UpdateAddressTableViewController
            renovationDetailsTVC.updateAddressData = arr_UpdateAddress[(sender! as UITapGestureRecognizer).view!.tag]
            self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
           
        }
        else  if formType == .updateParticulars {
            
            let renovationDetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "UpdateParticularsTableViewController") as! UpdateParticularsTableViewController
            renovationDetailsTVC.updateParticularsData = arr_UpdateParticulars[(sender! as UITapGestureRecognizer).view!.tag]
            self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
           
        }
        */
    }
    @IBAction func actionInspection(_ sender:UIButton){
      /*  if formType == .moveInOut {
            
            let moveIODetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "MoveIOInspectionTableViewController") as! MoveIOInspectionTableViewController
            moveIODetailsTVC.moveInOutData = arr_MoveInOut[sender.tag]
            moveIODetailsTVC.formType = .moveInOut
            self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
           
        }
        else  if formType == .renovation {
            
            let moveIODetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "MoveIOInspectionTableViewController") as! MoveIOInspectionTableViewController
            moveIODetailsTVC.renovationData = arr_Renovation[sender.tag]
            moveIODetailsTVC.formType = .renovation
            self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
           
        }
        else  if formType == .doorAccess {
            
            let moveIODetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "DoorAccessAcknowledgementTableViewController") as! DoorAccessAcknowledgementTableViewController
            moveIODetailsTVC.doorAccessData = arr_DoorAccess[sender.tag]
            self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
           
        }*/
       
    }
    @IBAction func actionPayment(_ sender:UIButton){
        let info = arr_EFormSummary[sender.tag]
        let formType = self.getFormType(formId: info.form_type)
        if formType == .moveInOut {
            (self.parentVc as! EFormSummaryTableViewController).getMoveIODetail(id: info.id, isForPayment: true, formType: formType)
        }
        else if formType == .renovation{
            (self.parentVc as! EFormSummaryTableViewController).getRenovationDetail(id: info.id, isForPayment: true, formType: formType)
        }
        else if formType == .doorAccess{
            (self.parentVc as! EFormSummaryTableViewController).getDoorAccessDetail(id: info.id, isForPayment: true, formType: formType)
        }
      /*  if formType == .moveInOut {
           // let moveInOutData =  arr_MoveInOut[sender.tag]
            if moveInOutData.payment != nil{
            if moveInOutData.payment.cheque_amount != "" || moveInOutData.payment.bt_amount_received != "" || moveInOutData.payment.cash_amount_received != ""{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.moveInOut = moveInOutData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            else{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
             //   paymentTVC.moveInOut = moveInOutData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            }
            else{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.moveInOut = moveInOutData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            
            
        }
        else if formType == .renovation {
            let renovationData =  arr_Renovation[sender.tag]
            if renovationData.payment != nil{
            if renovationData.payment.cheque_amount != "" || renovationData.payment.bt_amount_received != "" || renovationData.payment.cash_amount_received != ""{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.renovation = renovationData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            else{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.renovation = renovationData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            }
            else{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.renovation = renovationData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
        }
        else if formType == .doorAccess {
            let doorAccessData =  arr_DoorAccess[sender.tag]
            if  doorAccessData.payment != nil{
            if doorAccessData.payment.cheque_amount != "" || doorAccessData.payment.bt_amount_received != "" || doorAccessData.payment.cash_amount_received != ""{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.doorAccess = doorAccessData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            else{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.doorAccess = doorAccessData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            }
            else{
                let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
                paymentTVC.eFormDetail = self.eFormDetail
                paymentTVC.doorAccess = doorAccessData
                self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
            }
            
        }*/
        /*
        
        
        if self.eFormDetail.payment_info.cheque_payable_to != "" || self.eFormDetail.payment_info.cash_payment_info != "" || eFormDetail.payment_info.account_holder_name != ""{
            let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentAcknowledgementTableViewController") as! PaymentAcknowledgementTableViewController
            paymentTVC.eFormDetail = self.eFormDetail
            if formType == .moveInOut {
                paymentTVC.moveInOut = arr_MoveInOut[sender.tag]
            }
            else if formType == .renovation {
                paymentTVC.renovation = arr_Renovation[sender.tag]
            }
          
            else if formType == .doorAccess {
                paymentTVC.doorAccess = arr_DoorAccess[sender.tag]
            }
            self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
           
        }
        else{
            let paymentTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "PaymentInfoTableViewController") as! PaymentInfoTableViewController
            paymentTVC.eFormDetail = self.eFormDetail
            if formType == .moveInOut {
                paymentTVC.moveInOut = arr_MoveInOut[sender.tag]
            }
            else if formType == .renovation {
                paymentTVC.renovation = arr_Renovation[sender.tag]
            }
            else if formType == .updateAddress {
                paymentTVC.updateAddress = arr_UpdateAddress[sender.tag]
            }
            else if formType == .updateParticulars {
                paymentTVC.updateParticulars = arr_UpdateParticulars[sender.tag]
            }
            else if formType == .vehicleReg {
                paymentTVC.vehicleReg = arr_VehicleReg[sender.tag]
            }
            else if formType == .doorAccess {
                paymentTVC.doorAccess = arr_DoorAccess[sender.tag]
            }
            self.parentVc.navigationController?.pushViewController(paymentTVC, animated: true)
           
        }
        
        */
        
        
      /*  if formType == .moveInOut {
            
            let moveIODetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "EFormPaymentTableViewController") as! EFormPaymentTableViewController
            moveIODetailsTVC.moveInOutData = arr_MoveInOut[sender.tag]
            moveIODetailsTVC.formType = .moveInOut
            self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
           
        }
        else  if formType == .renovation {
            
            let renovationDetailsTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "EFormPaymentTableViewController") as! EFormPaymentTableViewController
            renovationDetailsTVC.renovationData = arr_Renovation[sender.tag]
            renovationDetailsTVC.formType = .renovation
            self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
           
        }
        else  if formType == .doorAccess {
            
            let doorAccessTVC = self.parentVc.storyboard?.instantiateViewController(identifier: "DoorAccessPaymentTableViewController") as! DoorAccessPaymentTableViewController
            doorAccessTVC.doorAccessData = arr_DoorAccess[sender.tag]
            self.parentVc.navigationController?.pushViewController(doorAccessTVC, animated: true)
           
        }*/
    }
    @IBAction func actionEdit(_ sender:UIButton){
     
        let info = arr_EFormSummary[sender.tag]
        let formType = self.getFormType(formId: info.form_type)
        if formType == .moveInOut {
            (self.parentVc as! EFormSummaryTableViewController).getMoveIODetail(id: info.id, isForPayment: false, formType: formType)
        }
        else  if formType == .renovation {
            (self.parentVc as! EFormSummaryTableViewController).getRenovationDetail(id: info.id, isForPayment: false, formType: formType)
        }
        else if formType == .doorAccess{
            (self.parentVc as! EFormSummaryTableViewController).getDoorAccessDetail(id: info.id, isForPayment: false, formType: formType)
        }
        else if formType == .updateAddress{
            (self.parentVc as! EFormSummaryTableViewController).getUpdateAddressDetail(id: info.id, formType: formType)
        }
        else if formType == .updateParticulars{
            (self.parentVc as! EFormSummaryTableViewController).getParticularsDetail(id: info.id, formType: formType)
        }
        else if formType == .vehicleReg{
            (self.parentVc as! EFormSummaryTableViewController).getVehicleRegDetail(id: info.id, formType: formType)
        }
    }
}
extension EFormSummaryTableViewController: PopUpMenuDelegate{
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
             
            self.actionLogout(sender )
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
extension EFormSummaryTableViewController: MenuViewDelegate{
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


   
   



extension EFormSummaryTableViewController: UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.backgroundColor = textField.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
        self.searchEForms()
    }
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.backgroundColor = .white
       
    }
    
//    func textFieldDidEndEditing(_ textField: UITextField) {
//
//            self.searchEForms()
//
//    }
}

