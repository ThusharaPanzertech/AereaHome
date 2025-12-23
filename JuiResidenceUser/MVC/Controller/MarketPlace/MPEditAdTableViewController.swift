//
//  MPEditAdTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 13/12/23.
//

import UIKit
import DropDown

class MPEditAdTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
  
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var collection_Images: UICollectionView!
    @IBOutlet weak var txt_ListingTitle: UITextField!
    @IBOutlet weak var txt_Condition: UITextField!
    @IBOutlet weak var lbl_ConditionTitle:UILabel!
    @IBOutlet weak var txt_Price: UITextField!
    @IBOutlet weak var txtViewDescription: UITextView!
    @IBOutlet weak var ht_images: NSLayoutConstraint!
    @IBOutlet weak var btn_Condition:UIButton!
    @IBOutlet weak var imgArrow_Condition:UIImageView!
    
    @IBOutlet var arr_Add: [UIView]!
    @IBOutlet var arr_TextFields: [UITextField]!
    var imageToUpload: UIImage!
    var selectedImageId = 0
    var selectedImageIndex = 0
    var isToDeleteAdImage = false
    var arr_Images = [UIImage]()
    var arr_AdConditions = [AdsType]()
    var adType    : MarketPlaceViewType!
    var ad: AdDetail!
    var imagePicker = UIImagePickerController()
    var selectedCategoryIndex = 0
    var selectedPickerIndex = 0
    var placeholder_Description = "Describe what you are selling and include any details buyer might be interested in"
    override func viewDidLoad() {
        super.viewDidLoad()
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
        
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        
        let layout3 =  UICollectionViewFlowLayout()
        layout3.minimumInteritemSpacing = 10
        layout3.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout3.scrollDirection = .vertical
        let cellWidth1 = (kScreenSize.width - 15)/CGFloat(2.0)
        let cellHt1 = 100
        let size1 = CGSize(width: CGFloat(cellWidth1), height: CGFloat(cellHt1))
        layout3.itemSize = size1
        collection_Images.collectionViewLayout = layout3
        
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        txtViewDescription.inputAccessoryView = toolbar
        txt_Price.inputAccessoryView = toolbar
        txt_Condition.inputAccessoryView = toolbar
        txtViewDescription.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        txtViewDescription.textColor = placeholderColor
        self.getAdConditions()
        self.setData()
        
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
    }
    @objc func done(){
        self.txtViewDescription.resignFirstResponder()
        self.view.endEditing(true)
       
       
    }
    func setData(){
        if self.ad.condition_info == nil{
            self.lbl_ConditionTitle.text = "Number of People"
            self.txt_Condition.placeholder = "Enter number"
            self.btn_Condition.isHidden = true
            self.imgArrow_Condition.isHidden = true
        }
        else{
            self.lbl_ConditionTitle.text = "Condition"
            self.txt_Condition.placeholder = "Please select"
            self.btn_Condition.isHidden = false
            self.imgArrow_Condition.isHidden = false
        }
        
        txt_ListingTitle.text = ad.title
        txt_Price.text =  ad.price
        if ad.condition_info != nil{
            txt_Condition.text = ad.condition_info.type
        }
        else if ad.members_count != nil{
            txt_Condition.text = "\(ad.members_count!)"
        }
        if ad.images.count > 0{
            for  (indx,data) in ad.images.enumerated(){
                if let url1 = URL(string: "\(kImageFilePath)/" + data.upload) {
                    self.downloadImage(from: url1, idx: indx)
                }
            }
            txtViewDescription.text = ad.notes
            txtViewDescription.textColor = textColor
           
        }
    }
     func downloadImage(from url: URL, idx: Int) {
       // print("Download Started")
        getData(from: url) { data, response, error in
            guard let data = data, error == nil else { return }
            print(response?.suggestedFilename ?? url.lastPathComponent)
           
            DispatchQueue.main.async() { [weak self] in
                self?.arr_Images.append(UIImage(data: data)!)
                if idx == self!.ad.images.count - 1{
                    self?.reloadCollection()
                   
                }
            }
        }
    }
    func reloadCollection(){
        let count = self.ad.images.count < 10 ? self.ad.images.count + 1 : self.ad.images.count
        let ht_Menu = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) ) * 82
        self.ht_images.constant = CGFloat(ht_Menu + 10)
        DispatchQueue.main.async {
            self.collection_Images.reloadData()
            self.tableView.reloadData()
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
       
        self.showBottomMenu()
        self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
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
        
    
    //MARK: ******  PARSING *********
    //MARK: AD CONDITIONS
    func getAdConditions(){
        ActivityIndicatorView.show("Loading")
        
       // let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0

        ApiService.mp_getAdTypes_Condition(service: API.kMP_GetAdCondition, parameters: ["property": propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdsTypeBase){
                   
                    
                     if response.response == 1 {
                        
                            
                                 self.arr_AdConditions = response.data
                                 
                             
                        
                     }
                     else{
                       
                         
                     }
                }
        }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //                         self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    //MARK: GET AD DETAIL
    func getAdDetail(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.mp_AdDetail(  parameters: ["user_id": userId, "id": ad.id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdDetailBase){
                   
                    
                     if response.response == 1 {
                        
                            
                         self.ad = response.data
                                 
                             
                        
                     }
                     else{
                       
                         
                     }
                }
        }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //                         self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    //MARK: SUBMIT AD
    func submitAd(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        
       
        
        
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        params.setValue("\(ad.id)", forKey: "id")
        if self.ad.condition_info != nil{
            params.setValue("2", forKey: "type")
            let condition = self.arr_AdConditions.first(where:{ $0.type == "\(txt_Condition.text!)"})
            if condition != nil{
                params.setValue("\(condition!.id)", forKey: "item_condition")
            }
        }
        else{
            params.setValue("1", forKey: "type")
            params.setValue(txt_Condition.text!, forKey: "members_count")
            
        }
        params.setValue(txt_ListingTitle.text!, forKey: "title")
        params.setValue(txtViewDescription.text!, forKey: "notes")
        params.setValue(txt_Price.text!, forKey: "price")
       
       
    

        ApiService.mp_UpdateAd( parameters: params as! [String : Any], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdSubmitBase){
                   
                    
                     if response.response == 1 {
                        
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Listing has been updated", okTitle: "Home", cancelTitle: "View Listings")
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
    
    func deleteAdImage(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.delete_MyAdImage(parameters: ["user_id": "\(userId)", "img_id": "\( self.selectedImageId)", "ref_id": "\(ad.id)"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FaceUpdateModal){
                    
                    
                    if response.response == 1 {
                        self.removeImage()
                        self.getAdDetail()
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
                                    
    func updateAdImage(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        let arr = [imageToUpload.jpegData(compressionQuality: 0.5)! as NSData as Data]
        ApiService.update_MyAdImage(imagedata: arr, parameters: ["user_id": "\(userId)", "ref_id": "\( self.ad.id)", "img_id": "\( self.selectedImageId)"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1 {
                         if let response = (result as? FaceUpdateModal){
                             
                             
                             if response.response == 1 {
                                 self.updateImage()
                                 self.getAdDetail()
                             }
                             else{
                                 self.displayErrorAlert(alertStr: "\(response.message)", title: "Oops")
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
    func addAdImage(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let arr = [imageToUpload.jpegData(compressionQuality: 0.5)! as NSData as Data]
        ApiService.add_MyAdImage(imagedata: arr, parameters: ["user_id": "\(userId)", "ref_id": "\( self.ad.id)", "img_id": "\( self.selectedImageId)"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1 {
                         if let response = (result as? FaceUpdateModal){
                             
                             
                             if response.response == 1 {
                                 self.updateImage()
                                 self.getAdDetail()
                             }
                             else{
                                 self.displayErrorAlert(alertStr: "\(response.message)", title: "Oops")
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
    func deleteAd(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.delete_MyAd(parameters: ["user_id": userId, "id": "\( self.ad.id)"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1 {
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Listing has been deleted", okTitle: "Home", cancelTitle: "View Listings")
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
    
    //MARK: DELETE AD IMAGE ALERT
    func showDeleteAdImageAlert(){
        
        let item = self.ad!
        
        let msg = IS_IPAD ?  "Are you sure you want to delete this image?" :  "Are you sure you want to\n delete this image?"
        
        self.isToDeleteAdImage = true
        alertView.delegate = self
        alertView.showInView(self.view_Background, title:msg, okTitle: "Yes", cancelTitle: "Back")
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2{
            return  ht_images.constant + 605
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    func showUnblockAlert(name : String){
        let msg = IS_IPAD ? "Are you sure you want to unblock \(name)?" : "Are you sure you want to\n unblock \(name)?"
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    
    //MARK: BUTTON ACTIONS
    @IBAction func actionUpdateItem(_ sender:UIButton) {
        if txt_ListingTitle.text == ""{
            self.displayErrorAlert(alertStr: "Please enter the listing title", title: "")
        }
        else if txt_Condition.text == ""{
            let msg = self.ad.members_count == nil ? "Please select the condition" : "Please enter the number of people"
            self.displayErrorAlert(alertStr: msg, title: "")
        }
        else if txt_Price.text == ""{
            self.displayErrorAlert(alertStr: "Please enter the price", title: "")
        }
        else if txtViewDescription.text == "" || txtViewDescription.textColor == placeholderColor || txtViewDescription.text == ""{
            self.displayErrorAlert(alertStr: "Please enter the description", title: "")
        }
        else{
            
            self.submitAd()

           
        }
    }
    @IBAction func actionCondition(_ sender:UIButton) {
        let dropDown_Unit = DropDown()
        dropDown_Unit.anchorView = sender // UIView or UIBarButtonItem
        if self.adType == .sell{
            dropDown_Unit.dataSource = arr_AdConditions.map { $0.type }
        }
        else{
            
        }
        dropDown_Unit.show()
        dropDown_Unit.selectionAction = { [unowned self] (index: Int, item: String) in
            txt_Condition.text = item
           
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
        
        var controller: UIViewController!
        for cntroller in self.navigationController!.viewControllers as Array {
            if cntroller.isKind(of: MarketPlaceTableViewController.self) {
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
           // UserDefaults.standard.removeObject(forKey: "AccessToken")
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
extension MPEditAdTableViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
   func numberOfSections(in collectionView: UICollectionView) -> Int {
       return 1
   }
   func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
      
       return
       arr_Images.count < 10 ? arr_Images.count + 1 : arr_Images.count
   }
   func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "addImageCell", for: indexPath) as! AddImageCollectionViewCell
          
           cell.view_Outer.tag = indexPath.item
           

           if indexPath.item < arr_Images.count{
               cell.btn_close.isHidden = false
               cell.img.image = arr_Images[indexPath.item]
           }
           else{
               cell.img.image = UIImage(named: "add_img")
               cell.btn_close.isHidden = true
           }
           
           cell.btn_Image.tag = indexPath.row
           cell.btn_Image.addTarget(self, action: #selector(self.actionSelectImage(_:)), for: .touchUpInside)
           
           cell.btn_close.tag = indexPath.row
           cell.btn_close.addTarget(self, action: #selector(self.actionRemoveImage(_:)), for: .touchUpInside)
         
           return cell
       
   }
   
    @IBAction func actionRemoveImage(_ sender: UIButton){
        self.selectedImageIndex = sender.tag
        self.selectedImageId = ad.images[sender.tag].id
        self.showDeleteAdImageAlert()
    }
    func removeImage(){
        if selectedImageIndex < arr_Images.count{
            arr_Images.remove(at: selectedImageIndex)
        }
        let count = arr_Images.count < 10 ? arr_Images.count + 1 : arr_Images.count
        let ht_Menu = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) ) * 82
        ht_images.constant = CGFloat(ht_Menu + 10)
        DispatchQueue.main.async {
            self.collection_Images.reloadData()
            self.tableView.reloadData()
        }
    }
    func updateImage(){
        
       
        if selectedPickerIndex < arr_Images.count{

            arr_Images[selectedPickerIndex] = imageToUpload
         //   arr_Images.insert(imageToUpload, at: selectedPickerIndex)

          
        }
        else{
            
            arr_Images.append(imageToUpload)
            
        }
        let count = arr_Images.count < 10 ? arr_Images.count + 1 : arr_Images.count
        let ht_Menu = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) ) * 82
        ht_images.constant = CGFloat(ht_Menu + 10)
        DispatchQueue.main.async {
            self.collection_Images.reloadData()
            self.tableView.reloadData()
        }
    }
    @IBAction func actionSelectImage(_ sender: UIButton){
        if sender.tag < arr_Images.count{
            self.selectedImageId = ad.images[sender.tag].id
        }
        self.view.endEditing(true)
        self.selectedPickerIndex = sender.tag
       
        DispatchQueue.main.async {
            self.alertView_upload.delegate = self
            self.alertView_upload.showInView(self.view_Background)
        }
        
        
        /*
        
        let alert = UIAlertController(title: "Photo Upload", message: "Please Select an Option", preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Camera", style: .default , handler:{ (UIAlertAction)in
            self.openCamera()
        }))
        
        alert.addAction(UIAlertAction(title: "Photo Library", style: .default , handler:{ (UIAlertAction)in
            self.openPhotoLibrary()
        }))

        alert.addAction(UIAlertAction(title: "Cancel", style: .default , handler:{ (UIAlertAction)in
            self.dismissPicker()
        }))
        
        //uncomment for iPad Support
        //alert.popoverPresentationController?.sourceView = self.view

        self.present(alert, animated: true, completion: {
            print("completion block")
        })
         */
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      
        
            let cellWidth1 = (kScreenSize.width - 80)/CGFloat(3.0)

            // let size1 = CGSize(width:
                           //     layout3.itemSize = size
            let size = CGSize(width: cellWidth1, height: 82)
            return size
       
        
    }
 
    
   func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
       
   }
   
     
    func dismissPicker(){
        imagePicker.dismiss(animated: true, completion: nil)
    }
    //MARK: Open Camera / Gallery
    func openCamera(){
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
        else{
            self.displayErrorAlert(alertStr: "You don't have camera", title: "")
        }
    }
    
    func openPhotoLibrary(){
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        self.present(imagePicker, animated: true, completion: nil)
    }
   
}
extension MPEditAdTableViewController: PopUpMenuDelegate{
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
extension MPEditAdTableViewController: MenuViewDelegate{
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
extension MPEditAdTableViewController: AlertViewDelegate{
    func onBackClicked() {
        if isToDeleteAdImage == true{
            isToDeleteAdImage = false
        }
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        if isToDeleteAdImage == true{
            self.deleteAdImage()
        }
    }
    
    
}
extension MPEditAdTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
    var controller: UIViewController!
    for cntroller in self.navigationController!.viewControllers as Array {
        if cntroller.isKind(of: MarketPlaceTableViewController.self) {
            controller = cntroller
            break
        }
    }
    if controller != nil{
        self.navigationController!.popToViewController(controller, animated: true)
    }
    else{
        let marketPlaceTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MarketPlaceTableViewController") as! MarketPlaceTableViewController
        self.navigationController?.pushViewController(marketPlaceTVC, animated: true)
    }
    
}


}

extension MPEditAdTableViewController: UITextFieldDelegate{
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

}
extension  MPEditAdTableViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage
         imageToUpload  = choosenImage
        
        
        if selectedPickerIndex < arr_Images.count{

           

            print(self.arr_Images)
            self.updateAdImage()
        }
        else{
            
           
            self.addAdImage()
        }
        picker.dismiss(animated: true, completion: nil)
        
        
        let count = arr_Images.count < 10 ? arr_Images.count + 1 : arr_Images.count
        let ht_Menu = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) ) * 82
        ht_images.constant = CGFloat(ht_Menu + 10)
        DispatchQueue.main.async {
            self.collection_Images.reloadData()
            self.tableView.reloadData()
        }
    }
}
extension MPEditAdTableViewController: UITextViewDelegate{
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
       // textView.backgroundColor = .white
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = placeholder_Description
               textView.textColor = placeholderColor
          //  textView.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
           }
        else{
         //   textView.backgroundColor = .white
        }
    }
}
extension MPEditAdTableViewController: UploadOptionsViewDelegate{
    func onCameraClicked() {
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
        else{
            self.displayErrorAlert(alertStr: "You don't have camera", title: "")
        }
    }
    
    func onGalleryClicked() {
        imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
        imagePicker.delegate = self
        imagePicker.allowsEditing = true
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    
}
