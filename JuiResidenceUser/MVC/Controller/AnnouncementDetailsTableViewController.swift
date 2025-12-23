//
//  AnnouncementDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/08/21.
//

import UIKit
import DropDown
class AnnouncementDetailsTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var ht_TextView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
   // @IBOutlet weak var imgView_Announcement: UIImageView!
    @IBOutlet weak var lbl_Subject: UILabel!
    @IBOutlet weak var lbl_Date: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var lbl_Notes: UILabel!
    @IBOutlet weak var txt_Notes: UITextView!

    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_DataBackground: UIView!
    @IBOutlet weak var collection_Images: UICollectionView!
    var arr_FilePath = [String]()
    var height_Cell = 550
    var announcement: ViewStatusList!
    var updateStatus: Bool!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUpUI()
        ((kAppDelegate.window?.rootViewController as! UINavigationController).viewControllers.first as! HomeTableViewController).getUserInfo()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        txt_Notes.backgroundColor = UIColor.white

        lbl_SwitchProperty.text = kCurrentUnitName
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
    func isValidHtmlString(_ value: String) -> Bool {
        if value.isEmpty {
            return false
        }
        return (value.range(of: "<(\"[^\"]*\"|'[^']*'|[^'\">])*>", options: .regularExpression) != nil)
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.announcement_bg ?? ""
        return imgdefault
    }
    func setUpUI(){
        collection_Images.dataSource = self
        collection_Images.delegate = self
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 15
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = 60
        let size = CGSize(width: cellWidth, height: 60)
        layout.itemSize = size
        collection_Images.collectionViewLayout = layout
        
        view_DataBackground.layer.cornerRadius = 10.0
        view_DataBackground.layer.masksToBounds = true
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
        lbl_Notes.layer.cornerRadius = 8.0
        lbl_Notes.layer.masksToBounds = true
        
        txt_Notes.layer.cornerRadius = 8.0
        txt_Notes.layer.masksToBounds = true
        
        
        
        lbl_Subject.text = announcement.announcement.title
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let date = formatter.date(from: announcement.created_at)
        formatter.dateFormat = "dd/MM/yy"
        lbl_Date.text = formatter.string(from: date ?? Date())
        formatter.dateFormat = "hh:mm a"
        lbl_Time.text = formatter.string(from: date ?? Date())
        arr_FilePath.removeAll()
        if announcement.announcement.upload != ""{
            arr_FilePath.append(announcement.announcement.upload)
        }
        if announcement.announcement.upload_2 != ""{
            arr_FilePath.append(announcement.announcement.upload_2)
        }
        if announcement.announcement.upload_3 != ""{
            arr_FilePath.append(announcement.announcement.upload_3)
        }
        if announcement.announcement.upload_4 != ""{
            arr_FilePath.append(announcement.announcement.upload_4)
        }
        if announcement.announcement.upload_5 != ""{
            arr_FilePath.append(announcement.announcement.upload_5)
        }
        DispatchQueue.main.async {
            self.collection_Images.reloadData()
        }
        
      
//        let imgAnnouncement = announcement.announcement.upload
//        if imgAnnouncement != ""{
//        if let url = URL(string: "\(kImageFilePath)/" + imgAnnouncement) {
//            self.imgView_Announcement.af_setImage(withURL: url)
//        }
//        }
       
        
        
        if self.updateStatus != nil{
            if self.updateStatus == true{
                self.updateViewStatus()
            }
        }
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        
        let htmlData = NSString(string:"\(announcement.announcement.notes)\n").data(using: String.Encoding.unicode.rawValue)
         
         let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
         
         let attributedString = try! NSMutableAttributedString(data: htmlData!, options: options, documentAttributes: nil)
         
         attributedString.addAttribute(NSAttributedString.Key.font,
                                       value: UIFont(name: "Helvetica", size: 16.0)!,
                                       range: NSRange(location: 0, length: attributedString.length))
         attributedString.addAttribute(NSAttributedString.Key.foregroundColor,
                                       value: UIColor.black,
                                       range: NSRange(location: 0, length: attributedString.length))
         
        var height_subject: CGFloat!
        var height_notes: CGFloat!
        if isValidHtmlString(announcement.announcement.notes) == true{
        lbl_Notes.attributedText = attributedString
          //  height_notes =  attributedString.height(containerWidth: kScreenSize.width - 70)
            txt_Notes.attributedText = attributedString
            height_notes =  attributedString.height(containerWidth: kScreenSize.width - 70)
            ht_TextView.constant = height_notes + 20
        }
        else{
            lbl_Notes.text = "\(announcement.announcement.notes)"
            txt_Notes.text = announcement.announcement.notes

            height_notes = self.heightForView(text:"\(announcement.announcement.notes)\n\n" , font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 70)
            ht_TextView.constant = height_notes 
        }
        height_subject = self.heightForView(text:"\(announcement.announcement.title)" , font:UIFont(name: "Helvetica-Bold", size: 20.0)!, width:kScreenSize.width - 60)
       
        
        
        height_Cell = Int(560 + height_notes + height_subject)
        DispatchQueue.main.async {
        
        self.tableView.reloadData()
        }
    }
    override func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.font = font
        label.text = text
        
        label.sizeToFit()
        return label.frame.height
    }
    func updateViewStatus(){
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.update_AnnouncementViewStatus(parameters: ["user": userId, "id": announcement.announcement.id]) { status, result, error in
            if status  && result != nil{
                ((kAppDelegate.window?.rootViewController as! UINavigationController).viewControllers.first as! HomeTableViewController).getUserInfo()
                }
        
            else if error != nil{
               
            }
            else{
              
            }
        }
      
    }
    @IBAction func actionShowPhoto(_ sender: UIButton){
        
        let file = arr_FilePath[sender.tag]
        let arr = file.components(separatedBy: ".")
        if arr.count > 0{
            let fileextension = arr.last
            if fileextension == "pdf"{
               
                
                let urlString =   "\(kImageFilePath)/\(file)"
                let urlRequest = URLRequest(url: URL(string: urlString)!)
                // Create web view controller.
                 
                let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
                webVC.urlString = urlString
                self.navigationController?.pushViewController(webVC, animated: true)
                
                
            }
            else if fileextension == "png" ||  fileextension == "jpg" ||  fileextension == "jpeg"{
                if let url = URL(string: "\(kImageFilePath)/" + file) {
                    let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
                    var arr = [String]()
                    
                        arr.append("\(kImageFilePath)/" + file)
                            
                        
                       
                   
                    imgPreviewVC.modalPresentationStyle = .fullScreen
                    imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
                    imgPreviewVC.index = 0//sender.tag
                    self.present(imgPreviewVC, animated: false, completion: nil)
                }
            }
        }
        
        
      
        }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.row{
        case 0:
            return super.tableView(tableView, heightForRowAt: indexPath)
        case 1:
            
           return CGFloat(height_Cell)
            
            
            
            
        default:
            return super.tableView(tableView, heightForRowAt: indexPath)
        }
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
        //    UserDefaults.standard.set(nil, forKey: kUserDetails)
            kAppDelegate.updateLogoutLogs()
            kAppDelegate.setLogin()
        }))
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { action in
           
        }))
        self.present(alert, animated: true, completion: nil)
    }
    @IBAction func actionAnnouncement(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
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
extension NSAttributedString {

    func height(containerWidth: CGFloat) -> CGFloat {

        let rect = self.boundingRect(with: CGSize.init(width: containerWidth, height: CGFloat.greatestFiniteMagnitude),
                                     options: [.usesLineFragmentOrigin, .usesFontLeading],
                                     context: nil)
        return ceil(rect.size.height)
    }

    func width(containerHeight: CGFloat) -> CGFloat {

        let rect = self.boundingRect(with: CGSize.init(width: CGFloat.greatestFiniteMagnitude, height: containerHeight),
                                     options: [.usesLineFragmentOrigin, .usesFontLeading],
                                     context: nil)
        return ceil(rect.size.width)
    }
}
extension AnnouncementDetailsTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return  arr_FilePath.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "imageCell", for: indexPath) as! ImageCollectionViewCell
        cell.btn_img.tag = indexPath.item
        
        let file = arr_FilePath[indexPath.item]
        let arr = file.components(separatedBy: ".")
        if arr.count > 0{
            let fileextension = arr.last
            if fileextension == "pdf"{
                cell.view_img.image = UIImage(named: "pdf")
            }
            else if fileextension == "png" ||  fileextension == "jpg" ||  fileextension == "jpeg"{
                if let url = URL(string: "\(kImageFilePath)/" + file) {
                    cell.view_img.af_setImage(withURL: url)
                }
            }
        }
        
        cell.btn_img.addTarget(self, action:  #selector(self.actionShowPhoto(_:)), for: .primaryActionTriggered)
        
        

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
}
   
extension AnnouncementDetailsTableViewController: PopUpMenuDelegate{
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
extension AnnouncementDetailsTableViewController: MenuViewDelegate{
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
