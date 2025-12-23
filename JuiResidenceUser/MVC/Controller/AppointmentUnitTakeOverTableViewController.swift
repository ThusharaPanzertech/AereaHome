//
//  AppointmentUnitTakeOverTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 02/08/21.
//

import UIKit
import DropDown
class AppointmentUnitTakeOverTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    //Outlets
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_Info: UILabel!
    @IBOutlet weak var lbl_Info1: UILabel!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
    @IBOutlet weak var view_Available: UIView!
    
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_MsgTitle: UILabel!
    @IBOutlet weak var txt_NewDate: UITextField!
    @IBOutlet weak var txt_NewTime: UITextField!
    @IBOutlet weak var txt_Person1: UITextField!
    @IBOutlet weak var txt_Person2: UITextField!
    @IBOutlet weak var collection_TimeSlot: UICollectionView!
    @IBOutlet weak var ht_CollectionView: NSLayoutConstraint!
    @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet var arr_ViewFields:[UIView]!
    @IBOutlet weak var lbl_MsgDesc: UILabel!
    var isToShowSucces = false
    let alertView: AlertView = AlertView.getInstance
    var inspectionDoneSeparately = false
    var blockOutDates =  [String]()//UserInfoModalBase.currentUser?.data.property.id
    var heightSet = false
    var tableHeight: CGFloat = 0
    var appointment:  Appointment!
    var array_Time = [String]()
    var defect_Id : Int!
        //["9:00 AM", "9:30 AM","10:00 AM","10:30 AM","11:00 AM","11:30 AM","12:00 PM","12:30 PM","1:00 PM","1:30 PM","2:00 PM","2:30 PM","3:00 PM","3:30 PM","4:00 PM","4:30 PM","5:00 PM","5:30 PM","6:00 PM"]
    var array_TakenSlots = [String]()//["2:00 PM", "4:30 PM"]
    var selected_Time = ""
    @IBOutlet var arr_ViewsToHide: [UIView]!
    override func viewDidLoad() {
        super.viewDidLoad()
      //  lbl_Info.text = "Please provide the last 4 characters of the \nNRIC or FIN of the person(s) attending the appointment."
     //   lbl_Info1.text = "(Example: If your NRIC is S1234567A, the last \n4 characters will be 567A)."
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
        if self.appointment == .unitTakeOver{
            blockOutDates = UserInfoModalBase.currentUser?.data.property.takeover_blockout_days.components(separatedBy: ",") ?? []
        }
        else{
            blockOutDates = UserInfoModalBase.currentUser?.data.property.inspection_blockout_days.components(separatedBy: ",") ?? []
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
//        let msg = IS_IPAD ? "Are you sure you want to unblock \(name)?" : "Are you sure you want to\n unblock \(name)?"
//        let msg1 = IS_IPAD ? "Are you sure you want to unblock \(name)?" : "Are you sure you want to\n unblock \(name)?"
        if IS_IPAD{
            self.lbl_MsgTitle.text = self.appointment == .unitTakeOver ? "Key Collection Booking confirmed" : 
            self.appointment == .jointInspection ? "Defect Inspection Booking confirmed" :
            "Final Inspection Booking confirmed"
            self.lbl_Title.text = self.appointment == .unitTakeOver ? "Book Appointment for Key Collection" :
            self.appointment == .jointInspection ? "Book Appointment for Defect Inspection" :
            "Book Appointment for Final Inspection"
        }
        else{
            self.lbl_MsgTitle.text = self.appointment == .unitTakeOver ? "Key Collection\nBooking confirmed" : 
            self.appointment == .jointInspection ?  "Defect Inspection\nBooking confirmed" :  "Final Inspection\nBooking confirmed"
            
            self.lbl_Title.text = self.appointment == .unitTakeOver ? "Book Appointment for\nKey Collection" :
            self.appointment == .jointInspection ? "Book Appointment for\nDefect Inspection" :
            "Book Appointment for\nFinal Inspection"
        }
        let profilePic = UserInfoModalBase.currentUser?.data.moreInfo.profile_picture ?? ""
        if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
          //  self.imgView_Profile.af_setImage(withURL: url1)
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
       // self.array_Time = appointment == .unitTakeOver ? UserInfoModalBase.currentUser!.data.property.takeover_timing.components(separatedBy: ",") : UserInfoModalBase.currentUser!.data.property.inspection_timing.components(separatedBy: ",")
            
        collection_TimeSlot.dataSource = self
        collection_TimeSlot.delegate = self
        view_Available.layer.borderColor = UIColor.lightGray.cgColor
        view_Available.layer.borderWidth = 1.0
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 15
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width - 120)/CGFloat(3.0)
        let size = CGSize(width: cellWidth, height: 40)
        layout.itemSize = size
        collection_TimeSlot.collectionViewLayout = layout
    
        self.collection_TimeSlot.reloadData()
        for vw in arr_ViewFields{
            vw.layer.cornerRadius = 21.0
            vw.layer.masksToBounds = true
            (vw as! UITextField).attributedPlaceholder = NSAttributedString(string:  (vw as! UITextField).placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
        
        }
        self.showDatePicker()
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
       /* txt_NewDate.layer.borderColor = UIColor.lightGray.cgColor
        txt_NewDate.layer.borderWidth = 1.0
        txt_NewTime.layer.borderColor = UIColor.lightGray.cgColor
        txt_NewTime.layer.borderWidth = 1.0*/
        for vw in   arr_ViewsToHide{
            vw.isHidden = true
        }
        }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.tableHeight = self.collection_TimeSlot.contentSize.height + 50
        print(self.tableHeight)
        if self.tableHeight > 0 && heightSet == false{
        DispatchQueue.main.async {
            self.collection_TimeSlot.reloadData()
            self.tableView.reloadData()
            self.heightSet = true
        }
       }
        view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
            view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
       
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
//    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        if indexPath.row == 1{
//            return tableHeight > 0 ?  tableHeight + 860 :  super.tableView(tableView, heightForRowAt: indexPath)
//        }
//        else if indexPath.row == 2{
//            return 0
//        }
//        return super.tableView(tableView, heightForRowAt: indexPath)
//    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            return self.isToShowSucces == true ? 0 : tableHeight > 0 ?  tableHeight + 860 :  super.tableView(tableView, heightForRowAt: indexPath)
        }
        else  if indexPath.row == 2{
            return self.isToShowSucces == false ? 0 : kScreenSize.height - 210
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    override func getBackgroundImageName() -> String {
        var imgdefault = ""
        if appointment == .unitTakeOver{
            imgdefault =  UserInfoModalBase.currentUser?.data.property.takeover_bg ?? ""
        }
        else{
            imgdefault = UserInfoModalBase.currentUser?.data.property.inspection_bg ?? ""
        }
        return imgdefault
    }
    func showDatePicker(){
      //Formate Date
       datePicker.datePickerMode = .date
        
        // Get right now as it's `DateComponents`.
        let now = Calendar.current.dateComponents(in: .current, from: Date())

        // Create the start of the day in `DateComponents` by leaving off the time.
        let today = DateComponents(year: now.year, month: now.month, day: now.day)
        let dateToday = Calendar.current.date(from: today)!
        print(dateToday.timeIntervalSince1970)

        let calendarAvailability_KeyCollection = UserInfoModalBase.currentUser?.data.property.takeover_availability_start ?? 2
        let calendarAvailability_Inspection = UserInfoModalBase.currentUser?.data.property.inspection_availability_start ?? 2
        let aheadBy = self.appointment == .unitTakeOver ? calendarAvailability_KeyCollection : calendarAvailability_Inspection
        let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + aheadBy)
        let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
        
        datePicker.minimumDate = date_twodaysAhead
        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
         let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

        toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)

   // add toolbar to textField
        txt_NewDate.inputAccessoryView = toolbar
    // add datepicker to textField
        txt_NewDate.inputView = datePicker

      }
    @objc func donedatePicker(){
        txt_NewDate.backgroundColor = .white
        txt_NewTime.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
            let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
            txt_NewDate.text = formatter.string(from: datePicker.date)
            self.view.endEditing(true)
        txt_NewTime.text = ""
        self.selected_Time = ""
        
        
        formatter.dateFormat = "yyyy-MM-dd"
        let selectedDate = formatter.string(from: datePicker.date)
        let title = self.appointment == .unitTakeOver ? "Key Collection" :
        self.appointment == .jointInspection ? "Defect Inspection" :
        "Final Inspection"
        if blockOutDates.contains(selectedDate){
            self.displayErrorAlert(alertStr: "\(title) not available for the selected date", title: "Oops")
            DispatchQueue.main.async {
               
            self.array_Time = []
            self.collection_TimeSlot.reloadData()
                self.tableView.reloadData()
                self.heightSet = false
          
            }
        }
        else{
        checkAppointmentTimeSlots()
        }
        
    }

    @objc func cancelDatePicker(){
       self.view.endEditing(true)
        txt_NewDate.backgroundColor = txt_NewDate.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0) : .white
       // txt_NewTime.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
     }
    //MARK:   UIButton Action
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
    @IBAction func actionViewBookings(_ sender: UIButton){
        if self.appointment == .finalInspection{
            var controller: UIViewController!
            for cntroller in self.navigationController!.viewControllers as Array {
                if cntroller.isKind(of: DefectsSummaryTableViewController.self) {
                    controller = cntroller
                    break
                }
            }
            if controller != nil{
                self.navigationController!.popToViewController(controller, animated: true)
            }
            else{
                let inboxTVC = kStoryBoardMain.instantiateViewController(identifier: "DefectsSummaryTableViewController") as! DefectsSummaryTableViewController
                self.navigationController?.pushViewController(inboxTVC, animated: true)
            }
        }
        else{
            self.checkAppointmentStatus(type: self.appointment, inspectionDone: self.inspectionDoneSeparately)
        }
    }
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.view.endEditing(true)
        let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\n leave this page?\nYour changes would not\n be saved."
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Back", cancelTitle: "Yes")
        
    }
    @IBAction func actionSubmit(_ sender: UIDatePicker) {
        self.view.endEditing(true)
       // if txt_NewDate.text!.count > 0 && txt_NewTime.text!.count > 0  && txt_Person1.text!.count > 0{
        var isValid2 = true
        let isValid1 = self.validateNRIC(string: txt_Person1.text!).isValid
        if self.txt_Person2.text!.count > 0{
            isValid2 =  self.validateNRIC(string: txt_Person2.text!).isValid
        }
        if isValid1 == true && isValid2 == true{
//        guard txt_Person1.text!.count  > 0 else {
//            displayErrorAlert(alertStr: "Please enter the last 4 charecters of NRIC or FIN of Person 1", title: "")
//            return
//        }
       
       
           guard txt_NewDate.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter the appointment date", title: "")
                return
            }
            guard txt_NewTime.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter the appointment time", title: "")
                return
            }
            
        self.bookAppointment(type: self.appointment)
        }
        else if isValid1 == false{
            displayErrorAlert(alertStr: self.validateNRIC(string: txt_Person1.text!).errMessage, title: "")
        }
        else if isValid2 == false{
            displayErrorAlert(alertStr: self.validateNRIC(string: txt_Person2.text!).errMessage, title: "")
        }
 
          
            
