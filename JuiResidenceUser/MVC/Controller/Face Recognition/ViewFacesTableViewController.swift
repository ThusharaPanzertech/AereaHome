//
//  ViewFacesTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 15/03/22.
//

import UIKit
import CoreImage
import DropDown
//var arrFaceImages = [UIImage]()
//var arrFaceImages = [[String: Any]]()
class ViewFacesTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var collectionHt : NSLayoutConstraint!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_NoPicture: UILabel!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Face: UIView!
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    var face_id = 0
    var isToDelete = false
 //   @IBOutlet weak var btn_Submit: UIButton!
    var arr_FaceIds = [FaceIds]()
    var array_SubmissionTypes = [FaceSubmissionOption]()
//    @IBOutlet weak var btn_AddFace: UIButton!
//    @IBOutlet weak var btn_AddPhoto: UIButton!
//    @IBOutlet weak var btn_ReplacePhoto: UIButton!
//
    @IBOutlet weak var collection_Faces: UICollectionView!
    var selectedIndex = -1
    var isToReplace = false
    var imagePicker = UIImagePickerController()
    var chosenImage = UIImage()
    var isToUpdateFaceImage :  Bool!
    var image_Face: UIImage!
    var context = CIContext(options: nil)
    override func viewDidLoad() {
        super.viewDidLoad()
        self.getSubmissionType()
        lbl_Title.text = "Facial Recognition Registration"
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
        view_Face.layer.cornerRadius = 25.0
        view_Face.layer.masksToBounds = true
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
        isToUpdateFaceImage = false
     //   imgView_Face.isHidden = true
    
       /* let facePic = UserInfoModalBase.currentUser?.data.moreInfo.face_picture ?? ""
        if facePic != ""{
        if let url1 = URL(string: "\(kImageFilePath)/" + facePic) {
           // self.imgView_Profile.af_setImage(withURL: url1)
           // self.imgView_Face.isHidden = false
            downloadFaceImage(from: url1)
            collection_Faces.isHidden = false
            self.lbl_NoPicture.isHidden = true
         /*   self.imgView_Face.af_setImage(
                        withURL: url1,
                        placeholderImage: UIImage(named: "avatar"),
                        filter: nil,
                        imageTransition: .crossDissolve(0.2)
                    )
        */
            self.btn_AddFace.isHidden = true
            self.btn_AddPhoto.isHidden = false
            self.btn_ReplacePhoto.isHidden = false
          //  self.btn_Submit.setTitle("Replace Photo", for: .normal)
        }
        }*/
