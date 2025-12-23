//
//  FacilityBookingTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 02/08/21.
//

import UIKit
import DropDown
import OmiseSDK

protocol CardSelectedDelegate{
    func cardSelected(selectedCard: OmiseCardInfo)
}

protocol WebNavigationDelegate{
    func showSuccess()
}


class FacilityBookingTableViewController: BaseTableViewController {
    
    
    var array_Time = [String]()
        //["9:00 AM - 9:30 AM","10:00 AM - 10:30 AM","11:00 AM - 11:30 AM","12:00 PM - 12:30 PM","1:00 PM - 1:30 PM","2:00 PM - 2:30 PM","3:00 PM - 3:30 PM","4:00 PM - 4:30 PM","5:00 PM - 5:30 PM","6:00 PM - 6:30 PM"]
    var array_TakenSlots = [String]()//["2:00 PM - 2:30 PM", "6:00 PM - 6:30 PM"]
    var selected_Time = ""
    var selected_FacilityType = ""
    var nextbookingavailable = 0
    var isCardAdded = false

    var countDown = 900
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let paymentConsent: FacilityPaymentConsenntView = FacilityPaymentConsenntView.getConsentInstance
    //Outlets
    @IBOutlet weak var txt_Facility: UITextField!
    @IBOutlet weak var txt_Date: UITextField!
    @IBOutlet weak var txt_Time: UITextField!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Facility: UIImageView!
    @IBOutlet weak var imgView_Facility1: UIImageView!
    @IBOutlet weak var collection_TimeSlot: UICollectionView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var lbl_Notes: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var lbl_Timer: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var datePicker:  UIDatePicker!
    @IBOutlet weak var lbl_MsgTitle: UILabel!
    @IBOutlet weak var lbl_MsgDesc: UILabel!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
    @IBOutlet weak var view_Available: UIView!
    @IBOutlet var arr_ViewsBg: [UIView]!
    @IBOutlet var arr_ViewFields: [UIView]!
    @IBOutlet var arr_Textfields: [UITextField]!
    
    @IBOutlet weak var lbl_Facility: UILabel!
    @IBOutlet weak var lbl_BookingDate: UILabel!
    @IBOutlet weak var lbl_BookingTime: UILabel!
    @IBOutlet weak var lbl_Fee: UILabel!
    @IBOutlet weak var lbl_Deposit: UILabel!
    @IBOutlet weak var lbl_CardNo: UILabel!
    @IBOutlet weak var img_CardType: UIImageView!
    @IBOutlet weak var btn_AddCard: UIButton!
    @IBOutlet weak var btn_ChangeCard: UIButton!
    var countdountTimer = Timer()
    var array_OmiseCards = [OmiseCardInfo]()
    var defaultOmiseCard: OmiseCardInfo!
    var selectedOmiseCard: OmiseCardInfo!
    
    var array_RecentBookings = [FacilityListModal]()
    var array_FacilityTypes = [FacilityTypeModal]()
    var selected_Facility : FacilityTypeModal!
    var dict_FacilityOptions: NSDictionary!
    var array_Facilities = [String]()
    var heightSet = false
    var tableHeight: CGFloat = 0
    var isbookingAllowed = true
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    var isToShowSucces = false
    var isToShowConfirmation = false
    
    var minDate = Date()
    var maxDate = Date()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_Notes.text = ""
        OMISE_PUBLIC_KEY = UserInfoModalBase.currentUser?.data.OPN_PKEY ?? "pkey_test_5tu0ppmlg1eux07cc2a"
       // print( UserInfoModalBase.currentUser?.data.user.userinfo)
        if UserInfoModalBase.currentUser?.data.user.userinfo.opn_id == ""{
            self.createOPN_Customer()
        }
       
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
         self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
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
        
        btn_AddCard.layer.borderColor = themeColor.cgColor
        btn_AddCard.layer.borderWidth = 1.0
        btn_ChangeCard.layer.borderColor = themeColor.cgColor
        btn_ChangeCard.layer.borderWidth = 1.0
        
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
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        showDatePicker()
        collection_TimeSlot.dataSource = self
        collection_TimeSlot.delegate = self
        
