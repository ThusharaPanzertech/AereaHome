//
//  PaymentInfoTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 24/02/22.
//

import UIKit
import DropDown
class PaymentInfoTableViewController: NewBaseTableViewController {
    
    var formType : eFormCategory!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var eFormDetail: eFormDetailModalBase!
    var moveInOut : MoveInOutData!
    var renovation : RenovationData!
    var doorAccess : DoorAccessData!
    var updateAddress : UpdateAddress!
    var updateParticulars : UpdateParticulars!
    var vehicleReg : VehicleRegData!
     //Outlets
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
     @IBOutlet weak var view_Background: UIView!
    
    @IBOutlet weak var lbl_ChequeInfo: UILabel!
    @IBOutlet weak var txt_AccHolder: UITextField!
    @IBOutlet weak var txt_AccNo: UITextField!
    @IBOutlet weak var txt_AccType: UITextField!
    @IBOutlet weak var txt_Bank: UITextField!
    @IBOutlet weak var txt_BankAddress: UITextField!
    @IBOutlet weak var txt_BankSwiftCode: UITextField!
    
    @IBOutlet var arr_TextFields: [UITextField]!
    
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
       
         view_Background.layer.cornerRadius = 25.0
         view_Background.layer.masksToBounds = true
        
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        
     
     }
  
     

     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if eFormDetail != nil{
        if indexPath.row == 2{
            let htmlData = NSString(string:"Payable to: " + eFormDetail.payment_info.cheque_payable_to).data(using: String.Encoding.unicode.rawValue)
             
             let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
             
             let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
             
             attributedString.addAttribute(NSAttributedString.Key.font,
                                           value: UIFont(name: "Helvetica", size: 15.0)!,
                                           range: NSRange(location: 0, length: attributedString.length))
             attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                           value: UIColor.black,
                                           range: NSRange(location: 0, length: attributedString.length))
             
            var height: CGFloat!
            if isValidHtmlString(eFormDetail.payment_info.cheque_payable_to) == true{
                lbl_ChequeInfo.attributedText = attributedString
                height =  attributedString.height(containerWidth: kScreenSize.width - 80)
            }
            else{
                lbl_ChequeInfo.text = "Payable to: " + eFormDetail.payment_info.cheque_payable_to
                height = self.heightForView(text:"Payable to" + "\(eFormDetail.payment_info.cheque_payable_to)", font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 70)
            }
            return eFormDetail.data.payment_mode_cheque == 1 ? height + 80 : 0
        }
        else  if indexPath.row == 3{
            
            return eFormDetail.data.payment_mode_bank == 1 ? super.tableView(tableView, heightForRowAt: indexPath) : 0
        }
        if indexPath.row == 4{
            let htmlData = NSString(string:eFormDetail.payment_info.cash_payment_info).data(using: String.Encoding.unicode.rawValue)
             
             let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
             
             let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
             
             attributedString.addAttribute(NSAttributedString.Key.font,
                                           value: UIFont(name: "Helvetica", size: 15.0)!,
                                           range: NSRange(location: 0, length: attributedString.length))
             attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                           value: UIColor.black,
                                           range: NSRange(location: 0, length: attributedString.length))
             
            var height: CGFloat!
            if isValidHtmlString(eFormDetail.payment_info.cash_payment_info) == true{
                lbl_CashInfo.attributedText = attributedString
                height =  attributedString.height(containerWidth: kScreenSize.width - 80)
            }
            else{
                let text = NSMutableAttributedString(string: "")
                text.addAttribute(NSAttributedString.Key.font,
                                  value: UIFont(name: "Helvetica", size: 16)!,
                                  range: NSRange(location: 0, length: text.length))
               

                
                let payableTo = eFormDetail.payment_info.cash_payment_info == "" ? "Tiara Land Pte Ltd - Jui Residences MF Account" : eFormDetail.payment_info.cash_payment_info
                let text1 = NSMutableAttributedString(string: "\(payableTo)")
                //NSMutableAttributedString(string: "\"\(payableTo)\"")
                text1.addAttribute(NSAttributedString.Key.font,
                                              value: UIFont(name: "Helvetica-Bold", size: 16)!,
                                              range: NSRange(location: 0, length: text1.length))
                 text.append(text1)
                
                
                text.addAttribute(NSAttributedString.Key.foregroundColor, value: textColor, range: NSRange(location: 0, length: text.length))
                
                
                
                
                self.lbl_CashInfo.attributedText = text
                
                
                
                
              //  lbl_CashInfo.text = eFormDetail.payment_info.cash_payment_info
                height = self.heightForView(text:"\(eFormDetail.payment_info.cash_payment_info)", font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 70)
            }
            return eFormDetail.data.payment_mode_cash == 1 ? height + 80 : 0
        }
        }
     //   payment_mode_cheque
       return super.tableView(tableView, heightForRowAt: indexPath)
    }
     override func viewWillAppear(_ animated: Bool) {
         super.viewWillAppear(animated)
         lbl_SwitchProperty.text = kCurrentUnitName
         self.showBottomMenu()
        getEFormDetail()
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
     func getEFormDetail(){
         ActivityIndicatorView.show("Loading")
         let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
         let typeId = formType == .moveInOut ? 40 :
             formType == .renovation ? 41 :
             formType == .doorAccess ? 42 : 0
         ApiService.get_eformDetail(parameters: ["property":propertyId, "id" : typeId], completion: { status, result, error in
            
             ActivityIndicatorView.hiding()
             if status  && result != nil{
                 if let response = (result as? eFormDetailModalBase){
                     self.eFormDetail = response
                    
                    self.txt_AccHolder.text = self.eFormDetail.payment_info.account_holder_name
                    self.txt_AccNo.text = self.eFormDetail.payment_info.account_number
                    self.txt_AccType.text = self.eFormDetail.payment_info.account_type
                    self.txt_Bank.text = self.eFormDetail.payment_info.bank_name
                    self.txt_BankAddress.text = self.eFormDetail.payment_info.bank_address
                    self.txt_BankSwiftCode.text = self.eFormDetail.payment_info.swift_code
                    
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
      //      UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension PaymentInfoTableViewController: PopUpMenuDelegate{
    func onCloseClicked(_ sender: UIButton) {
        self.popUpMenu.closeAlert()
    }
    
    func onPopUpMenuClicked(_ sender: UIButton) {
        switch sender.tag {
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
extension PaymentInfoTableViewController: MenuViewDelegate{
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
   