/*    }
        else{
            displayErrorAlert(alertStr: "Please fill all the fields", title: "")
        }
        
             */
        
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
    @IBAction func dateChanged(_ sender: UIDatePicker) {
        
    }
    //MARK: ******  PARSING *********

    func bookAppointment(type: Appointment){
       ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
           
       
        let date = formatter.date(from:txt_NewDate.text!)
        formatter.dateFormat =  "yyyy-MM-dd"
        let apptDate = formatter.string(from: date ?? Date())
        let params = type == .jointInspection || type == .finalInspection ? ["def_id": self.defect_Id ?? 0, "user_id":userId,"appt_date": apptDate, "appt_time": txt_NewTime.text!, "nricid_1": txt_Person1.text!, "nricid_2": txt_Person2.text!] :
            ["user_id":userId,"appt_date": apptDate, "appt_time": txt_NewTime.text!, "nricid_1": txt_Person1.text!, "nricid_2": txt_Person2.text!]
        ApiService.book_Appointment(type: type,parameters: params, completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? BookAppointmentModalBase){
                    if response.response ==  true{
                        
                        if type == .jointInspection{
                            if self.inspectionDoneSeparately == false{
                            let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "Defects_ApptExistsTableViewController") as! Defects_ApptExistsTableViewController
                            appointmentTVC.isToShowSuccess = true
                            appointmentTVC.isFromSubmission = true
                            self.navigationController?.pushViewController(appointmentTVC, animated: true)
                            }
                            else{
                                self.isToShowSucces =  true
                                let formatter = DateFormatter()
                                formatter.locale = Locale(identifier: "en_US_POSIX")
                                formatter.dateFormat = "dd/MM/yy"
                                let date = formatter.date(from:self.txt_NewDate.text!)
                                let weekDay = date?.dayOfWeek()
                                formatter.dateFormat =  "dd MMM yyyy"
                                let apptDate = formatter.string(from: date ?? Date())
                                
                                
                                self.lbl_MsgDesc.text = "Your booking has been confirmed for \(weekDay ?? "") \(apptDate) at \(self.txt_NewTime.text!). We look forward to seeing you!"
                                //"Your booking has been confirmed for \(self.txt_NewDate.text!) at \(self.txt_NewTime.text!). We look forward to seeing you!"
                                DispatchQueue.main.async {
                                self.tableView.reloadData()
                                    let indexPath = NSIndexPath(row: 0, section: 0)
                                    self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                                }
//                                let alert = UIAlertController(title: "Booking done successfully", message: "", preferredStyle: UIAlertController.Style.alert)
//                                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
//                                    self.checkAppointmentStatus(type: .jointInspection, inspectionDone: true)
//                                }))
//
//                                self.present(alert, animated: true, completion: nil)
                                
                            }
                        }
                        else{
                            self.isToShowSucces =  true
                           
                            let formatter = DateFormatter()
                            formatter.locale = Locale(identifier: "en_US_POSIX")
                            formatter.dateFormat = "dd/MM/yy"
                            let date = formatter.date(from:self.txt_NewDate.text!)
                            let weekDay = date?.dayOfWeek()
                            formatter.dateFormat =  "dd MMM yyyy"
                            let apptDate = formatter.string(from: date ?? Date())
                            
                            
                            self.lbl_MsgDesc.text = "Your booking has been confirmed for \(weekDay ?? "") \(apptDate) at \(self.txt_NewTime.text!). We look forward to seeing you!"
                            DispatchQueue.main.async {
                            self.tableView.reloadData()
                                let indexPath = NSIndexPath(row: 0, section: 0)
                                self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                            }
                       /* let alert = UIAlertController(title: "Booking done successfully", message: "", preferredStyle: UIAlertController.Style.alert)
                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                            self.navigationController?.popViewController(animated: true)
                        }))
                        
                        self.present(alert, animated: true, completion: nil)*/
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
        })
    }
    
    func checkAppointmentTimeSlots(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        let date = formatter.date(from:txt_NewDate.text!)
        formatter.dateFormat =  "yyyy-MM-dd"
        let apptDate = formatter.string(from: date ?? Date())
        ApiService.check_AppointmentTimeSlots(type: self.appointment,parameters: ["date": apptDate, "property": propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AppointmentTimeSlotModalBase){
                    if response.response ==  true{
                        var array = [String]()
                        var arrayTaken = [String]()
                        for obj in response.data{
                            array.append(obj.time)
                            if obj.count != 0{
                                arrayTaken.append(obj.time)
                            }
                        }
                        self.array_Time = array
                        self.array_TakenSlots = arrayTaken
                        DispatchQueue.main.async {
                            self.collection_TimeSlot.reloadData()
                            self.tableView.reloadData()
                            self.heightSet = false
                            if self.array_Time.count == 0{
                                for vw in   self.arr_ViewsToHide{
                                    vw.isHidden = true
                                }
                            }
                            else{
                                for vw in   self.arr_ViewsToHide{
                                    vw.isHidden = false
                                }
                            }
                        }
                    }
                    else{
                        DispatchQueue.main.async {
                           
                        self.array_Time = []
                        self.collection_TimeSlot.reloadData()
                            self.tableView.reloadData()
                            self.heightSet = false
                        self.displayErrorAlert(alertStr: "\(response.message)", title: "Oops")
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
        //    UserDefaults.standard.removeObject(forKey: "AccessToken")
         //   UserDefaults.standard.set(nil, forKey: kUserDetails)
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
        if self.appointment == .jointInspection{
            self.checkAppointmentStatus(type: .unitTakeOver, inspectionDone: false)
        }
        else{
             
        }
    }
    @IBAction func actionDefectList(_ sender: UIButton){
        let defectListTVC = kStoryBoardMain.instantiateViewController(identifier: "DefectsSummaryTableViewController") as! DefectsSummaryTableViewController
        self.navigationController?.pushViewController(defectListTVC, animated: true)
   
    }
    @IBAction func actionAppointmentJointInspection(_ sender: UIButton){
        if self.appointment == .unitTakeOver{
            self.checkAppointmentStatus(type: .jointInspection, inspectionDone: false)
        }
        else{
             
        }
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
    func checkAppointmentStatus(type: Appointment, inspectionDone: Bool){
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
                        if inspectionDone == true{
                            appointmentTVC.inspectionDone = true
                        }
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
extension AppointmentUnitTakeOverTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return array_Time.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "timeslotCell", for: indexPath) as! TimeSlotCollectionViewCell
        let time = self.array_Time[indexPath.item]
        cell.lbl_Time.text = time
        cell.view_Outer.layer.cornerRadius = 10.0
        cell.view_Outer.layer.masksToBounds = true
        cell.view_Outer.backgroundColor = array_TakenSlots.contains(time) ? UIColor(red: 153/255, green: 153/255, blue: 153/255, alpha: 1.0) : UIColor.white
        if time == selected_Time{
            cell.view_Outer.layer.borderColor = UIColor.black.cgColor
            cell.view_Outer.layer.borderWidth = 2.0
            cell.lbl_Time.font = UIFont(name: "Lato-Bold", size: 13)
        }
        else{
            cell.view_Outer.layer.borderColor = UIColor.black.cgColor
            cell.view_Outer.layer.borderWidth = 0.0
            cell.lbl_Time.font = UIFont(name: "Lato-Regular", size: 13)
        }
        cell.view_Outer.tag = indexPath.item
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        return cell
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        self.view.endEditing(true)
        let time = array_Time[(sender! as UITapGestureRecognizer).view!.tag]
            if array_TakenSlots.contains(time){
            
            }
            else if time == selected_Time{
                selected_Time = ""
                self.collection_TimeSlot.reloadData()
            }
            else{
                selected_Time = time
                self.txt_NewTime.text = time
                self.collection_TimeSlot.reloadData()
                txt_NewTime.backgroundColor = UIColor.white
            }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
}
    
extension AppointmentUnitTakeOverTableViewController: UITextFieldDelegate{
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
         if  textField == txt_NewDate{
            self.datePicker.datePickerMode = .date
        }
        textField.backgroundColor = .white
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
       
        let maxLength = 4
        let currentString: NSString = (textField.text ?? "") as NSString
        let newString: NSString =
            currentString.replacingCharacters(in: range, with: string) as NSString
        return newString.length <= maxLength
        

        
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.backgroundColor = textField.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
    }
}
extension AppointmentUnitTakeOverTableViewController: PopUpMenuDelegate{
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
extension AppointmentUnitTakeOverTableViewController: MenuViewDelegate{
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
extension AppointmentUnitTakeOverTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
