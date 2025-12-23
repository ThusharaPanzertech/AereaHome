//
//  CreditCardListTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 17/10/23.
//

import UIKit
import DropDown
import OmiseSDK
class CreditCardListTableViewController: BaseTableViewController {
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var array_OmiseCards = [OmiseCardInfo]()
    var defaultOmiseCard: OmiseCardInfo!
    var defaultCardId = ""
    var selectedCardId = ""
    var cardIdToDelete  = ""
    var selectedCard: OmiseCardInfo!
    var delegate: CardSelectedDelegate!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var table_CardList: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var lbl_NoRecords: UILabel!
    @IBOutlet weak var view_NewCard: UIView!
    var dataSource = DataSource_CardList()
    var filePath = ""
    var selectedIndex = 0
    override func viewDidLoad() {
        super.viewDidLoad()
       // self.listUserCards()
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
       
        table_CardList.dataSource = dataSource
        table_CardList.delegate = dataSource
        dataSource.parentVc = self
       
        view_NewCard.layer.cornerRadius = 25.0
        view_NewCard.layer.masksToBounds = true
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
     
        if defaultOmiseCard != nil{
            self.defaultCardId = self.defaultOmiseCard.id
        }
        DispatchQueue.main.async {
            self.dataSource.array_Cards = self.array_OmiseCards
            self.table_CardList.reloadData()
            
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        lbl_NoRecords.isHidden = true
        
        self.showBottomMenu()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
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
    func showDeleteCardAlert(){
        alertView.delegate = self
        let msg = IS_IPAD ?"Are you sure you want to delete the following card " : "Are you sure you want to\n delete the following card "
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    func showMoreOptions(sender: UIButton){
        let dropDown = DropDown()
        dropDown.anchorView = sender // UIView or UIBarButtonItem
        dropDown.dataSource = ["Set as default", "Delete"]
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if index == 0{
                let cardid = self.array_OmiseCards[sender.tag].id
               
                self.setCardAsDefault_Customer(cardId: cardid)
            }
            else{
                self.cardIdToDelete = self.array_OmiseCards[sender.tag].id
                self.showDeleteCardAlert()
            }
        }
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.facilities_bg ?? ""
        
        return imgdefault
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            return CGFloat(60 * array_OmiseCards.count + 340)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    @IBAction func actionAddNewCard(_ sender: UIButton){
       
    }
    //MARK: ******  PARSING *********
   
    func listUserCards(){
        lbl_NoRecords.isHidden = true
       
            let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
            
            let username = OMISE_SECRET_KEY
            let password = ""
            let loginString = "\(username):\(password)"

            guard let loginData = loginString.data(using: String.Encoding.utf8) else {
                return
            }
            let base64LoginString = loginData.base64EncodedString()

            
            let url = URL(string: "https://api.omise.co/customers/\(custId)/cards")!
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
                            let card = self.array_OmiseCards.first(where:{ $0.id == "\(defaultCardId)"})
                            if card != nil{
                                self.defaultOmiseCard = card
                                DispatchQueue.main.async {
                                    self.dataSource.array_Cards = self.array_OmiseCards
                                    self.table_CardList.reloadData()
                                    
                                }
                            }
                            
                        }
                        else{
                            self.lbl_NoRecords.isHidden = false
                        }
                    }
                   
                }
                print("responseString = \(responseString)")
            }