        self.getFacilityType()
        
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 15
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width - 140)/CGFloat(3.0)
        let size = CGSize(width: cellWidth, height: 40)
        layout.itemSize = size
        collection_TimeSlot.collectionViewLayout = layout
    
        self.collection_TimeSlot.reloadData()
       
        for vw in arr_ViewFields{
            vw.layer.cornerRadius = 21.0
            vw.layer.masksToBounds = true
        }
        for vw in arr_ViewsBg{
            vw.layer.cornerRadius = 10.0
            vw.layer.masksToBounds = true
        }
        for txtField in arr_Textfields{
           
          //  txtField.textColor = textColor
            txtField.attributedPlaceholder = NSAttributedString(string: txtField.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
        }
        view_Available.layer.borderColor = UIColor.lightGray.cgColor
        view_Available.layer.borderWidth = 1.0
        
        
        
    }
    override func downloadImage(from url: URL) {
       // print("Download Started")
        getData(from: url) { data, response, error in
            guard let data = data, error == nil else { return }
            print(response?.suggestedFilename ?? url.lastPathComponent)
           // print("Download Finished")
            // always update the UI from the main thread
            DispatchQueue.main.async() { [weak self] in
                self?.imgView_Facility!.image = UIImage(data: data)
                self?.imgView_Facility1!.image = UIImage(data: data)
            }
        }
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        self.tableHeight = self.collection_TimeSlot.contentSize.height + 50
        if self.tableHeight > 0 && heightSet == false{
        DispatchQueue.main.async {
            self.collection_TimeSlot.reloadData()
            self.tableView.reloadData()
            self.heightSet = true
        }
       }
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.showBottomMenu()
        if self.isToShowConfirmation  == true{
            self.getOPN_Customer()
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
        
    }
  
   
    func reload(){
        lbl_Timer.text = "0 minute and 0 second"
        self.countdountTimer.invalidate()
        self.isToShowConfirmation = false
        array_Time = [String]()
         array_TakenSlots = [String]()//["2:00 PM - 2:30 PM", "6:00 PM - 6:30 PM"]
         selected_Time = ""
         selected_FacilityType = ""
         nextbookingavailable = 0
         isCardAdded = false
        
        txt_Facility.text = ""
        txt_Date.text = ""
        txt_Time.text = ""
        imgView_Facility.image = UIImage(named: "loader")
        imgView_Facility1.image =  UIImage(named: "loader")
        self.tableView.reloadData()
        self.collection_TimeSlot.reloadData()
    }
   func startTimer()
    {
        countDown = 900
        countdountTimer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector:#selector(self.countdown) , userInfo: nil, repeats: true)
        
    }
    @objc func countdown(){
        if(countDown > 0){
                let minutes = String(countDown / 60)
                let seconds = String(countDown % 60)
            let min = Int(minutes)! > 1 ? "minutes" : "minute"
            let sec = Int(seconds)! > 1 ? "seconds" : "second"
                lbl_Timer.text = "\(minutes) \(min) and " +  "\(seconds) \(sec)"
            countDown -= 1
            }
        else{
            DispatchQueue.main.async{
                self.reload()
                
                
                let alert = UIAlertController(title: "Oops", message: "Your payment process exceeded the time alloted. Please try making the booking again", preferredStyle: UIAlertController.Style.alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                    var controller: UIViewController!
                    for cntroller in self.navigationController!.viewControllers as Array {
                        if cntroller.isKind(of: FacilityBookingTableViewController.self) {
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
                }))
                
                self.present(alert, animated: true, completion: nil)
                
                
//                if let topController = UIApplication.topViewController() {
//
//                }
                
                
                
            }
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
    func showBottomMenu(){
        
         menu.delegate = self
        popUpMenu.delegate = self
        menu.showInView(self.view, title: "", message: "")
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
    }
    func closeMenu(){
        menu.removeView()
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            
            let count = self.array_Time.count
            let rowCount = count / 3 + count % 3
            
            let ht_Coll = CGFloat(40 * rowCount) + CGFloat(15 * (rowCount - 1))
            
            
            return self.isToShowSucces == true || self.isToShowConfirmation == true  ? 0 : 760 + ht_Coll
            //tableHeight > 0 ?  tableHeight + 900 :  super.tableView(tableView, heightForRowAt: indexPath)
        }
        else  if indexPath.row == 2{
            return self.isToShowConfirmation == false ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        }
        
        else  if indexPath.row == 3{
            return self.isToShowSucces == false ? 0 : kScreenSize.height - 210
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
   
    @IBAction func actionSelectDate(_ sender: UIButton){
        if self.selected_Facility == nil{
            self.displayToastMessage("Please select facilty")
        }
        else{
            self.closeMenu()
            let now = Calendar.current.dateComponents(in: .current, from: Date())
            
            // Create the start of the day in `DateComponents` by leaving off the time.
            let today = DateComponents(year: now.year, month: now.month, day: now.day)
            let dateToday = Calendar.current.date(from: today)!
            let daysAhead = self.selected_Facility == nil ? 0 : self.selected_Facility.calendar_availability_start
            let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + daysAhead)
            let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
            
            let selector = UIStoryboard(name: "WWCalendarTimeSelector", bundle: nil).instantiateInitialViewController() as! WWCalendarTimeSelector
            selector.delegate = self
            let blockoutdates = self.selected_Facility.blockout_days.components(separatedBy: ",")
            
            let range = WWCalendarTimeSelectorEnabledDateRange()
            range.setBlockoutDates(blockoutdates)
            range.setStartDate(self.minDate)
            range.setEndDate(self.maxDate)
            selector.optionRangeOfEnabledDates = range
            //selector.optionCurrentDate = self.minDate
            selector.optionButtonShowCancel = true
            //   selector.optionCurrentDateRange.setStartDate(self.minDate)
            //  selector.optionCurrentDateRange.setEndDate(self.maxDate)
            selector.optionSelectionType = WWCalendarTimeSelectorSelection.single
            selector.optionMultipleSelectionGrouping = .simple
            
            
            
            
            present(selector, animated: true, completion: nil)
            
           /* let selector = WWCalendarTimeSelector.instantiate()
                  selector.delegate = self
                  selector.optionTopPanelTitle = "Select Date"
                  
                  // 2. Create a specific start and end date for the range
                  let calendar = Calendar.current
                  var startDateComponents = DateComponents()
                  startDateComponents.year = 2025
                  startDateComponents.month = 12
                  startDateComponents.day = 5
                  let startDate = calendar.date(from: startDateComponents)!
                  
                  var endDateComponents = DateComponents()
                  endDateComponents.year = 2025
                  endDateComponents.month = 12
                  endDateComponents.day = 8
                  let endDate = calendar.date(from: endDateComponents)!

                  // 3. Instantiate and configure the enabled date range
                  let enabledRange = WWCalendarTimeSelectorEnabledDateRange()
                  enabledRange.setStartDate(startDate)
                  enabledRange.setEndDate(endDate)
                  
                  // 4. Assign the range to the selector's options
               selector.optionRangeOfEnabledDates = enabledRange

                  // Present the selector
                  self.present(selector, animated: true, completion: nil)
            */
        }
    }
    
    func showDatePicker(){
      //Formate Date
        datePicker.datePickerMode = .date
         // Get right now as it's `DateComponents`.
         let now = Calendar.current.dateComponents(in: .current, from: Date())

         // Create the start of the day in `DateComponents` by leaving off the time.
         let today = DateComponents(year: now.year, month: now.month, day: now.day)
         let dateToday = Calendar.current.date(from: today)!
         let daysAhead = self.selected_Facility == nil ? 0 : self.selected_Facility.calendar_availability_start
         let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + daysAhead)
         let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
         datePicker.minimumDate = date_twodaysAhead
        

//        //ToolBar
          let toolbar = UIToolbar();
          toolbar.sizeToFit()
          let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
         let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));

        toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)

   // add toolbar to textField
        txt_Date.inputAccessoryView = toolbar
    // add datepicker to textField
        txt_Date.inputView = datePicker

      }
    @objc func donedatePicker(){
        
            let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
        txt_Date.text = formatter.string(from: datePicker.date)
            self.view.endEditing(true)
        txt_Time.text = ""
        self.selected_Time = ""
        checkFacilityTimeSlots()
        
    }

    @objc func cancelDatePicker(){
       self.view.endEditing(true)
     }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.facilities_bg ?? ""
        return imgdefault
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
    @IBAction func actionSubmit(_ sender: UIDatePicker) {
        self.view.endEditing(true)
        guard txt_Facility.text!.count  > 0 else {
            displayErrorAlert(alertStr: "Please select the faclity type", title: "")
            return
        }
           guard txt_Date.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter the booking date", title: "")
                return
            }
            guard txt_Time.text!.count  > 0 else {
                displayErrorAlert(alertStr: "Please enter the booking time", title: "")
                return
            }
            
     //   self.bookFacility()
        if self.selected_Facility.next_booking_allowed == 1{
        //tt  
          //  self.bookFacility()
            // /*
          //  //tt** Payment feature shown
            
            if self.selected_Facility.payment_required == 2{
                self.bookFacility()
            }
            else{
                self.paymentConsent.delegate = self
                self.paymentConsent.showInView(self.view, cutOff: "\(self.selected_Facility.cut_of_days)", event: txt_Date.text!)
            }
         //   */
        }
        else{
            self.validateBooking()
        }
       // print(self.selected_Facility.next_booking_allowed)
        //self.validateBooking()
      /* let isValidBooking = validateRecentBooking()
        let next_booking_allowed = self.selected_Facility.next_booking_allowed
        let bookingOption = self.dict_FacilityOptions.value(forKey: "\(next_booking_allowed)") as? String ?? ""
        if !isValidBooking{
            if bookingOption == "month" || next_booking_allowed == 2{
               
                self.displayErrorAlert(alertStr: "There is already a booking for \(txt_Facility.text!). Each unit is entitled to one booking each month. As such, you are not able to make another booking for \(txt_Facility.text!).", title: "")
            }
            else{
            self.displayErrorAlert(alertStr: "There is already a booking of \(txt_Facility.text!). Each unit is entitled to one booking per \(nextbookingavailable) days. As such, you are not able to make another booking for \(txt_Facility.text!).", title: "")
            }
        }
        else{
            self.bookFacility()
        }
        */
    }
    func proceedToPayment(){
        self.isToShowConfirmation = true
        self.startTimer()
        if self.selected_Facility.cut_of_days != 0{
            self.lbl_Notes.text = "Please be informed that any cancellation donne less than \(self.selected_Facility.cut_of_days) days from booking date will be subjected to a cancellation fee of \(self.selected_Facility.cut_of_amount_percentage)% of the booking fee. For more information, please contact your property manager"
        }
        self.isToShowSucces = false
        self.lbl_Facility.text = self.txt_Facility.text!
        self.lbl_BookingDate.text = self.txt_Date.text!
        self.lbl_BookingTime.text = self.txt_Time.text!
        self.lbl_Deposit.text = "$\(self.selected_Facility.booking_deposit)"
        self.lbl_Fee.text = "$\(self.selected_Facility.booking_fee)"
        //                        self.llbl_Fee.text = self.txt_Facility.text!
        //                        self.llbl_Deposit.text = self.txt_Facility.text!
        DispatchQueue.main.async {
            self.tableView.reloadData()
            self.getOPN_Customer()
        }
        
        
        self.isToShowConfirmation = true
        self.startTimer()
        self.isToShowSucces = false
        self.lbl_Facility.text = self.txt_Facility.text!
        self.lbl_BookingDate.text = self.txt_Date.text!
        self.lbl_BookingTime.text = self.txt_Time.text!
        self.lbl_Deposit.text = "$\(self.selected_Facility.booking_deposit)"
        self.lbl_Fee.text = "$\(self.selected_Facility.booking_fee)"
        //                        self.llbl_Fee.text = self.txt_Facility.text!
        //                        self.llbl_Deposit.text = self.txt_Facility.text!
        DispatchQueue.main.async {
            self.tableView.reloadData()
            self.getOPN_Customer()
        }
    }
    func validateRecentBooking() -> Bool{
        var bookingAllowed = true
        let next_booking_allowed = self.selected_Facility.next_booking_allowed
        let bookingOption = self.dict_FacilityOptions.value(forKey: "\(next_booking_allowed)") as? String ?? ""
        if bookingOption == "none" || next_booking_allowed == 1{
            bookingAllowed = true
        }
        else if bookingOption == "month" || next_booking_allowed == 2{
            for booking in self.array_RecentBookings{
                if "\(booking.type_id)" == self.selected_FacilityType{
                    let formatter = DateFormatter()
                    formatter.locale = Locale(identifier: "en_US_POSIX")
                    formatter.dateFormat = "dd/MM/yy"
                    let bookingdate = formatter.date(from:txt_Date.text!) ?? Date()
                    formatter.dateFormat = "yyyy-MM-dd"
                    let bookeddate = formatter.date(from: booking.booking_date) ?? Date()
                    let calendar = Calendar.current
                    let components_bookingdate = calendar.dateComponents([.month], from: bookingdate)
                    let month_bookingdate = components_bookingdate.month
                    let components_bookeddate = calendar.dateComponents([.month], from: bookeddate)
                    let month_bookeddate = components_bookeddate.month
                    if month_bookingdate == month_bookeddate{
                        bookingAllowed =  false
                    }
                    break
                   
                    }
                }
            }
        else{
        for booking in self.array_RecentBookings{
            if "\(booking.type_id)" == self.selected_FacilityType{
                let formatter = DateFormatter()
                formatter.locale = Locale(identifier: "en_US_POSIX")
                formatter.dateFormat = "dd/MM/yy"
                let bookingdate = formatter.date(from:txt_Date.text!) ?? Date()
                
                
                formatter.dateFormat = "yyyy-MM-dd"
                let bookeddate = formatter.date(from: booking.booking_date) ?? Date()
                
                let diff = bookingdate.interval(ofComponent: .day, fromDate: bookeddate)
                if diff >=   self.selected_Facility!.next_booking_allowed_days{
                    bookingAllowed = true
                }
                else{
                    bookingAllowed = false
                }
                break
            }
        }
        }
        print(bookingAllowed)
        return bookingAllowed
    }
    @IBAction func actionBackPressed(_ sender: UIButton){
        self.view.endEditing(true)
        let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\n leave this page?\nYour changes would not\n be saved."
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Back", cancelTitle: "Yes")
        
    }
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionBookings(_ sender: UIButton){
        countdountTimer.invalidate()
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func actionFacilityType(_ sender: UIButton){
        self.view.endEditing(true)
        let dropDown_DefectType = DropDown()
        dropDown_DefectType.anchorView = sender // UIView or UIBarButtonItem
        dropDown_DefectType.dataSource = array_Facilities
        dropDown_DefectType.show()
        dropDown_DefectType.selectionAction = { [unowned self] (index: Int, item: String) in
        //sender.setTitle(item, for: .normal)
            txt_Facility.text = item
            txt_Date.text = ""
            txt_Time.text = ""
            self.selected_Time = ""
            txt_Facility.text = item
            array_Time.removeAll()
            let facility = self.array_FacilityTypes.first(where:{ $0.facility_type == item})
            
            
            
            
            
            if facility != nil{
                self.selected_Facility = facility
                DispatchQueue.main.async{
                    self.collection_TimeSlot.reloadData()
                    self.tableView.reloadData()
                    if let url1 = URL(string: "\(kImageFilePath)/" + facility!.facility_image) {
                        //  self.imgView_Profile.af_setImage(withURL: url1)
                        self.imgView_Facility.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)) { img in
                                if !(img is UIImage) && facility!.facility_image != ""{
                                   
                                    self.downloadImage(from: url1)
                                }
                            }
                    }
                    

                    
                    
                }
                
                
            self.selected_FacilityType = "\(facility!.id)"
                nextbookingavailable = facility!.next_booking_allowed_days
            
            
                let now = Calendar.current.dateComponents(in: .current, from: Date())

                // Create the start of the day in `DateComponents` by leaving off the time.
                let today = DateComponents(year: now.year, month: now.month, day: now.day)
                let dateToday = Calendar.current.date(from: today)!
                let daysAhead = self.selected_Facility == nil ? 0 : self.selected_Facility.calendar_availability_start
                let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + daysAhead)
                let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
                datePicker.minimumDate = date_twodaysAhead
               
            
                
                let next_booking_allowed = self.selected_Facility.next_booking_allowed
                let bookingOption = self.dict_FacilityOptions.value(forKey: "\(next_booking_allowed)") as? String ?? ""
                if bookingOption == "none" || next_booking_allowed == 1{
                    // Get right now as it's `DateComponents`.
                    let now = Calendar.current.dateComponents(in: .current, from: Date())

                    // Create the start of the day in `DateComponents` by leaving off the time.
                    let today = DateComponents(year: now.year, month: now.month, day: now.day)
                    let dateToday = Calendar.current.date(from: today)!

                    let allowedDate = facility?.allowed_booking_for ?? 30
                    let minDate = Calendar.current.dateComponents(in: .current, from: date_twodaysAhead)
                    let thirtydaysAhead = DateComponents(year: minDate.year, month: minDate.month, day: minDate.day! + (allowedDate ))
                  
                    let date_thirtydaysAhead = Calendar.current.date(from: thirtydaysAhead)!
                    
                    let daysAhead = self.selected_Facility == nil ? 0 : self.selected_Facility.calendar_availability_start
                    let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + daysAhead)
                    let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
                    
                    
                    self.minDate = date_twodaysAhead
                    self.maxDate = date_thirtydaysAhead
                    
                    datePicker.minimumDate = date_twodaysAhead
                   
                    
                    datePicker.maximumDate = date_thirtydaysAhead
                }
                else if bookingOption == "month" || next_booking_allowed == 2{
                    //let lastDate = Date().endOfMonth()
                   
                   // datePicker.maximumDate = lastDate
                    // Get right now as it's `DateComponents`.
                    let now = Calendar.current.dateComponents(in: .current, from: Date())

                    // Create the start of the day in `DateComponents` by leaving off the time.
                    let today = DateComponents(year: now.year, month: now.month, day: now.day)
                    let dateToday = Calendar.current.date(from: today)!
                    print(dateToday.timeIntervalSince1970)

                    let allowedDate = facility?.allowed_booking_for ?? 30
                    
                   
                    let daysAhead = self.selected_Facility == nil ? 0 : self.selected_Facility.calendar_availability_start
                     let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + daysAhead)
                     let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
                     datePicker.minimumDate = date_twodaysAhead
                    
                    let minDate = Calendar.current.dateComponents(in: .current, from: date_twodaysAhead)
                    let thirtydaysAhead = DateComponents(year: minDate.year, month: minDate.month, day: minDate.day! + (allowedDate ))
                   // let thirtydaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + (allowedDate ))
                    let date_thirtydaysAhead = Calendar.current.date(from: thirtydaysAhead)!
                    
                    
                    
                    datePicker.maximumDate = date_thirtydaysAhead
                    
                    self.minDate = date_twodaysAhead
                    self.maxDate = date_thirtydaysAhead
                }
                else{
                    // Get right now as it's `DateComponents`.
                    let now = Calendar.current.dateComponents(in: .current, from: Date())

                    // Create the start of the day in `DateComponents` by leaving off the time.
                    let today = DateComponents(year: now.year, month: now.month, day: now.day)
                    let dateToday = Calendar.current.date(from: today)!
                    print(dateToday.timeIntervalSince1970)

                    let daysAhead = self.selected_Facility == nil ? 0 : self.selected_Facility.calendar_availability_start
                    let twodaysAhead = DateComponents(year: now.year, month: now.month, day: now.day! + daysAhead)
                    let date_twodaysAhead = Calendar.current.date(from: twodaysAhead)!
                   

                    datePicker.minimumDate = date_twodaysAhead
                   
                    let minDate = Calendar.current.dateComponents(in: .current, from: date_twodaysAhead)
                    let allowedDate = facility?.allowed_booking_for ?? 30
                    let thirtydaysAhead = DateComponents(year: minDate.year, month: minDate.month, day: minDate.day! + (allowedDate ))
                    let date_thirtydaysAhead = Calendar.current.date(from: thirtydaysAhead)!
                    
                    
                    
                    datePicker.maximumDate = date_thirtydaysAhead
                    
                    self.minDate = date_twodaysAhead
                    self.maxDate = date_thirtydaysAhead
                }
                
                
           
            
            }
            
            
