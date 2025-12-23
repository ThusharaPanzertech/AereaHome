//
//  MPChatSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 26/03/24.
//

import UIKit
import DropDown
import FirebaseCore
import FirebaseFirestore
class MPChatSummaryTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_ChatList: UITableView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var view_Background: UIView!
    var dataSource = DataSource_ChatList()
    var array_ChatLists = [ChatDataMessage]()
    
    let db = Firestore.firestore()
    var listener : ListenerRegistration!
    override func viewDidLoad() {
        super.viewDidLoad()
      
        
        table_ChatList.backgroundColor = .clear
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
        table_ChatList.dataSource = dataSource
        table_ChatList.delegate = dataSource
        dataSource.parentVc = self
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
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getChatSummary()
        lbl_SwitchProperty.text = kCurrentUnitName
        self.lbl_NoRecords.isHidden = true
        
        self.showBottomMenu()
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
        if self.listener != nil{
            self.listener.remove()
        }
    }
    func showBottomMenu(){
        
        menu.delegate = self
        popUpMenu.delegate = self
        menu.showInView(self.view, title: "", message: "")
    }
    func closeMenu(){
        menu.removeView()
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.announcement_bg ?? ""
        return imgdefault
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)

        
       }
    func getChatSummary() {
        
    ActivityIndicatorView.show("Loading")
        self.array_ChatLists.removeAll()
        self.listener = db.collection(FIRESTORE_CHAT_PATH).whereField("memberIds", arrayContains: "\(userId)").whereField("messages", isNotEqualTo: []).addSnapshotListener { querySnapshot, err in
            ActivityIndicatorView.hiding()
            if let err = err {
                print("Error getting documents: \(err)")
            } else {
                for document in querySnapshot!.documents {
  
                    let results = document.data()
                    do{
                        var listingtem = try ChatDataMessage(results)
                        listingtem.documentId = document.documentID
                        let chatUserId = listingtem.memberIds.first(where: { $0 == "\(self.userId)" } )
                        if chatUserId != nil{
                            if let udata = listingtem.members[chatUserId!] as? NSDictionary{
                                let lastReadUuid = udata["lastReadMessageUuid"] as? String
                                if lastReadUuid != nil{
                                    let indx = listingtem.messages.firstIndex(where: { $0.uuid == lastReadUuid})
                                    if indx != nil{
                                        let count = (listingtem.messages.count - (indx! + 1))
                                        listingtem.unreadCount = count
                                    }
                                    else{
                                        let count = (listingtem.messages.count - 1)
                                        listingtem.unreadCount = count
                                    }
                                }
                                else{
                                    let count = (listingtem.messages.count -  1)
                                    listingtem.unreadCount = count
                                }
                            }
                            }
                        
                        if let row = self.array_ChatLists.firstIndex(where: {$0.listingItem.id == listingtem.listingItem.id &&  $0.memberIds == listingtem.memberIds}) {
                            self.array_ChatLists[row] = listingtem
                        }
                        else{
                            self.array_ChatLists.append(listingtem)
                        }
                        
                  //      print("++++++++++++++ \(listingtem)\n\n")
                        
                       
                        
                        
                        
                        
                        
                    }catch let error {
                        print(error)
                       
                    }

                    
                    
                }
                self.array_ChatLists = self.array_ChatLists.sorted(by: { $0.messages.last?.sentAt.dateValue() ?? Date() > $1.messages.last?.sentAt.dateValue() ?? Date() })
                
                self.dataSource.array_ChatLists = self.array_ChatLists
                
                
               
                
                DispatchQueue.main.async{
                    self.table_ChatList.reloadData()
                    self.tableView.reloadData()
                }
            }
        }
        
        
        
        
//        do {
//          let querySnapshot = try await db.collection(FIRESTORE_CHAT_PATH).whereField("chatsRef", arrayContains: "\(userId)")
//            .getDocuments()
//          for document in querySnapshot.documents {
//            print("\(document.documentID) => \(document.data())")
//          }
//        } catch {
//          print("Error getting documents: \(error)")
//        }

    }
    
    @IBAction func actionSend(_ sender:UIButton) {
        sendDataToFirebase(imgUrlString: "")
    }
    func sendDataToFirebase(imgUrlString: String){
        
        let chatRef = db.collection(FIRESTORE_CHAT_PATH).document("OWY7sSuJprqZ0chyELBy")
        let uuid = UUID().uuidString
        let messageData: [String: Any] = [
            "attachedImageUrl": "",
            "message": "Hi",
            "senderUserId": "194",
            "sentAt": Timestamp(date: Date()),
            "uuid": "\(uuid)"
          
          ]
        // Atomically add a new region to the "regions" array field.
        chatRef.updateData([
          "messages": FieldValue.arrayUnion([messageData])
        ])
        db.collection(FIRESTORE_CHAT_PATH).document("OWY7sSuJprqZ0chyELBy").updateData([
            "members.194.lastReadMessageUuid": "\(uuid)"])
       
    }
    
    //MARK: ******  PARSING *********
    
   
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2{
            return CGFloat((array_ChatLists.count * 100) )
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    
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
     @IBAction func actionMore(_ sender: UIButton){
        self.popUpMenu.showInView(self.view, title: "", message: "")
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
       
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: ChatSummaryTableViewController.self) {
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
class DataSource_ChatList: NSObject, UITableViewDataSource, UITableViewDelegate {

    var array_ChatLists =  [ChatDataMessage]()
    var parentVc: UIViewController!
    let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return  array_ChatLists.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "chatCell") as! BlockedUserTableViewCell
        
      
            let data = array_ChatLists[indexPath.row]
            let menbersId = data.memberIds
        let chatUserId = menbersId.first(where: { $0 != "\(userId)" } )
        
        if chatUserId != nil{
            if let userdata = data.members[chatUserId!] as? NSDictionary{
                cell.lbl_Username.text = "\(String(describing: userdata["firstName"]!)) \(String(describing: userdata["lastName"]!))"
                
                let profilePic = userdata["profilePictureUrl"] as! String
                if let url1 = URL(string: profilePic ) {
                    cell.imgView_User.af_setImage(
                        withURL: url1,
                        placeholderImage: UIImage(named: "avatar"),
                        filter: nil,
                        imageTransition: .crossDissolve(0.2)
                    )
                }
                else{
                    cell.imgView_User.image = UIImage(named: "avatar")
                }
            }
        }
            
        let messages = data.messages
        let lastMsg = messages?.last
        
        let date = lastMsg?.sentAt.dateValue()
        cell.lbl_Time.text = "date"
        cell.lbl_Message.text = lastMsg != nil ? lastMsg!.message : ""
        cell.lbl_UnreadCount.isHidden = data.unreadCount == 0
        cell.lbl_UnreadCount.text = "\(data.unreadCount)"
        
        
        cell.lbl_Message.font = data.unreadCount == 0 ? UIFont(name: "Helvetica", size: 14)! : UIFont(name: "Helvetica-Bold", size: 14)!
        if date != nil{
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss +zzzz"
            let dateStr = formatter.string(from: date!)
            if Calendar.current.isDateInToday(date!){
                formatter.dateFormat = "hh:mm a"
                
                    cell.lbl_Time.text = "\(formatter.string(from: date ?? Date()))"
                
            }
            else{
                formatter.dateFormat = "dd/MM/yy"// hh:mm a"
                
                    cell.lbl_Time.text = "\(formatter.string(from: date ?? Date()))"
                
            }
           
           
        }
        
        
        
      
        cell.selectionStyle = .none
        cell.imgView_User.addborder(radius: 30.0)
      
       
        cell.view_Outer.tag = indexPath.row
        cell.view_Outer.layer.cornerRadius = 10.0
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
      
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        
            return cell
      
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
       
        self.parentVc.view.endEditing(true)
        let chatTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPChatViewController") as! MPChatViewController
        chatTVC.isFromChatNow = false
        
        let data = array_ChatLists[(sender! as UITapGestureRecognizer).view!.tag]
        chatTVC.listingItem = data.listingItem
        
        let menbersId = data.memberIds
        let chatUserId = menbersId.first(where: { $0 != "\(userId)" } )
        chatTVC.memberId = chatUserId
        if chatUserId != nil{
                if let userdata = data.members[chatUserId!] as? NSDictionary{
                    chatTVC.memberData = userdata
                }
        }
        
        chatTVC.chatId = "\(data.documentId)"
        
        
        
        self.parentVc.navigationController?.pushViewController(chatTVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
    
        
        return 100
    }
  
  
    
    @IBAction func actionSelect(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
      
    }
}
extension MPChatSummaryTableViewController: PopUpMenuDelegate{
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
            break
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
extension MPChatSummaryTableViewController: MenuViewDelegate{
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
extension MPChatSummaryTableViewController: AlertViewDelegate{
    func onBackClicked() {
       
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        
    }
    
    
}
extension MPChatSummaryTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
   
    
}


}