            task.resume()
            
            
        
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
    //MARK: ******  PARSING *********
    func getOPN_Customer(){
      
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
                                let defaultCardId = response.data.default_card
                                var card = self.array_OmiseCards.first(where:{ $0.id == "\(defaultCardId)"})
                                if card != nil{
                                    self.defaultOmiseCard = card
                                    self.defaultCardId = card!.id
                                    DispatchQueue.main.async {
                                        self.dataSource.array_Cards = self.array_OmiseCards
                                        self.table_CardList.reloadData()
                                        
                                    }
                                }
                                else{
//                                    self.defaultOmiseCard = self.array_OmiseCards[0]
//                                    card = self.array_OmiseCards[0]
                                    DispatchQueue.main.async {
                                        self.dataSource.array_Cards = self.array_OmiseCards
                                        self.table_CardList.reloadData()
                                        
                                    }
                                }
                                
                            }
                            else{
                                DispatchQueue.main.async {
                                    self.dataSource.array_Cards = self.array_OmiseCards
                                    self.table_CardList.reloadData()
                                    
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
    func setCardAsDefault_Customer(cardId: String){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
        ApiService.setDefaultCard_OPNCustomer(parameters: ["user_id":userId, "user_opn_id": custId, "card_opn_id": cardId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? OPNCustomerBase){
                    if response.response ==  1{
                       

                        self.defaultCardId = cardId
                        DispatchQueue.main.async {
                           
                            
                                self.alertView_message.delegate = self
                                self.alertView_message.showInView(self.view_Background, title: "Default Card updated", okTitle: "Home", cancelTitle: "View Cards List")
                           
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
    func destroyCard_Customer(cardId: String){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let custId = UserInfoModalBase.currentUser?.data.user.userinfo.opn_id ?? ""
        ApiService.destroyCard_OPNCustomer(parameters: ["user_id":userId, "user_opn_id": custId, "card_opn_id": cardId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? OPNCustomerBase){
                    if response.response ==  1{
                       

                        if self.selectedCardId == cardId{
                            self.selectedCard = nil
                        }
                        if self.defaultCardId == cardId{
                            self.defaultOmiseCard = nil
                        }
                        
                        DispatchQueue.main.async {
                           
                            
                                self.alertView_message.delegate = self
                                self.alertView_message.showInView(self.view_Background, title: "Card deleted", okTitle: "Home", cancelTitle: "View Cards List")
                           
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
    //MARK: MENU ACTIONS
    @IBAction func actionAddCard(_ sender: UIButton){
        let omiseSDK = OmiseSDK(publicKey: OMISE_PUBLIC_KEY)
        omiseSDK.presentCreditCardPayment(
          from: self,
          countryCode: "SG", // if `nil` it will use country from Capability API
          handleErrors: true,  // by default `true`
          delegate: self
        )
//            let creditCardView = CreditCardFormViewController.makeCreditCardFormViewController(withPublicKey: OMISE_PUBLIC_KEY)
//            creditCardView.delegate = self
//            creditCardView.handleErrors = true
//            
//            present(creditCardView, animated: true, completion: nil)
        }
    @IBAction func actionBackPressed(_ sender:UIButton) {
        if self.selectedCard != nil{
            self.delegate.cardSelected(selectedCard: self.selectedCard)
        }
        self.navigationController?.popViewController(animated: true)
    }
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
//UserDefaults.standard.set(nil, forKey: kUserDetails)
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
class DataSource_CardList: NSObject, UITableViewDataSource, UITableViewDelegate {
    
    var parentVc: UIViewController!
    var filePath = ""
    var array_Cards = [OmiseCardInfo]()
    
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Cards.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cardCell") as! CardInfoTableViewCell
        let card = array_Cards[indexPath.row]
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 5.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 8
        cell.lbl_CardNo.text = "Ending with \(card.last_digits)"
        let imgname = card.brand == "Master" ? "master" :
        card.brand == "Visa" ? "visa" :
        card.brand == "JCB" ? "jcb" :
        card.brand == "Amex" ? "amex" : "card"
        cell.img_Card.image = UIImage(named:  imgname)
        cell.btn_More.tag = indexPath.row
        cell.view_Outer.tag = indexPath.row
       // cell.btn_More.layer.cornerRadius = 14.0
       // cell.btn_More.layer.borderColor = themeColor.cgColor
       // cell.btn_More.layer.borderWidth = 1.0
        cell.btn_More.addTarget(self, action: #selector(self.actionMore(_:)), for: .primaryActionTriggered)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        
        if card.id == (self.parentVc as! CreditCardListTableViewController).defaultCardId && card.id == (self.parentVc as! CreditCardListTableViewController).selectedCardId{
            cell.lbl_Defaulto.isHidden  = false
            cell.lbl_Selected.isHidden = false
            cell.leading_Space.constant = 95
        }
        else if card.id == (self.parentVc as! CreditCardListTableViewController).defaultCardId {
            cell.lbl_Defaulto.isHidden  = false
            cell.lbl_Selected.isHidden = true
           
        }
        else if card.id ==  (self.parentVc as! CreditCardListTableViewController).selectedCardId{
            cell.lbl_Defaulto.isHidden  = true
            cell.lbl_Selected.isHidden = false
            cell.leading_Space.constant = 20
        }
        else{
            cell.lbl_Defaulto.isHidden  = true
            cell.lbl_Selected.isHidden = true
        }
        
            return cell
      
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let card = array_Cards[indexPath.row]
        if card.id ==  (self.parentVc as! CreditCardListTableViewController).defaultCardId ||  card.id ==  (self.parentVc as! CreditCardListTableViewController).selectedCardId{
            return 95
        }
       
        else{
            return 60
            
        }
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
       
        let card = array_Cards[(sender! as UITapGestureRecognizer).view!.tag]
        (self.parentVc as! CreditCardListTableViewController).selectedCard = card
        (self.parentVc as! CreditCardListTableViewController).selectedCardId = card.id
        (self.parentVc as! CreditCardListTableViewController).table_CardList.reloadData()
        
    }
    @IBAction func actionMore(_ sender: UIButton){
        (self.parentVc as! CreditCardListTableViewController).showMoreOptions(sender: sender)
        (self.parentVc as! CreditCardListTableViewController).selectedIndex = sender.tag

    }
}

extension CreditCardListTableViewController: PopUpMenuDelegate{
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
extension CreditCardListTableViewController: MenuViewDelegate{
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
extension CreditCardListTableViewController: AlertViewDelegate{
    func onBackClicked() {
       
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        self.destroyCard_Customer(cardId: self.cardIdToDelete)
    }
    
    
}
extension CreditCardListTableViewController: MessageAlertViewDelegate{
    func onHomeClicked() {
       
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    func onListClicked() {
        self.getOPN_Customer()
        
    }
    
}
//extension CreditCardListTableViewController: CreditCardFormViewControllerDelegate {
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
extension CreditCardListTableViewController: ChoosePaymentMethodDelegate {
    func choosePaymentMethodDidComplete(with source: Source) {
        self.dismiss(animated: true)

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