//            self.array_Time = self.array_FacilityTypes[index].timing.components(separatedBy: ",")
//            self.checkFacilityTimeSlots()
//            self.collection_TimeSlot.reloadData()
        }
    }
    @IBAction func actionChangeCard(_ sender: UIButton){
       

        let cardsVC = kStoryBoardMain.instantiateViewController(withIdentifier: "CreditCardListTableViewController") as! CreditCardListTableViewController
        cardsVC.array_OmiseCards = self.array_OmiseCards
        cardsVC.defaultOmiseCard = self.defaultOmiseCard
        cardsVC.delegate  = self
        self.navigationController?.pushViewController(cardsVC, animated: true)
       
    }
    @IBAction func actionAddCard(_ sender: UIButton){
        
        
        let omiseSDK = OmiseSDK(publicKey: OMISE_PUBLIC_KEY)
        omiseSDK.presentCreditCardPayment(
          from: self,
          countryCode: "TH", // if `nil` it will use country from Capability API
          handleErrors: true,  // by default `true`
          delegate: self
        )
        
//           let creditCardView = CreditCardFormViewController.makeCreditCardFormViewController(withPublicKey: OMISE_PUBLIC_KEY)
//            creditCardView.delegate = self
//            creditCardView.handleErrors = true
//      //  creditCardView.ViewModel.selectedCountry = nil
//            present(creditCardView, animated: true, completion: nil)
        }
    @IBAction func actionPayment(_ sender: UIButton){
        if isCardAdded == true{
            self.bookFacility()
        }
        else{
            self.displayErrorAlert(alertStr: "", title: "Please add your credit card details to continue")
        }
    }
    //MARK: ******  PARSING *********
    func createOPN_Customer(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.create_OPNCustomer(parameters: ["user_id":userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? OPNCreateCustomerBase){
                    if response.response ==  1{
                       
                        UserInfoModalBase.currentUser?.data.user.userinfo = response.data.userinfo
                        
                        self.getOPN_Customer()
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
  /*  func checkCardStatus(){
        lbl_CardNo.isHidden =  true
        img_CardType.isHidden =  true
        btn_AddCard.isHidden =  true
        btn_ChangeCard.isHidden =  true
        if UserInfoModalBase.currentUser?.data.user.userinfo.opn_id != ""{
            let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
            
            let username = OMISE_SECRET_KEY
            let password = ""
            let loginString = "\(username):\(password)"

            guard let loginData = loginString.data(using: String.Encoding.utf8) else {
                return
            }
            let base64LoginString = loginData.base64EncodedString()

            
            let url = URL(string: "https://api.omise.co/customers/\(custId)")!
            ///skey_test_5tkeke469g5tgl0yzn2
            var request = URLRequest(url: url)
            request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            request.httpMethod = "GET"
            request.setValue("Basic \(base64LoginString)", forHTTPHeaderField: "Authorization")
           
           // request.httpBody = parameters.percentEncoded()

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
                 print(jsonDict!)
                    if let cardsData = jsonDict!["cards"] as? [String:Any]{
                        if let cardsArray = cardsData["data"] as? [[String:Any]]{
                            do{
                                let response =  try OmiseCardsBase(cardsData as! [String : Any])
                                self.array_OmiseCards = response.data
                            }
                            catch let error {
                                print(error)
                            }
                        }
                        if self.array_OmiseCards.count > 0{
                            let defaultCardId = jsonDict!["default_card"] as? String ?? ""
                            var card = self.array_OmiseCards.first(where:{ $0.id == "\(defaultCardId)"})
                            if card != nil{
                                self.defaultOmiseCard = card
                                DispatchQueue.main.async {
                                    
                                    self.btn_AddCard.isHidden =  true
                                    
                                    self.lbl_CardNo.isHidden =  false
                                    self.img_CardType.isHidden =  false
                                    self.btn_ChangeCard.isHidden =  false
                                    
                                    self.lbl_CardNo.text = "Ending with \(card!.last_digits)"
                                    let imgname = card!.brand == "Master" ? "master" :
                                    card!.brand == "Visa" ? "visa" :
                                    card!.brand == "JCB" ? "jcb" :
                                    card!.brand == "Amex" ? "amex" : "card"
                                    self.img_CardType.image = UIImage(named:  imgname)
                                }
                            }
                            else{
                                self.defaultOmiseCard = self.array_OmiseCards[0]
                                card = self.array_OmiseCards[0]
                                DispatchQueue.main.async {
                                    
                                    self.btn_AddCard.isHidden =  true
                                    
                                    self.lbl_CardNo.isHidden =  false
                                    self.img_CardType.isHidden =  false
                                    self.btn_ChangeCard.isHidden =  false
                                    
                                    self.lbl_CardNo.text = "Ending with \(card!.last_digits)"
                                    let imgname = card!.brand == "Master" ? "master" :
                                    card!.brand == "Visa" ? "visa" :
                                    card!.brand == "JCB" ? "jcb" :
                                    card!.brand == "Amex" ? "amex" : "card"
                                    self.img_CardType.image = UIImage(named:  imgname)
                                }
                            }
                            
                        }
                        else{
                            DispatchQueue.main.async {
                                self.btn_AddCard.isHidden =  false
                            }
                           
                        }
                    }
                   
                }
                print("responseString = \(responseString)")
            }

            task.resume()
            
            
        }
        else{
            btn_AddCard.isHidden =  false
        }
    }*/
    func getOPN_Customer(){
        lbl_CardNo.isHidden =  true
        img_CardType.isHidden =  true
        btn_AddCard.isHidden =  true
        btn_ChangeCard.isHidden =  true
        if UserInfoModalBase.currentUser?.data.user.userinfo.opn_id != ""{
            let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
            
            ActivityIndicatorView.show("Loading")
            let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
            
            ApiService.get_OPNCustomer(parameters: ["user_id":userId, "user_opn_id": custId], completion: { status, result, error in
                
                ActivityIndicatorView.hiding()
                if status  && result != nil{
                    if let response = (result as? OPNCustomerBase){
                        if response.response ==  1{
                            
                            self.array_OmiseCards = response.data.cards.data
                            
                            if self.array_OmiseCards.count > 0{
                                self.isCardAdded = true
                                let defaultCardId = response.data.default_card
                                var card = self.array_OmiseCards.first(where:{ $0.id == "\(defaultCardId)"})
                                if card != nil{
                                    self.defaultOmiseCard = card
                                    DispatchQueue.main.async {
                                        
                                        self.btn_AddCard.isHidden =  true
                                        
                                        self.lbl_CardNo.isHidden =  false
                                        self.img_CardType.isHidden =  false
                                        self.btn_ChangeCard.isHidden =  false
                                        
                                        self.lbl_CardNo.text = "Ending with \(card!.last_digits)"
                                        let imgname = card!.brand == "Master" ? "master" :
                                        card!.brand == "Visa" ? "visa" :
                                        card!.brand == "JCB" ? "jcb" :
                                        card!.brand == "Amex" ? "amex" : "card"
                                        self.img_CardType.image = UIImage(named:  imgname)
                                    }
                                }
                                else{
                                   // self.defaultOmiseCard = self.array_OmiseCards[0]
                                    card = self.array_OmiseCards[0]
                                    DispatchQueue.main.async {
                                        
                                        self.btn_AddCard.isHidden =  true
                                        
                                        self.lbl_CardNo.isHidden =  false
                                        self.img_CardType.isHidden =  false
                                        self.btn_ChangeCard.isHidden =  false
                                        
                                        self.lbl_CardNo.text = "Ending with \(card!.last_digits)"
                                        let imgname = card!.brand == "Master" ? "master" :
                                        card!.brand == "Visa" ? "visa" :
                                        card!.brand == "JCB" ? "jcb" :
                                        card!.brand == "Amex" ? "amex" : "card"
                                        self.img_CardType.image = UIImage(named:  imgname)
                                    }
                                }
                                if self.selectedOmiseCard != nil{
                                    card = self.selectedOmiseCard
                                    DispatchQueue.main.async {
                                        
                                        self.btn_AddCard.isHidden =  true
                                        
                                        self.lbl_CardNo.isHidden =  false
                                        self.img_CardType.isHidden =  false
                                        self.btn_ChangeCard.isHidden =  false
                                        
                                        self.lbl_CardNo.text = "Ending with \(card!.last_digits)"
                                        let imgname = card!.brand == "Master" ? "master" :
                                        card!.brand == "Visa" ? "visa" :
                                        card!.brand == "JCB" ? "jcb" :
                                        card!.brand == "Amex" ? "amex" : "card"
                                        self.img_CardType.image = UIImage(named:  imgname)
                                    }
                                }
                            }
                            else{
                                DispatchQueue.main.async {
                                    self.btn_AddCard.isHidden =  false
                                    self.isCardAdded = false
                                    self.defaultOmiseCard = nil
                                    self.selectedOmiseCard = nil
                                }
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
    }
    func updateCustomerWithToken(token: Token){
        
            let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
            
           
                let username = OMISE_SECRET_KEY
                let password = ""
                let loginString = "\(username):\(password)"

                guard let loginData = loginString.data(using: String.Encoding.utf8) else {
                    return
                }
                let base64LoginString = loginData.base64EncodedString()

                
                let url = URL(string: "https://api.omise.co/customers/\(custId)")!
                ///skey_test_5tkeke469g5tgl0yzn2
                var request = URLRequest(url: url)
                request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
                request.httpMethod = "PATCH"
                request.setValue("Basic \(base64LoginString)", forHTTPHeaderField: "Authorization")
                let parameters: [String: Any] = [
                    
                    "card": token.id,
                    //"default_card": token.id,
                  
                    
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
                     print(jsonDict!)
                        if let customerId = jsonDict!["id"] as? String{
                            let custId = customerId as! String
                            UserDefaults.standard.setValue(custId, forKey: "CustomerId")
                            UserDefaults.standard.synchronize()
                        }
                       
                    }
                    print("responseString = \(responseString)")
                }

                task.resume()
            
        
    }
    func attachCardToOPN_Customer(token:Token){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        if UserInfoModalBase.currentUser?.data.user.userinfo.opn_id != ""{
            let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
            
            ApiService.attachCard_OPNCustomer(parameters: ["user_id":userId, "user_opn_id": custId, "card_opn_id": token.id ], completion: { status, result, error in
                
                ActivityIndicatorView.hiding()
                if status  && result != nil{
                    if let response = (result as? OPNAttachCustomerCardBase){
                        if response.response ==  1{
                            
                            self.getOPN_Customer()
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
    }
    func validateBooking(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
           
       
        let date = formatter.date(from:txt_Date.text!)
        formatter.dateFormat =  "yyyy-MM-dd"
        let apptDate = formatter.string(from: date ?? Date())
        ApiService.validate_Booking(parameters: ["user_id":userId,"booking_date": apptDate, "booking_time": txt_Time.text!,  "type_id": self.selected_FacilityType ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? ValidateBookingModal){
                    if response.response ==  1{
                      //tt
                      //  self.bookFacility()
                      //  /*
                        //tt** show payment facility
                       if self.selected_Facility.payment_required == 2{
                            self.bookFacility()
                        }
                        else{
                            self.paymentConsent.delegate = self
                            self.paymentConsent.showInView(self.view, cutOff: "\(self.selected_Facility.cut_of_days)", event: self.txt_Date.text!)
                        }
               //       */
                        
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
    func bookFacility(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
        let card = self.selectedOmiseCard == nil ? self.defaultOmiseCard : self.selectedOmiseCard
        let cardId = card != nil ? card!.id : ""
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
           
        let fee = Int(Double(self.selected_Facility.booking_fee) ?? 0)
        let deposit = Int(Double(self.selected_Facility.booking_deposit) ?? 0)
        let charge = fee  * 100//(fee + deposit) * 100
        let date = formatter.date(from:txt_Date.text!)
        formatter.dateFormat =  "yyyy-MM-dd"
        let apptDate = formatter.string(from: date ?? Date())
        ApiService.book_Facility(parameters: ["user_id":userId,"ack_status": "1", "cust_opn_id":custId,"card_token":cardId, "amount":charge, "booking_date": apptDate, "booking_time": txt_Time.text!,  "type_id": self.selected_FacilityType, "description": "Test payment" ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? BookFacilityModalBase){
                    print(response)
                    if response.response ==  true{
                        if response.opn_data != nil{
                            if let url = URL(string: response.opn_data.authorize_uri ),
                                UIApplication.shared.canOpenURL(url){
//                                UIApplication.shared.open(url, options: [:], completionHandler: nil)
                            
                            
                                let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
                                webVC.urlString = response.opn_data.authorize_uri
                                webVC.enableJavascript = true
                                webVC.delegate = self
                                self.navigationController?.pushViewController(webVC, animated: true)
                                
                                
                            }
                            else{
                            self.isToShowSucces =  true
                                self.isToShowConfirmation = false
                            self.lbl_MsgTitle.text = "\(self.txt_Facility.text!) Booking Confirmed"
                            let formatter = DateFormatter()
                            formatter.locale = Locale(identifier: "en_US_POSIX")
                            formatter.dateFormat = "dd/MM/yy"
                            let date = formatter.date(from:self.txt_Date.text!)
                            let weekDay = date?.dayOfWeek()
                            formatter.dateFormat =  "dd MMM yyyy"
                            let apptDate = formatter.string(from: date ?? Date())
                            
                            
                            self.lbl_MsgDesc.text = "Your booking has been confirmed for \(weekDay ?? "") \(apptDate) at \(self.txt_Time.text!). We look forward to seeing you!"
                        //    self.lbl_MsgDesc.text = "Your booking has been confirmed for \(self.txt_Date.text!) at \(self.txt_Time.text!). We look forward to seeing you!"
                            DispatchQueue.main.async {
                            self.tableView.reloadData()
                                let indexPath = NSIndexPath(row: 0, section: 0)
                                self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                            }
                            }
                        }
                        else{
                        self.isToShowSucces =  true
                            self.isToShowConfirmation = false
                        self.lbl_MsgTitle.text = "\(self.txt_Facility.text!) Booking Confirmed"
                        let formatter = DateFormatter()
                        formatter.locale = Locale(identifier: "en_US_POSIX")
                        formatter.dateFormat = "dd/MM/yy"
                        let date = formatter.date(from:self.txt_Date.text!)
                        let weekDay = date?.dayOfWeek()
                        formatter.dateFormat =  "dd MMM yyyy"
                        let apptDate = formatter.string(from: date ?? Date())
                        
                        
                        self.lbl_MsgDesc.text = "Your booking has been confirmed for \(weekDay ?? "") \(apptDate) at \(self.txt_Time.text!). We look forward to seeing you!"
                    //    self.lbl_MsgDesc.text = "Your booking has been confirmed for \(self.txt_Date.text!) at \(self.txt_Time.text!). We look forward to seeing you!"
                        DispatchQueue.main.async {
                        self.tableView.reloadData()
                            let indexPath = NSIndexPath(row: 0, section: 0)
                            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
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
    func showSuccessScreen(){
        self.isToShowSucces =  true
        self.isToShowConfirmation = false
        self.lbl_MsgTitle.text = "\(self.txt_Facility.text!) Booking Confirmed"
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        let date = formatter.date(from:self.txt_Date.text!)
        let weekDay = date?.dayOfWeek()
        formatter.dateFormat =  "dd MMM yyyy"
        let apptDate = formatter.string(from: date ?? Date())
        
        
        self.lbl_MsgDesc.text = "Your booking has been confirmed for \(weekDay ?? "") \(apptDate) at \(self.txt_Time.text!). We look forward to seeing you!"
    //    self.lbl_MsgDesc.text = "Your booking has been confirmed for \(self.txt_Date.text!) at \(self.txt_Time.text!). We look forward to seeing you!"
        DispatchQueue.main.async {
        self.tableView.reloadData()
            let indexPath = NSIndexPath(row: 0, section: 0)
            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
        }
    }
    func getFacilityType(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_FacilitiesType(parameters: ["property":propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let resp = (result as? FacilityTypeModalBase){
                    if resp.response == true{
                        self.array_FacilityTypes = resp.data
                        self.dict_FacilityOptions = resp.options
                        self.array_Facilities.removeAll()
                        for obj in self.array_FacilityTypes{
                            self.array_Facilities.append(obj.facility_type)
                        }
                      /*  if self.array_FacilityTypes.count > 0{
                       
                        self.array_Time = self.array_FacilityTypes[0].timing.components(separatedBy: ",")
                        self.checkFacilityTimeSlots()
                        self.collection_TimeSlot.reloadData()
                        }*/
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
    func checkFacilityTimeSlots(){
        var dateStr = txt_Date.text
        if dateStr == ""{
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yy"
            dateStr = formatter.string(from: Date())
        }
        ActivityIndicatorView.show("Loading")
        let propertyId = self.selected_FacilityType == "" ? "1" : self.selected_FacilityType
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
        let date = formatter.date(from:dateStr!)
        formatter.dateFormat =  "yyyy-MM-dd"
        let apptDate = formatter.string(from: date ?? Date())
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.check_AppointmentTimeSlots(type: .facility,parameters: ["date": apptDate, "type": propertyId,"user": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AppointmentTimeSlotModalBase){
                    if response.response ==  true{
                        var array = [String]()
                        var arrayTaken = [String]()
                        for obj in response.data{
                            array.append(obj.time)
                            if obj.count != 0 || obj.temp_count != 0{
                                arrayTaken.append(obj.time)
                            }
                        }
                        self.array_Time = array
                        self.array_TakenSlots = arrayTaken
                        DispatchQueue.main.async {
                            self.collection_TimeSlot.reloadData()
                            self.tableView.reloadData()
                            self.heightSet = false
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
      //      UserDefaults.standard.set(nil, forKey: kUserDetails)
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
        countdountTimer.invalidate()
        self.navigationController?.popViewController(animated: true)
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
extension FacilityBookingTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return array_Time.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "timeslotCell", for: indexPath) as! TimeSlotCollectionViewCell
        var time = self.array_Time[indexPath.item].replacingOccurrences(of: " ", with: "")
        time = time.replacingOccurrences(of: "-", with: "\n-")
        cell.lbl_Time.text = time
        cell.view_Outer.layer.cornerRadius = 10.0
        cell.view_Outer.layer.masksToBounds = true
        let timeSel = self.array_Time[indexPath.item]
        cell.view_Outer.backgroundColor = array_TakenSlots.contains(timeSel) ? UIColor.systemGray : UIColor.white
        if timeSel == selected_Time{
            cell.view_Outer.layer.borderColor = UIColor.black.cgColor
            cell.view_Outer.layer.borderWidth = 2.0
        }
        else{
            cell.view_Outer.layer.borderColor = UIColor.lightGray.cgColor
            cell.view_Outer.layer.borderWidth = 0.5
        }
        cell.view_Outer.tag = indexPath.item
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        return cell
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        let time = array_Time[(sender! as UITapGestureRecognizer).view!.tag]
        self.view.endEditing(true)
            if array_TakenSlots.contains(time){
            
            }
            else if time == selected_Time{
                selected_Time = ""
                self.collection_TimeSlot.reloadData()
            }
            else{
                selected_Time = time
                self.txt_Time.text = time
                self.collection_TimeSlot.reloadData()
            }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
}
extension FacilityBookingTableViewController: PopUpMenuDelegate{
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
extension FacilityBookingTableViewController: MenuViewDelegate{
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
extension FacilityBookingTableViewController: AlertViewDelegate{
    func onBackClicked() {
        countdountTimer.invalidate()
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
       
    }
    
    
}
extension FacilityBookingTableViewController: MessageAlertViewDelegate{
    func onHomeClicked() {
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    func onListClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    
}
extension Date {

    func interval(ofComponent comp: Calendar.Component, fromDate date: Date) -> Int {

        let currentCalendar = Calendar.current

        guard let start = currentCalendar.ordinality(of: comp, in: .era, for: date) else { return 0 }
        guard let end = currentCalendar.ordinality(of: comp, in: .era, for: self) else { return 0 }

        return end - start
    }

    func startOfMonth() -> Date {
        return Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: Calendar.current.startOfDay(for: self)))!
    }
    
//    func endOfMonth() -> Date {
//        return Calendar.current.date(byAdding: DateComponents(month: 1, day: -1), to: self.startOfMonth())!
//    }
    
        func dayOfWeek() -> String? {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "EEEE"
            return dateFormatter.string(from: self).capitalized
            // or use capitalized(with: locale) if you want
        }
    
}
extension FacilityBookingTableViewController: ChoosePaymentMethodDelegate {
    func choosePaymentMethodDidComplete(with source: Source) {
        
    }
    
    func choosePaymentMethodDidCancel() {
        self.dismiss(animated: true)

    }
    
  func choosePaymentMethodDidComplete(with token: Token) {
    // Send `Token` to your server to create a charge or a customer object.
    print(token.id) // prints Token ID
      self.attachCardToOPN_Customer(token: token)
      self.dismiss(animated: true)

  }

  func choosePaymentMethodDidComplete(with error: Error) {
      self.dismiss(animated: true)

    // Only called if we set `handleErrors = false`.
    // You can send errors to a logging service or display them here to the user.
  }
}
//extension FacilityBookingTableViewController: CreditCardFormViewControllerDelegate {
//    func creditCardFormViewControllerDidCancel(_ controller: OmiseSDK.CreditCardFormViewController) {
//        
//    }
//    
//  func creditCardFormViewController(_ controller: CreditCardFormViewController, didSucceedWithToken token: Token) {
//      self.attachCardToOPN_Customer(token: token)
//      self.dismiss(animated: true)
//
//    // Sends `Token` to your server to create a charge, or a customer object.
//  }
//
//  func creditCardFormViewController(_ controller: CreditCardFormViewController, didFailWithError error: Error) {
//      self.dismiss(animated: true)
//
//    // Only important if we set `handleErrors = false`.
//    // You can send errors to a logging service, or display them to the user here.
//  }
//}
extension FacilityBookingTableViewController: CardSelectedDelegate{
    func cardSelected(selectedCard: OmiseCardInfo){
        self.isCardAdded = true
        self.selectedOmiseCard = selectedCard
    }
}
extension FacilityBookingTableViewController: WebNavigationDelegate{
    func showSuccess() {
        self.showSuccessScreen()
    }
}
extension FacilityBookingTableViewController:BookingDelegate{
    func onAcceptClicked() {
        self.proceedToPayment()
    }
    
   
}
extension FacilityBookingTableViewController: WWCalendarTimeSelectorProtocol{
/*    func WWCalendarTimeSelectorShouldSelectDate(_ selector: WWCalendarTimeSelector, date: Date) -> Bool {
        // Example: define your start and end range dates with the correct time component
        let calendar = Calendar.current
        var startDateComponents = DateComponents()
        startDateComponents.year = 2025
        startDateComponents.month = 12
        startDateComponents.day = 5
        let startDate = calendar.date(from: startDateComponents)!
        
        var endDateComponents = DateComponents()
        endDateComponents.year = 2025
        endDateComponents.month = 12
        endDateComponents.day = 8
        let endDate = calendar.date(from: endDateComponents)!

        // Check if the date is within your desired range
        if date >= startDate && date <= endDate {
            return true
        } else {
            return false
        }
    }
*/
    func WWCalendarTimeSelectorShouldSelectDate(_ selector: WWCalendarTimeSelector, date: Date) -> Bool {
        // Define the dates you want to disable (example dates)
        let dateStr = date.stringFromFormat("yyyy-MM-dd")
        let blockoutdates = self.selected_Facility.blockout_days.components(separatedBy: ",")
        if blockoutdates.contains(dateStr){
            return false
        }
        else{
            return true
        }
            }
    
    func WWCalendarTimeSelectorDone(_ selector: WWCalendarTimeSelector, date: Date) {
        print("Selected \n\(date)\n---")
        self.showBottomMenu()
      
        let dateStr = date.stringFromFormat("dd/MM/yy")
        
        if isDateEnabled(date){
            
           
            
            txt_Date.text = dateStr
            self.view.endEditing(true)
            txt_Time.text = ""
            self.selected_Time = ""
            checkFacilityTimeSlots()
        }
        else{
            DispatchQueue.main.async{
                self.displayToastMessage("\(dateStr) is not available. Please choose another date.")
            }
        }
       
    }
    
    func isDateEnabled(_ date: Date) -> Bool {
        
        let startDate = self.minDate
        let endDate = self.maxDate
        
        let now = Calendar.current.dateComponents(in: .current, from: endDate)

       
        let dayAhead = DateComponents(year: now.year, month: now.month, day: now.day! + 1)
        let date_dayAhead = Calendar.current.date(from: dayAhead)!
       
        let range = startDate...date_dayAhead
            
            // Check if the date is within that range
            return range.contains(date)
        
    }
    }
