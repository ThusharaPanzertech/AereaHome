//
//  PaymentAcknowledgementTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 25/02/22.
//

import UIKit
import DropDown
enum PaymentMode{
    case cheque
    case banktransfer
    case cash
   
}
class PaymentAcknowledgementTableViewController: NewBaseTableViewController {
    
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var eFormDetail: eFormDetailModalBase!
    var moveInOut : MoveInOutData!
    var renovation : RenovationData!
    var doorAccess : DoorAccessData!
    var paymentMode: PaymentMode!
    var lift_paymentMode: PaymentMode!
     //Outlets
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet var arr_TextFields: [UITextField]!
     @IBOutlet weak var view_Background: UIView!
    
    @IBOutlet weak var txt_ChequeAmt: UITextField!
    @IBOutlet weak var txt_ChequeBank: UITextField!
    @IBOutlet weak var txt_ChequeNo: UITextField!
    @IBOutlet weak var txt_ChequeReceiptNo: UITextField!
    @IBOutlet weak var txt_ChequeDate: UITextField!

    @IBOutlet weak var txt_BankTransferAmt: UITextField!
    @IBOutlet weak var txt_BankTransferDate: UITextField!
    @IBOutlet weak var txt_BankReceiptNo: UITextField!
    @IBOutlet weak var txt_CashAmt: UITextField!
    @IBOutlet weak var txt_CashDate: UITextField!
    @IBOutlet weak var txt_CashReceiptNo: UITextField!
    @IBOutlet weak var lbl_Cheque:UILabel!
    @IBOutlet weak var lbl_BankTransfer:UILabel!
    @IBOutlet weak var lbl_Cash:UILabel!
    
    
    @IBOutlet weak var txt_LiftChequeAmt: UITextField!
    @IBOutlet weak var txt_LiftChequeBank: UITextField!
    @IBOutlet weak var txt_LiftChequeNo: UITextField!
    @IBOutlet weak var txt_LiftChequeReceiptNo: UITextField!
    @IBOutlet weak var txt_LiftBankTransferAmt: UITextField!
    @IBOutlet weak var txt_LiftBankTransferDate: UITextField!
    @IBOutlet weak var txt_LiftBankReceiptNo: UITextField!
    @IBOutlet weak var txt_LiftCashAmt: UITextField!
    @IBOutlet weak var txt_LiftCashDate: UITextField!
    @IBOutlet weak var txt_LiftCashReceiptNo: UITextField!
   
    @IBOutlet weak var txt_LiftChequeDate: UITextField!
    @IBOutlet weak var lbl_CashInfo: UILabel!
    
    
     @IBOutlet weak var imgView_Profile: UIImageView!
     var unitsData = [String: String]()
     override func viewDidLoad() {
         super.viewDidLoad()
        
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
        for field in arr_TextFields{
            field.placeholder = ""
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
       
         view_Background.layer.cornerRadius = 25.0
         view_Background.layer.masksToBounds = true
        
         if moveInOut != nil || renovation != nil{
             let attributedString = NSMutableAttributedString(string: "Deposit Payment made via Cheque")
             attributedString.addAttribute(NSAttributedString.Key.font,
                                           value: UIFont(name: "Helvetica-Bold", size: 17)!,
                                           range: NSRange(location: 0, length: attributedString.length))
             attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
                 NSRange.init(location: 0, length: attributedString.length));
             attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                           value: textColor,
                                           range: NSRange(location: 0, length: attributedString.length))
             
             lbl_Cheque.attributedText = attributedString
             
             let attributedString1 = NSMutableAttributedString(string: "Deposit Payment made via Cash")
             attributedString1.addAttribute(NSAttributedString.Key.font,
                                           value: UIFont(name: "Helvetica-Bold", size: 17)!,
                                           range: NSRange(location: 0, length: attributedString1.length))
             attributedString1.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
                 NSRange.init(location: 0, length: attributedString1.length));
             attributedString1.addAttribute(NSAttributedString.Key.foregroundColor,
                                           value: textColor,
                                           range: NSRange(location: 0, length: attributedString1.length))
             
             
             lbl_Cash.attributedText = attributedString1
             
             let attributedString2 = NSMutableAttributedString(string: "Deposit Payment made via Bank Transfer")
             attributedString2.addAttribute(NSAttributedString.Key.font,
                                           value: UIFont(name: "Helvetica-Bold", size: 17)!,
                                           range: NSRange(location: 0, length: attributedString2.length))
             attributedString2.addAttribute(NSAttributedString.Key.underlineStyle, value: 1, range:
                 NSRange.init(location: 0, length: attributedString2.length));
             attributedString2.addAttribute(NSAttributedString.Key.foregroundColor,
                                           value: textColor,
                                           range: NSRange(location: 0, length: attributedString2.length))
             
             
             
             
            