//        else{
//            lbl_NoPicture.isHidden = false
//            collection_Faces.isHidden = true
//
//            self.btn_AddFace.isHidden = false
//            self.btn_AddPhoto.isHidden = true
//            self.btn_ReplacePhoto.isHidden = true
//        }
        
       
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width - 70)/CGFloat(2.0)
        let size = CGSize(width: cellWidth, height: cellWidth * 1.09)
        layout.itemSize = size
        collection_Faces.collectionViewLayout = layout
        DispatchQueue.main.async {
        self.collection_Faces.reloadData()
        }
    }
    /*func downloadFaceImage(from url: URL) {
        print("Download Started")
        getData(from: url) { data, response, error in
            guard let data = data, error == nil else { return }
            print(response?.suggestedFilename ?? url.lastPathComponent)
            print("Download Finished")
            // always update the UI from the main thread
            DispatchQueue.main.async() { [weak self] in
                let img = UIImage(data: data)!
                var flag = false
                for data in arrFaceImages{
                    let image = data["image"] as! UIImage
                    if image.pngData() == img.pngData(){
                        flag = true
                        break
                    }
                }
                if flag == false{
                    arrFaceImages.append(["image": UIImage(data: data)! , "name": "Ownself"])
                  //  arrFaceImages.append(UIImage(data: data)!)
                    self!.collection_Faces.reloadData()
                    self?.tableView.reloadData()
                }
            }
        }
    }*/
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.showBottomMenu()
        lbl_SwitchProperty.text = kCurrentUnitName
        self.isToReplace = false
        DispatchQueue.main.async() {
            let rowCount = self.arr_FaceIds.count / 2 + self.arr_FaceIds.count % 2
            
            self.collectionHt.constant = CGFloat(190 * rowCount) + 10

            self.collection_Faces.reloadData()
            self.tableView.reloadData()
        }
        
        if  UserInfoModalBase.currentUser?.data.faceids != nil{
         if (UserInfoModalBase.currentUser?.data.faceids.count)! > 0{
             collection_Faces.isHidden = false
             self.lbl_NoPicture.isHidden = true
//             self.btn_AddFace.isHidden = true
//             self.btn_AddPhoto.isHidden = false
//             self.btn_ReplacePhoto.isHidden = false
             self.arr_FaceIds = (UserInfoModalBase.currentUser?.data.faceids)!
             DispatchQueue.main.async {
                 self.collection_Faces.reloadData()
                 self.tableView.reloadData()
             }
             }
         else{
             lbl_NoPicture.isHidden = false
             collection_Faces.isHidden = true
             
//             self.btn_AddFace.isHidden = false
//             self.btn_AddPhoto.isHidden = true
//             self.btn_ReplacePhoto.isHidden = true
         }
        
         }
        else{
            lbl_NoPicture.isHidden = false
            collection_Faces.isHidden = true
            
//            self.btn_AddFace.isHidden = false
//            self.btn_AddPhoto.isHidden = true
//            self.btn_ReplacePhoto.isHidden = true
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            let rowCount = arr_FaceIds.count / 2 + arr_FaceIds.count % 2
            
            self.collectionHt.constant = CGFloat((190 * rowCount) + (10 * rowCount))

            return self.collectionHt.constant + 340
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
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.facial_reg_bg ?? ""
        
        return imgdefault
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
    @IBAction func actionEdit(_ sender: UIButton) {
        self.view.endEditing(true)
        DispatchQueue.main.async {
            self.alertView_upload.delegate = self
            self.alertView_upload.showInView(self.view_Background)
        }
        
       /* self.view.endEditing(true)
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
        })*/
    }
    func dismissPicker(){
        imagePicker.dismiss(animated: true, completion: nil)
    }
    func showDeleteAlert(){
        isToDelete = true
        alertView.delegate = self
        let msg = IS_IPAD ? "Are you sure you want to delete the following face id?" : "Are you sure you want to\n delete the following\n face id?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
      
    }
    //MARK: Open Camera / Gallery
    func openCamera(){
        if(UIImagePickerController .isSourceTypeAvailable(UIImagePickerController.SourceType.camera)){
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            imagePicker.cameraDevice = .front
            self.imagePicker.cameraViewTransform = .identity;
            self.imagePicker.cameraViewTransform =  self.imagePicker.cameraViewTransform.scaledBy(x: -1, y: 1)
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
    @IBAction func actionUpdateFace(_ sender: UIButton){
        if sender.currentTitle == "Add Photo"{
        let faceRegisterTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "FaceRegisterTableViewController") as! FaceRegisterTableViewController
        faceRegisterTVC.faceDelegate = self
        self.navigationController?.pushViewController(faceRegisterTVC, animated: true)
        }
        else if sender.currentTitle == "Submit"{
            self.updateFaceImage()
        }
        else{
            let alert = UIAlertController(title: "Existing photo will be deleted. Tap \"OK\" to continue or \"Cancel\" to go back.", message: "", preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { action in
                self.deleteFaceImage()
//                let faceRegisterTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "FaceRegisterTableViewController") as! FaceRegisterTableViewController
//                faceRegisterTVC.faceDelegate = self
//                self.navigationController?.pushViewController(faceRegisterTVC, animated: true)
            }))
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { action in
                self.navigationController?.popViewController(animated: true)
            }))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    @IBAction func actionAddFace(_ sender: UIButton){
        let faceRegisterTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "FaceRegisterTableViewController") as! FaceRegisterTableViewController
        faceRegisterTVC.faceDelegate = self
        self.navigationController?.pushViewController(faceRegisterTVC, animated: true)
    }
    @IBAction func actionAddPhoto(_ sender: UIButton){
        let faceRegisterTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "FaceRegisterTableViewController") as! FaceRegisterTableViewController
        faceRegisterTVC.faceDelegate = self
        self.navigationController?.pushViewController(faceRegisterTVC, animated: true)
    }
    @IBAction func actionReplacePhoto(_ sender: UIButton){
        
        if selectedIndex == -1 && self.isToReplace == false{
            self.isToReplace = true
            DispatchQueue.main.async {
                self.collection_Faces.reloadData()
            }
        } 
        else if  selectedIndex == -1 && self.isToReplace == true{
            self.displayErrorAlert(alertStr: "", title: "Please select the image to delete")
        }
        else{
            let alert = UIAlertController(title: "Existing photo will be deleted. Tap \"OK\" to continue or \"Cancel\" to go back.", message: "", preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { [self] action in
                self.deleteFaceImage()
//                let faceRegisterTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "FaceRegisterTableViewController") as! FaceRegisterTableViewController
//                faceRegisterTVC.selectedIndex = self.selectedIndex
//                faceRegisterTVC.faceId = self.arr_FaceIds[self.selectedIndex]
//                self.navigationController?.pushViewController(faceRegisterTVC, animated: true)
            }))
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { action in
                self.navigationController?.popViewController(animated: true)
            }))
            self.present(alert, animated: true, completion: nil)
            
            
            
            
            
           
        }
        
    }
    
    
   
    //MARK: ******  PARSING *********
    func getSubmissionType(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.user.id  ?? 0
        ApiService.get_FaceSubmissionType(parameters: ["user":propertyId ?? "1"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let resp = (result as? FaceSubmissionOptionsModalBase){
                    if resp.response == true{
                        self.array_SubmissionTypes = resp.data
                    }
                    DispatchQueue.main.async {
                        self.collection_Faces.reloadData()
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
    func deleteFaceImage(){
        ActivityIndicatorView.show("Loading")
          let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let faceId = self.face_id//self.arr_FaceIds[self.selectedIndex].id
        ApiService.deleteFacePicture_User_With(parameters: ["user_id": "\(userId)", "face_id" : faceId ?? 0]) { status, result, error in
            
        
            self.isToDelete  = false
            
         
              ActivityIndicatorView.hiding()
              if status  && result != nil{
                  if let responseBase = (result as? FaceUpdateModal){
                      if responseBase.response == 1{
                         
                          let alert = UIAlertController(title: responseBase.message, message: "", preferredStyle: UIAlertController.Style.alert)
                          alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                              self.navigationController?.popToRootViewController(animated: true)
                          }))
                          
                          self.present(alert, animated: true, completion: nil)
                     
                      }
                      else{
                          self.displayErrorAlert(alertStr: "", title: responseBase.message)
                      }
                  }
          }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
          }
    }
    func updateFaceImage(){
     /*   ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.updateFacePicture_User_With(facePic: self.image_Face.jpegData(compressionQuality: 0.5)! as NSData as Data, parameters: ["user": "\(userId)"], completion: { status, result, error in
            
       
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let responseBase = (result as? FaceUpdateModal){
                    if responseBase.response == 1{
                        self.image_Face = UIImage()
                        self.btn_Submit.setTitle("Replace Photo", for: .normal)
                        self.btn_Edit.isHidden = true
                        let alert = UIAlertController(title: responseBase.message, message: "", preferredStyle: UIAlertController.Style.alert)
                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
                            
                        }))
                        
                        self.present(alert, animated: true, completion: nil)
                   
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: responseBase.message)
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
         */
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
extension ViewFacesTableViewController: PopUpMenuDelegate{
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
extension ViewFacesTableViewController: MenuViewDelegate{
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
extension ViewFacesTableViewController: FaceRecognitionDetegate{
    func updateFaceImage(image: UIImage!) {
//        self.isToUpdateFaceImage = true
//        self.image_Face = image
//        self.imgView_Face.isHidden = false
//        self.imgView_Face.image = image
//        self.lbl_NoPicture.isHidden = true
//        self.btn_Submit.setTitle("Submit", for: .normal)
//        btn_Edit.isHidden = false
    }
}
extension  ViewFacesTableViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        var choosenImage = info[.editedImage] as! UIImage
        choosenImage = ResizeImage(choosenImage, targetSize: CGSize.init(width: 400, height: 400))
        
        self.chosenImage = choosenImage
        self.updateFaceImage(image: choosenImage)
        
        picker.dismiss(animated: true, completion: nil)
       
    }
    func ResizeImage(_ image: UIImage, targetSize: CGSize) -> UIImage {
        let size = image.size
        
        let widthRatio  = targetSize.width  / image.size.width
        let heightRatio = targetSize.height / image.size.height
        
        // Figure out what our orientation is, and use that to form the rectangle
        var newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio,  height: size.height * widthRatio)
        }
        
        // This is the rect that we've calculated out and this is what is actually used below
        let rect = CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height)
        
        // Actually do the resizing to the rect using the ImageContext stuff
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        image.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage!
    }
}
extension ViewFacesTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arr_FaceIds.count//arrFaceImages.count
        
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "faceCell", for: indexPath) as! FaceollectionViewCell
        cell.view_Outer.layer.cornerRadius = 15.0
        
        let data = arr_FaceIds[indexPath.item]
        let imgFace = data.face_picture ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgFace) {
           // cell.imgFace.af_setImage(withURL: url)
            cell.imgFace.af_setImage(withURL : url,
                placeholderImage:  nil,
                filter: nil,
                progress: nil,
                progressQueue:  DispatchQueue.main,
                imageTransition: .noTransition,
                runImageTransitionIfCached: false,
                                     completion: { [self]_ in
                
                if data.status == 3{
                    if cell.imgFace.image != nil{
                        let currentFilter = CIFilter(name: "CIPhotoEffectNoir")
                        currentFilter!.setValue(CIImage(image: cell.imgFace.image!), forKey: kCIInputImageKey)
                        let output = currentFilter!.outputImage
                        let cgimg = self.context.createCGImage(output!,from: output!.extent)
                        let processedImage = UIImage(cgImage: cgimg!)
                        cell.imgFace.image = processedImage
                    }
                }
            })
            
        }
        if data.status == 3{
            if cell.imgFace.image != nil{
                let currentFilter = CIFilter(name: "CIPhotoEffectNoir")
                currentFilter!.setValue(CIImage(image: cell.imgFace.image!), forKey: kCIInputImageKey)
                let output = currentFilter!.outputImage
                let cgimg = self.context.createCGImage(output!,from: output!.extent)
                let processedImage = UIImage(cgImage: cgimg!)
                cell.imgFace.image = processedImage
            }
//            let currentFilter = CIFilter(name: "CIPhotoEffectNoir")
//            currentFilter!.setValue(CIImage(image: cell.imgFace.image!), forKey: kCIInputImageKey)
//                   let output = currentFilter!.outputImage
//                   let cgimg = context.createCGImage(output!,from: output!.extent)
//                   let processedImage = UIImage(cgImage: cgimg!)
           // cell.imgFace.image = processedImage
            cell.lbl_RejectedReason.text = data.reason
            cell.lbl_FaceName.text = "Rejected"
            cell.bottomSpace.constant = 60
        }
        else{
            cell.bottomSpace.constant = 25
            cell.lbl_RejectedReason.text = ""
            let option =  self.array_SubmissionTypes.first(where:{ $0.id == data.option_id })
            if option?.option == "Others"{
                cell.lbl_FaceName.text = data.others
            }
            else{
                cell.lbl_FaceName.text = option?.option
            }
        }
        
       // cell.imgFace.image = (data["image"] as! UIImage)
        
        
       // cell.lbl_FaceName.text = data.others//data["name"] as? String
        cell.view_Outer.tag = indexPath.item
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
//        if self.isToReplace == true{
//            cell.btn_Select.isHidden = false
//            cell.btn_Select.tag = indexPath.item
//            cell.btn_Select.addTarget(self, action: #selector(self.actionSelect(_:)), for: .touchUpInside)
//            if selectedIndex == indexPath.item{
//                cell.btn_Select.isSelected = true
//            }
//            else{
//                cell.btn_Select.isSelected = false
//            }
//        }
//        else{
//            cell.btn_Select.isHidden = true
//        }
        cell.btn_Delete.tag = indexPath.item
        cell.btn_Delete.addTarget(self, action: #selector(self.actionDelete(_:)), for: .primaryActionTriggered)
        return cell
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
       
    }
    @objc @IBAction func actionDelete(_ sender: UIButton){
        let face = arr_FaceIds[sender.tag]
        face_id = face.id
        self.showDeleteAlert()
    }
    @IBAction func actionSelect(_ sender:UIButton){
        self.selectedIndex  = sender.tag
        self.collection_Faces.reloadData()
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
}
extension ViewFacesTableViewController: AlertViewDelegate{
    func onBackClicked() {
        if isToDelete == true{
            isToDelete = false
        }
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        if isToDelete == true{
            deleteFaceImage()
        }
    }
    
    
}
extension ViewFacesTableViewController: UploadOptionsViewDelegate{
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