             lbl_BankTransfer.attributedText = attributedString2
             
             
         }
        
        if moveInOut != nil{
            
         
            
            
            
         //   label.attributedText = NSAttributedString(string: "Text", attributes:
            //    [.underlineStyle: NSUnderlineStyle.single.rawValue])
        txt_ChequeAmt.text = moveInOut.payment.cheque_amount
        txt_ChequeBank.text = moveInOut.payment.cheque_bank
        txt_ChequeNo.text = moveInOut.payment.cheque_no
        txt_ChequeReceiptNo.text = moveInOut.payment.receipt_no
        txt_BankTransferAmt.text = moveInOut.payment.bt_amount_received
            
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            let date1 = formatter.date(from: moveInOut.payment.bt_received_date)
            let date2 = formatter.date(from: moveInOut.payment.lift_bt_received_date)
            let date3 = formatter.date(from: moveInOut.payment.cheque_received_date)
            let date4 = formatter.date(from: moveInOut.payment.lift_cheque_received_date)
            formatter.dateFormat = "dd/MM/yy"
            let dateStr1 = formatter.string(from: date1 ?? Date())
            let dateStr2 = formatter.string(from: date2 ?? Date())
            let dateStr3 = formatter.string(from: date3 ?? Date())
            let dateStr4 = formatter.string(from: date4 ?? Date())
            
        txt_ChequeDate.text = dateStr3
        txt_BankTransferDate.text = dateStr1
        txt_BankReceiptNo.text = moveInOut.payment.receipt_no
        txt_CashAmt.text = moveInOut.payment.cash_amount_received
        txt_CashDate.text = moveInOut.payment.cash_received_date
        txt_CashReceiptNo.text = moveInOut.payment.receipt_no
            txt_LiftChequeDate.text = dateStr4
            paymentMode = moveInOut.payment.payment_option == 1 ? .cheque : moveInOut.payment.payment_option == 2  ? .banktransfer : .cash
            //moveInOut.payment.cheque_amount != "" ? .cheque : moveInOut.payment.bt_amount_received != "" ? .banktransfer : .cash
            
            lift_paymentMode = moveInOut.payment.lift_payment_option  == 1 ? .cheque :  moveInOut.payment.lift_payment_option  == 2 ? .banktransfer : .cash
            //moveInOut.payment.lift_cheque_amount != "" ? .cheque : moveInOut.payment.lift_bt_amount_received != "" ? .banktransfer : .cash
            
            txt_LiftChequeAmt.text = moveInOut.payment.lift_cheque_amount
            txt_LiftChequeBank.text = moveInOut.payment.lift_cheque_bank
            txt_LiftChequeNo.text = moveInOut.payment.lift_cheque_no
            txt_LiftChequeReceiptNo.text = moveInOut.payment.lift_receipt_no
            txt_LiftBankTransferAmt.text = moveInOut.payment.lift_bt_amount_received
            txt_LiftBankTransferDate.text = dateStr2//moveInOut.payment.lift_bt_received_date
            txt_LiftBankReceiptNo.text = moveInOut.payment.lift_receipt_no
            txt_LiftCashAmt.text = moveInOut.payment.lift_cash_amount_received
            txt_LiftCashDate.text = moveInOut.payment.lift_cash_received_date
            txt_LiftCashReceiptNo.text = moveInOut.payment.lift_receipt_no
            
        }
        if renovation != nil{
            txt_ChequeAmt.text = renovation.payment.cheque_amount
        txt_ChequeBank.text = renovation.payment.cheque_bank
        txt_ChequeNo.text = renovation.payment.cheque_no
        txt_ChequeReceiptNo.text = renovation.payment.receipt_no
        txt_BankTransferAmt.text = renovation.payment.bt_amount_received
        txt_BankTransferDate.text = renovation.payment.bt_received_date
        txt_BankReceiptNo.text = renovation.payment.receipt_no
        txt_CashAmt.text = renovation.payment.cash_amount_received
        txt_CashDate.text = renovation.payment.cash_received_date
        txt_CashReceiptNo.text = renovation.payment.receipt_no
            
            paymentMode = renovation.payment.payment_option == 1 ? .cheque : renovation.payment.payment_option == 2  ? .banktransfer : .cash
            //moveInOut.payment.cheque_amount != "" ? .cheque : moveInOut.payment.bt_amount_received != "" ? .banktransfer : .cash
            
            lift_paymentMode = renovation.payment.lift_payment_option  == 1 ? .cheque :  renovation.payment.lift_payment_option  == 2 ? .banktransfer : .cash
//            paymentMode = renovation.payment.cheque_amount != "" ? .cheque : renovation.payment.bt_amount_received != "" ? .banktransfer : .cash
//
//            lift_paymentMode = renovation.payment.lift_cheque_amount != "" ? .cheque : renovation.payment.lift_bt_amount_received != "" ? .banktransfer : .cash
//
            txt_LiftChequeAmt.text = renovation.payment.lift_cheque_amount
            txt_LiftChequeBank.text = renovation.payment.lift_cheque_bank
            txt_LiftChequeNo.text = renovation.payment.lift_cheque_no
            txt_LiftChequeReceiptNo.text = renovation.payment.lift_receipt_no
            txt_LiftBankTransferAmt.text = renovation.payment.lift_bt_amount_received
            txt_LiftBankTransferDate.text = renovation.payment.lift_bt_received_date
            txt_LiftBankReceiptNo.text = renovation.payment.lift_receipt_no
            txt_LiftCashAmt.text = renovation.payment.lift_cash_amount_received
            txt_LiftCashDate.text = renovation.payment.lift_cash_received_date
            txt_LiftCashReceiptNo.text = renovation.payment.lift_receipt_no
            
            
        }
        
      
        if doorAccess != nil{
            txt_ChequeAmt.text = doorAccess.payment.cheque_amount
        txt_ChequeBank.text = doorAccess.payment.cheque_bank
        txt_ChequeNo.text = doorAccess.payment.cheque_no
        txt_ChequeReceiptNo.text = doorAccess.payment.receipt_no
        txt_BankTransferAmt.text = doorAccess.payment.bt_amount_received
        txt_BankTransferDate.text = doorAccess.payment.bt_received_date
        txt_BankReceiptNo.text = doorAccess.payment.receipt_no
        txt_CashAmt.text = doorAccess.payment.cash_amount_received
        txt_CashDate.text = doorAccess.payment.cash_received_date
        txt_CashReceiptNo.text = doorAccess.payment.receipt_no
            
            paymentMode = doorAccess.payment.payment_option == 1 ? .cheque : doorAccess.payment.payment_option == 2 ? .banktransfer : .cash
        }
        self.tableView.reloadData()
     }
  
     

     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2{
            
            return paymentMode == .cheque ? super.tableView(tableView, heightForRowAt: indexPath)  : 0
        }
        else  if indexPath.row == 3{
            
            return paymentMode == .banktransfer ? super.tableView(tableView, heightForRowAt: indexPath)  : 0
      
        }
       else if indexPath.row == 4{
            return paymentMode == .cash ? super.tableView(tableView, heightForRowAt: indexPath)  : 0
      
        }
         else if indexPath.row == 5{
             if moveInOut != nil || renovation != nil{
                 return lift_paymentMode == .cheque ? super.tableView(tableView, heightForRowAt: indexPath)  : 0
             }
             else{
             return 0
             }
         }
         else  if indexPath.row == 6{
             if moveInOut != nil || renovation != nil{
                 return lift_paymentMode == .banktransfer ? super.tableView(tableView, heightForRowAt: indexPath)  : 0
             }
             else{
            return 0
             }
       
         }
         else if indexPath.row == 7{
             if moveInOut != nil || renovation != nil{
                 return lift_paymentMode == .cash ? super.tableView(tableView, heightForRowAt: indexPath)  : 0
                 
             }
             else{
             return 0}
         }
     //   payment_mode_cheque
       return super.tableView(tableView, heightForRowAt: indexPath)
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
     override func getBackgroundImageName() -> String {
         let imgdefault = ""//UserInfoModalBase.currentUser?.data.property.defect_bg ?? ""
         return imgdefault
     }
   //MARK: ******  PARSING *********
//    func getEFormDetail(){
//        ActivityIndicatorView.show("Loading")
//        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
//        let typeId = formType == .moveInOut ? 40 :
//            formType == .renovation ? 41 :
//            formType == .doorAccess ? 42 : 0
//        ApiService.get_eformDetail(parameters: ["property":propertyId, "id" : typeId], completion: { status, result, error in
//           
//            ActivityIndicatorView.hiding()
//            if status  && result != nil{
//                if let response = (result as? eFormDetailModalBase){
//                    self.eFormDetail = response
//                }
//        }
//            else if error != nil{
//                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
//            }
//            else{
//                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
//            }
//        })
//    }
    
     //MARK: UIBUTTON ACTIONS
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
               //  UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension PaymentAcknowledgementTableViewController: PopUpMenuDelegate{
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
extension PaymentAcknowledgementTableViewController: MenuViewDelegate{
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
