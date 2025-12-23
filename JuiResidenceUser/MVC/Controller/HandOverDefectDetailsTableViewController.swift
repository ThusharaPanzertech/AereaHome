//
//  HandOverDefectDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 12/05/22.
//

import UIKit
import DropDown
import SDWebImage
import Alamofire
import AlamofireImage
class HandOverDefectDetailsTableViewController: BaseTableViewController {
    var lists:[SubmittedDefectsList] = [SubmittedDefectsList]()
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var defect: DefectsListModal!
    var filePath : String!
    var isSignatureDrawn = false
    var handoverDone = false
    var array_Defects = [SubmittedDefects]()
    var array_DefectType = [DefectsType]()
    var array_DefectLocation = [DefectsLocation]()
    var signatureImageOwner: UIImage!
    var documentController:UIDocumentInteractionController!
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let logsView: DefectLogsView = DefectLogsView.getInstance
    @IBOutlet weak var btn_RefLog: UIButton!
    @IBOutlet weak var lbl_TicketNo: UILabel!
    @IBOutlet weak var lbl_Unit: UILabel!
    @IBOutlet weak var lbl_Name: UILabel!
    @IBOutlet weak var lbl_Status: UILabel!
    @IBOutlet weak var table_DefectsSubmitted: UITableView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var lbl_ApptDate: UILabel!
    @IBOutlet weak var lbl_ApptStatus: UILabel!
    @IBOutlet weak var lbl_ApptTime: UILabel!
  //  @IBOutlet weak var lbl_ApptDateTitle: UILabel!
  //  @IBOutlet weak var lbl_ApptTimeTitle: UILabel!
  //  @IBOutlet weak var lbl_RemarksTitke: UILabel!
    //@IBOutlet weak var lbl_Remarks: UILabel!
    @IBOutlet weak var lbl_Reference: UILabel!
    @IBOutlet weak var top_space: NSLayoutConstraint!
    @IBOutlet var arr_ViewsToHide: [UIView]!
    @IBOutlet weak var view_Background: UIView!
    let view_Signature: SignatureView = SignatureView.getInstance
   // @IBOutlet weak var view_AddDate: UIView!
   // @IBOutlet weak var view_AddTime: UIView!
    @IBOutlet weak var imgView_MgmtSignature:  UIImageView!
    @IBOutlet weak var imgView_OwnerSignature:  UIImageView!
    @IBOutlet weak var btn_Submit: UIButton!
    var dataSource = DataSource_HandOverDefectsSubmitted()
    var agreeStatusArray = [[String:String]]()
    var submissionArray = [SubmittedDefects]()
    @IBOutlet weak var lbl_OwnerName: UILabel!
    @IBOutlet weak var lbl_OwnerSignTime: UILabel!
   
    @IBOutlet weak var lbl_HandoverTeamName: UILabel!
    @IBOutlet weak var lbl_HandoverTeamSignTime: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        btn_RefLog.setImageColor(color: themeColor)
  //      lbl_RemarksTitke.isHidden = true
     //   lbl_Remarks.isHidden = true
  //      top_space.constant = 30
        self.agreeStatusArray.removeAll()
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        self.getDefectDetails(id: "\(defect.id)")
        
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
        lbl_Status.text =  defect.status == 0 ? "Open" : defect.status == 1  ? "Closed" : defect.status == 2 ?  "In Progress" : defect.status == 3 ? "On Schedule" : defect.status == 5  ? "Completed-Pending Resident Update"
        : defect.status == 6  ? "Completed-Final Inspection Scheduled"
        : ""
       // lbl_Reference.text = defect.ref_id == "" ? "-" : "\(defect.ref_id)"
        
        if defect.final_inspection == nil{
            lbl_ApptDate.isHidden = true
            lbl_ApptTime.isHidden = true
            lbl_ApptStatus.text = "-"
       
          
            
        }
        else{
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd"
            let date = formatter.date(from: defect.final_inspection!.appt_date)
            formatter.dateFormat = "dd/MM/yy"
            let dateStr = formatter.string(from: date ?? Date())
            
            lbl_ApptDate.text = dateStr
            lbl_ApptTime.text = defect.final_inspection!.appt_time
            lbl_ApptDate.isHidden = false
            lbl_ApptTime.isHidden = false
            
            lbl_ApptStatus.text = defect.final_inspection!.status == 0 ? "New" :
                defect.final_inspection!.status == 1  ? "Cancelled" :
                defect.final_inspection!.status == 2 ? "On Schedule" :
                defect.final_inspection!.status == 3 ?   "Done" :
            defect.final_inspection!.status == 4  ? "In Progress" : ""
            
        }
        if defect.status == 1{
            
        //    top_space.constant = 30
            if defect.final_inspection == nil{
            lbl_ApptDate.isHidden = false
            lbl_ApptTime.isHidden = false
                
                lbl_ApptDate.text = "-"
                lbl_ApptTime.text = "-"
                lbl_ApptStatus.text = "-"
                
            }
           
        }
        
      //
        
        imgView_MgmtSignature.layer.cornerRadius = 10
        imgView_MgmtSignature.layer.borderColor = UIColor(red: 240/255, green: 240/255, blue: 240/255, alpha: 0.8).cgColor
        imgView_MgmtSignature.layer.borderWidth = 1.0
        
        
        imgView_OwnerSignature.layer.cornerRadius = 10
        imgView_OwnerSignature.layer.borderColor = UIColor(red: 240/255, green: 240/255, blue: 240/255, alpha: 0.8).cgColor
        imgView_OwnerSignature.layer.borderWidth = 1.0
        lbl_Reference.text = defect.ref_id == "" ? "-" : "\(defect.ref_id)"
        if defect.ref_id == ""{
            self.btn_RefLog.isHidden = true
        }
        if array_DefectLocation.count == 0{
            self.getDefectsLocation()
            
        }
        if  array_DefectType.count == 0{
            self.getDefectsType()
        }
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
        lbl_TicketNo.text = defect.ticket
       
        
        let unit = UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
        lbl_Unit.text = unit == "" ? "" : "#\(unit)"
       
        //"\(UserInfoModalBase.currentUser!.data.user.name!) \(UserInfoModalBase.currentUser!.data.moreInfo.last_name!)"
        table_DefectsSubmitted.dataSource = dataSource
        table_DefectsSubmitted.delegate = dataSource
        dataSource.defect = self.defect
        dataSource.filePath = self.filePath
        self.dataSource.array_DefectLocation = self.array_DefectLocation
       
        for obj in defect.submissions{
            if obj.status == 2{
                submissionArray.append(obj)
            }
        }
        
        
        dataSource.array_Defects = submissionArray//defect.submissions
        self.dataSource.array_DefectType = self.array_DefectType
        for def in submissionArray{
            let defid = def.id
            let status = ["id": "\(defid)", "status": "-1", "remarks": ""]
            self.agreeStatusArray.append(status)
        }
        dataSource.parentVc = self
        table_DefectsSubmitted.reloadData()
        self.tableView.reloadData()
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
        let imgSign = self.defect.handover_team_signature
        if let url = URL(string: "\(kImageFilePath)/" + imgSign) {
            self.imgView_MgmtSignature.af_setImage(withURL: url)
              
        }
        dataSource.agreeStatusArray = self.agreeStatusArray
        let imgSign1 = self.defect.handover_owner_signature
        if imgSign1 != nil && imgSign1 != ""{
        if let url = URL(string: "\(kImageFilePath)/" + imgSign1) {
            self.handoverDone = true
            self.imgView_OwnerSignature.af_setImage(withURL: url)
            btn_Submit.isHidden = true
        }
        }
    }
    func getDefectDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_DefectDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? DefectDetailModalBase){
                    let defect = response.bookings
                    self.dataSource.lists = response.lists
                    self.lists = response.lists
                    if response.bookings != nil{
                        self.defect.pdf_link = defect!.pdf_link
                        //self.defect = response.bookings
                        let formatter = DateFormatter()
                        formatter.locale = Locale(identifier: "en_US_POSIX")
                        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
                        let timestamp = formatter.date(from: defect!.handover_owner_timestamp)
                        let timestamp_inspection = formatter.date(from: defect!.handover_team_timestamp)
                        
                        if timestamp != nil{
                            formatter.dateFormat = "dd/MM/yy"
                            let timestamp_dateStr = formatter.string(from: timestamp!)
                            self.lbl_OwnerSignTime.text = timestamp_dateStr
                            
                            
                        }
                        if timestamp_inspection != nil{
                            formatter.dateFormat = "dd/MM/yy"
                            let timestamp_dateStrInspection = formatter.string(from: timestamp_inspection!)
                            self.lbl_HandoverTeamSignTime.text = timestamp_dateStrInspection
                        }
                        self.lbl_Name.text = defect!.signature_user
                        self.lbl_OwnerName.text = defect!.handover_owner_user
                        self.lbl_HandoverTeamName.text = defect!.handover_team_user
                        
                        self.table_DefectsSubmitted.reloadData()
                        self.tableView.reloadData()
                    }
                    
                    
                }
        }
            else if error != nil{
              
            }
            else{
               
            }
        }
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
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
            //   view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.defect_bg ?? ""
        return imgdefault
    }
    //MARK: ******  BUTTON ACTIONS *********
    @IBAction func action_More(_ sender: UIButton){
        self.view.endEditing(true)
       
        var arr_Options = [String]()
        arr_Options.append("View Logs")
        
        
        let dropDown_Unit = DropDown()
        dropDown_Unit.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Unit.dataSource = arr_Options
        dropDown_Unit.show()
        dropDown_Unit.selectionAction = { [unowned self] (index: Int, item: String) in
            
            if item == "View Logs" {
                self.actionViewLog(sender)
            }
           
           
           
            
        }
    }
    @IBAction func actionViewLog(_ sender:UIButton) {
        
        
        if let url = URL(string: self.defect.pdf_link){
            let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PreviewViewController") as! PreviewViewController
            webVC.pathUrl = url
            webVC.downloadDelegate = self
            self.navigationController?.present(webVC, animated: true)
        }
       
    }
    func onDownloadButtonPressed(filename: String) {
        Task {
            let url = await downloadFileDownloadTaskAsync(urlstring: self.defect.pdf_link)
            if let url = url {
                
                DispatchQueue.main.async {
                    self.documentController = UIDocumentInteractionController(url: url)
                    self.documentController.uti = url.typeIdentifier ?? "public.data, public.content"
                    self.documentController.name = filename
                    //url.localizedName ?? url.lastPathComponent
                    self.documentController.delegate = self
                    self.documentController.presentOptionsMenu(from: self.view.frame, in: self.view, animated: true)
                    // self.documentController.presentPreview(animated: true)
                    
                    
                }
            }
        }
    }
    @IBAction func actionUpdateSignature(_ sender: UIButton){
        if handoverDone == true{
            let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
            let selectedIndex = 0
            var arr = [String]()
            if self.defect.inspection_owner_signature != ""{
                arr.append("\(self.filePath!)/" + defect.inspection_owner_signature)
            imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
            imgPreviewVC.index = selectedIndex//sender.tag
            imgPreviewVC.modalPresentationStyle = .fullScreen
            self.present(imgPreviewVC, animated: false, completion: nil)
            }
        }
        else{
        self.view_Signature.delegate = self
        let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.view_Signature.showInView(self.view, parent:self, tag: 1, name:  "\(fname) \(lname)")
        }
     
    }
    //MARK: ******  PARSING *********
    func updateOwnerSignatureImage(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        var agree_status = [[String:String]]()
        var count = 0
//        for data in self.agreeStatusArray{
//            let id = data["id"]
//            let stats = data["status"] == "0" ? "1"  : "2"
//            if stats == "1"{
//                count = count + 1
//            }
//            agree_status.append(["\(id!)":"\(stats)"])
//        }
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        params.setValue("\(self.defect.id)", forKey: "def_id")
        for data in self.agreeStatusArray{
            let id = data["id"]
            let rem = data["remarks"]
            let stats = data["status"] == "0" ? "2"  : "1"
            if data["status"] == "0"{
                count = count + 1
            }
            params.setValue("\(stats)", forKey: "agree_status[\(id!)]")
            params.setValue("\(rem ?? "")", forKey: "remarks[\(id!)]")
            //agree_status.append(["\(id!)":"\(stats)"])
        }
//        ApiService.updateDefect_HandoverSignature_With(signature: self.signatureImageOwner.jpegData(compressionQuality: 0.5)! as NSData as Data, parameters: ["user_id": "\(userId)","def_id":"\(self.defect.id)", "agree_status[]": agree_status], completion: { status, result, error in
        ApiService.updateDefect_HandoverSignature_With(signature: self.signatureImageOwner.jpegData(compressionQuality: 0.5)! as NSData as Data, parameters: params as! [String : Any], completion: { status, result, error in
       
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let responseBase = (result as? SignatureUpdateModal){
                    if responseBase.response == 1 || responseBase.message == "Success" || responseBase.response == 0{
                        let mesg = count == 0 ? "This ticket has been closed." : "This ticket has been closed. A new ticket has been created for the remaining unresolved  defects."
                        DispatchQueue.main.async {
                            self.alertView_message.delegate = self
                            self.alertView_message.showInView(self.view_Background, title: mesg, okTitle: "Home", cancelTitle: "View Defects")
                        }
                        
                        /*     let joiner = count == 0 ? "is"  : count > 1 ? "are" : "is"
                        let mesg = count == 0 ? "All defects submitted in this ticket has been cleared. Thank you!" : "There \(joiner) \(count) defect(s) to be rectified. A new ticket has been opened for the defect."
                        let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "Defects_ApptExistsTableViewController") as! Defects_ApptExistsTableViewController
                        appointmentTVC.isToShowSuccess = true
                        appointmentTVC.isFromSubmission = true
                        appointmentTVC.message = mesg
                        self.navigationController?.pushViewController(appointmentTVC, animated: true)
                     let alert = UIAlertController(title: "Signature updated successfully", message: "", preferredStyle: UIAlertController.Style.alert)
                        alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: { action in
                            self.navigationController?.popViewController(animated: true)
                        }))
                        
                        self.present(alert, animated: true, completion: nil)*/
                        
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
    }
    func getDefectsType(){
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_DefectsType(parameters: ["property":propertyId], completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? DefectsTypeModalBase){
                    self.array_DefectType = response.data
                    self.dataSource.array_DefectType = self.array_DefectType
                    self.table_DefectsSubmitted.reloadData()
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    func getDefectsLocation(){
        ActivityIndicatorView.show("Loading")
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_DefectsLocation(parameters: ["property":propertyId], completion: { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? DefectsLocationModalBase){
                    self.array_DefectLocation = response.data
                    self.dataSource.array_DefectLocation = self.array_DefectLocation
                    self.table_DefectsSubmitted.reloadData()
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
   
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        var spaceHt = 0
        if defect.inspection == nil{
            spaceHt = 0
        }
        else{
            spaceHt = defect.inspection?.status == 1 ? 35 : 0
        }
        if indexPath.row == 1{
           var ht = 0
            for (indx,obj) in submissionArray.enumerated(){
                var  height = self.heightForView(text:"\(obj.notes)", font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width: kScreenSize.width - 210)
                height = height < 20 ? 20 : height
                var logsHt = 0
                if self.lists.count > 0{
                    let def = self.lists[indx]
                     logsHt  = def.change_logs.count > 0 ? 60 : 0
                }
                logsHt = logsHt + Int(height)
                let option =  self.agreeStatusArray.first(where:{ $0["id"] == "\(obj.id)" })
                if  self.defect.handover_owner_signature == ""{
                   
                        if option != nil{
                            if option!["status"] == "-1" || option!["status"] == "1" {
                                ht = ht +  330 + logsHt
                            }
                            else{
                                ht = ht +  490 + logsHt
                            }
                        }
                        else{
                            ht = ht +  330 + logsHt
                        }
                   
                }
                else{
                    if obj.owner_status == 2  && obj.owner_final_remarks != ""{
                        ht = ht +  490 + logsHt
                    }
                    else if obj.owner_first_agree_status == 1 && obj.status == 3{
                        ht = ht +  330 + logsHt
                    }
                    else{
                        ht = ht +  330 + logsHt
                    }
                }
                
                
               
            }
          
            return   CGFloat(ht + 740 + spaceHt)
            
           // return   CGFloat(350 * self.submissionArray.count + 740 + spaceHt)
            
          
        }
        else{
            return super.tableView(tableView, heightForRowAt: indexPath)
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
    //MARK: BUTTON ACTIONS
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
    @IBAction func actionBookAppmt(_ sender: UIButton){
        self.checkAppointmentStatus(type: .jointInspection)
    }
    @IBAction func actionShowSignature(_ sender: UIButton){
        let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
        let selectedIndex = 0
        var arr = [String]()
        if self.defect.handover_team_signature != ""{
            arr.append("\(self.filePath!)/" + defect.handover_team_signature)
        imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
        imgPreviewVC.index = selectedIndex//sender.tag
        imgPreviewVC.modalPresentationStyle = .fullScreen
        self.present(imgPreviewVC, animated: false, completion: nil)
        }
    }
    @IBAction func actionSubmitSignature(_ sender: UIButton){
        if isSignatureDrawn == false  || self.signatureImageOwner == nil{
            self.displayErrorAlert(alertStr: "Owner signature is required", title: "Oops")
        }
        else{
            var flag = 0
            for data in agreeStatusArray{
                if data["status"] == "-1"{
                    flag = 1
                    break
                }
            }
            if flag == 0{
                self.updateOwnerSignatureImage()
            }
            else{
                self.displayErrorAlert(alertStr: "Please select owner's confirmation", title: "Oops")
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
       //     UserDefaults.standard.removeObject(forKey: "AccessToken")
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
        self.checkAppointmentStatus(type: .unitTakeOver)
    }
    @IBAction func actionDefectList(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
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
                        if type == .jointInspection{
                            appointmentTVC.defect_Id = self.defect.id
                        }
                        
                        self.navigationController?.pushViewController(appointmentTVC, animated: true)
                    }
                    else{
                        if type == .jointInspection{
                            let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "Defects_ApptExistsTableViewController") as! Defects_ApptExistsTableViewController
                            appointmentTVC.isToShowSuccess = false
                            appointmentTVC.isFromSubmission = false
                            appointmentTVC.appointmentData = response.data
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
class DataSource_HandOverDefectsSubmitted: NSObject, UITableViewDataSource, UITableViewDelegate , UITextViewDelegate{
    var lists:[SubmittedDefectsList] = [SubmittedDefectsList]()
    var array_DefectType = [DefectsType]()
    var array_DefectLocation = [DefectsLocation]()
    var filePath : String!
    var array_Defects =  [SubmittedDefects]()
    var parentVc: UIViewController!
    var defect: DefectsListModal!
    var agreeStatusArray = [[String:String]]()
    
    func numberOfSectionsInTableView(tableView: UITableView) -> Int {
      
    return 1;
    }

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  array_Defects.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "defectCell") as! DefectsTableViewCell
        let defects = array_Defects[indexPath.row]
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        cell.view_Outer.layer.cornerRadius = 10
        cell.lbl_Remarks.text = defects.notes
        cell.lbl_Index.text = "\(indexPath.row + 1)"
        let loc = self.array_DefectLocation.first(where:{ $0.id == defects.defect_location})
        cell.lbl_Location.text =  loc?.defect_location
       // cell.lbl_Location.text = dict_DefectLocation["\(defects.defect_location)"]?.uppercased()
        let type = self.array_DefectType.first(where:{ $0.id == defects.defect_type})
        cell.lbl_DefectType.text =  type?.defect_type
            //dict_DefectType["\(defects.defect_type)"]?.uppercased()
        
        if cell.lbl_Location.text == nil && defects.getlocation != nil{
            cell.lbl_Location.text = defects.getlocation!.defect_location
        }
        if cell.lbl_DefectType.text == nil && defects.gettype != nil{
            cell.lbl_DefectType.text = defects.gettype!.defect_type
        }
        
        cell.selectionStyle = .none
        cell.lbl_Index.layer.cornerRadius = 12.0
        cell.lbl_Index.layer.masksToBounds = true
        cell.btn_Photo.tag = indexPath.row
        if self.lists.count > 0{
            let def = self.lists[indexPath.row]
            if def.change_logs.count > 0{
                
                cell.view_Logs.isHidden = false
                cell.topspace_UserRemarks.constant = 68
                cell.btn_Logs.tag = indexPath.row
                cell.btn_Logs.addTarget(self, action: #selector(self.actionViewLogs(_:)), for: .touchUpInside)
            }
            else{
                cell.view_Logs.isHidden = true
                cell.topspace_UserRemarks.constant = 8
            }
        }
        if let url = URL(string: "\(self.filePath!)/" + defects.upload) {
           
            let transformer = SDImageResizingTransformer(size: CGSize(width: 200, height: 200), scaleMode: .fill)

            cell.img_Photo.sd_setImage(with: url, placeholderImage: UIImage(named: "loader"), context: [.imageTransformer: transformer])
                cell.btn_Photo.addTarget(self, action: #selector(self.actionShowPhoto(_:)), for: .touchUpInside)
            }
              
         else {
           
        }
        
        cell.btn_RectifiedPhoto.tag = indexPath.row
        
        if let url = URL(string: "\(self.filePath!)/" + defects.rectified_image) {
            let transformer = SDImageResizingTransformer(size: CGSize(width: 200, height: 200), scaleMode: .fill)

            cell.img_RectifiedPhoto.sd_setImage(with: url, placeholderImage: UIImage(named: "loader"), context: [.imageTransformer: transformer])
                cell.btn_RectifiedPhoto.addTarget(self, action: #selector(self.actionShowRectifiedPhoto(_:)), for: .touchUpInside)
            }
              
         else {
           
        }
        cell.view_Outer.layer.cornerRadius = 10
        cell.view_Outer.layer.borderColor = UIColor(red: 240/255, green: 240/255, blue: 240/255, alpha: 0.8).cgColor
        cell.view_Outer.layer.borderWidth = 1.0

        cell.lbl_Comments.text = defects.defect_status == 0 ? "Pending" :
        defects.defect_status == 1 ? "Fixed" :
        defects.defect_status == 2 ? defects.handover_message : ""
        
        
      
        if  self.defect.handover_owner_signature == ""{
            cell.txtRemarks.delegate = self
            cell.btn_Agree.tag = defects.id
            cell.txtRemarks.tag = defects.id
            cell.btn_Agree.addTarget(self, action: #selector(self.actionAgree(_:)), for: .touchUpInside)
            cell.btn_Disagree.tag = defects.id
            cell.btn_Disagree.addTarget(self, action: #selector(self.actionDisagree(_:)), for: .touchUpInside)
            
        let option =  self.agreeStatusArray.first(where:{ $0["id"] == "\(defects.id)" })
        if option != nil{
            cell.txtRemarks.text = option!["remarks"]
            if option!["status"] == "-1"{
                cell.btn_Agree.isSelected = false
                cell.btn_Disagree.isSelected = false
                for vw in cell.arr_remarksView{
                    vw.isHidden = true
                }
            }
            else if option!["status"] == "0"{
                cell.btn_Agree.isSelected = false
                cell.btn_Disagree.isSelected = true
                for vw in cell.arr_remarksView{
                    vw.isHidden = false
                }
            }
            else if option!["status"] == "1"{
                cell.btn_Agree.isSelected = true
                cell.btn_Disagree.isSelected = false
                for vw in cell.arr_remarksView{
                    vw.isHidden = true
                }
            }
        }
    }
        else{
            cell.txtRemarks.isUserInteractionEnabled = false
            cell.txtRemarks.text = defects.owner_final_remarks
            if defects.owner_status == 1{
                cell.btn_Agree.isSelected = true
                cell.btn_Disagree.isSelected = false
                for vw in cell.arr_remarksView{
                    vw.isHidden = true
                }
            }
            else if defects.owner_status == 2{
                cell.btn_Agree.isSelected = false
                cell.btn_Disagree.isSelected = true
                for vw in cell.arr_remarksView{
                    vw.isHidden = defects.owner_final_remarks == "" ? true : false
                }
            }
        }
        if cell.txtRemarks.text != ""{
            cell.txtRemarks.textColor = textColor
        }
        else{
            cell.txtRemarks.textColor = placeholderColor
        }
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
      let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
      toolbar.setItems([spaceButton,doneButton], animated: false)
      cell.txtRemarks.inputAccessoryView = toolbar
      cell.selectionStyle = .none
            return cell
      
    }
    @IBAction func actionViewLogs(_ sender: UIButton){
        if self.lists.count > 0{
            let def = self.lists[sender.tag]
            
            (self.parentVc as! HandOverDefectDetailsTableViewController).logsView.loadTable(array_Logs: def.change_logs, array_getlogs: def.submissions.logs)
            (self.parentVc as! HandOverDefectDetailsTableViewController).logsView.showInView( (self.parentVc as! HandOverDefectDetailsTableViewController).view_Background, title: "")
        }
    }
    @objc func done(){
        self.parentVc.view.endEditing(true)
    }
    func textViewDidChange(_ textView: UITextView) {
        var option =  self.agreeStatusArray.first(where:{ $0["id"] == "\(textView.tag)" })
        var indx = 0
        if option != nil{
            indx = agreeStatusArray.firstIndex(of:option!) ?? 0
            option!["remarks"] = textView.text!
            self.agreeStatusArray[indx] = option!
        }
        
        (self.parentVc as! HandOverDefectDetailsTableViewController).agreeStatusArray = self.agreeStatusArray
        
       
    }
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Enter remarks"
            textView.textColor = placeholderColor
        }
    }
    @IBAction func actionAgree(_ sender: UIButton){
        var option =  self.agreeStatusArray.first(where:{ $0["id"] == "\(sender.tag)" })
        var indx = 0
        if option != nil{
            indx = agreeStatusArray.firstIndex(of:option!) ?? 0
            option!["status"] = "1"
            option!["remarks"] = ""
            self.agreeStatusArray[indx] = option!
        }
        (self.parentVc as! HandOverDefectDetailsTableViewController).agreeStatusArray = self.agreeStatusArray
        
        let buttonPosition = sender.convert(CGPoint.zero, to: (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted)
        let indexPath = (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted.indexPathForRow(at: buttonPosition)
        if indexPath != nil{
           // DispatchQueue.main.async{
                (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted.reloadData()
                //reloadRows(at: [indexPath!], with: .automatic)
            (self.parentVc as! HandOverDefectDetailsTableViewController).tableView.reloadRows(at: [IndexPath(row: 1, section: 0)], with: .none)
           // }
        }
        else{
            
            
            (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted.reloadData()
            (self.parentVc as! HandOverDefectDetailsTableViewController).tableView.reloadData()
        }
    
        }
    @IBAction func actionDisagree(_ sender: UIButton){
        var option =  self.agreeStatusArray.first(where:{ $0["id"] == "\(sender.tag)" })
        var indx = 0
        if option != nil{
            indx = agreeStatusArray.firstIndex(of:option!) ?? 0
            option!["status"] = "0"
            self.agreeStatusArray[indx] = option!
        }
        (self.parentVc as! HandOverDefectDetailsTableViewController).agreeStatusArray = self.agreeStatusArray
        let buttonPosition = sender.convert(CGPoint.zero, to: (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted)
        let indexPath = (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted.indexPathForRow(at: buttonPosition)
        if indexPath != nil{
            DispatchQueue.main.async{
                (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted.reloadRows(at: [indexPath!], with: .automatic)
                (self.parentVc as! HandOverDefectDetailsTableViewController).tableView.reloadData()
            }
        }
        else{
            
            
            (self.parentVc as! HandOverDefectDetailsTableViewController).table_DefectsSubmitted.reloadData()
            (self.parentVc as! HandOverDefectDetailsTableViewController).tableView.reloadData()
        }
        

    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
   // return 345
    //    let defects = array_Defects[indexPath.row]

//        if defects.notes == ""{
//            return  350
//        }
//        else{
//            var  height = self.heightForView(text:"\(defects.notes)", font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width: kScreenSize.width - 210)
//            height = height < 20 ? 20 : height
//            return 330 + height
//        }
        let defects = array_Defects[indexPath.row]
        var  height = self.heightForView(text:"\(defects.notes)", font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width: kScreenSize.width - 210)
        height = height < 20 ? 20 : height
        var logsHt = 0
        if self.lists.count > 0{
            let def = self.lists[indexPath.row]
             logsHt  = def.change_logs.count > 0 ? 60 : 0
        }
        logsHt = logsHt + Int(height)
        let option =  self.agreeStatusArray.first(where:{ $0["id"] == "\(defects.id)" })
        if  self.defect.handover_owner_signature == ""{
                if option != nil{
                    if option!["status"] == "-1" || option!["status"] == "1" {
                        return 330 + CGFloat(logsHt)
                    }
                    else{
                        return 490 + CGFloat(logsHt)
                    }
                }
                else{
                    return 330 + CGFloat(logsHt)
                }
            
        }
        else{
            if defects.owner_status == 2 && defects.owner_final_remarks != ""{
                        return 490 + CGFloat(logsHt)
                    }
                    else if defects.owner_status == 1 && defects.status == 3{
                        return 330 + CGFloat(logsHt)
                    }
                    else{
                        return 330 + CGFloat(logsHt)
                        }
                }
            
        
        
    }
    func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.font = font
        label.text = text
        
        label.sizeToFit()
        return label.frame.height
    }
    
    
    @IBAction func actionShowRectifiedPhoto(_ sender: UIButton){
        
        let defects = array_Defects[sender.tag]
        let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
        var selectedIndex = 0
        var arr = [String]()
        for (indx,obj) in array_Defects.enumerated(){
            if obj.rectified_image != ""{
                arr.append("\(self.filePath!)/" + obj.rectified_image)
                if obj.upload == defects.upload{
                    selectedIndex = arr.firstIndex(of: "\(self.filePath!)/" + obj.rectified_image) ?? 0
                }
            }
           
        }
        if defects.upload != ""{
        imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
        imgPreviewVC.index = selectedIndex//sender.tag
        imgPreviewVC.modalPresentationStyle = .fullScreen
        self.parentVc.present(imgPreviewVC, animated: false, completion: nil)
        }
    
    }
    @IBAction func actionShowPhoto(_ sender: UIButton){
        
        let defects = array_Defects[sender.tag]
        let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
        var selectedIndex = 0
        var arr = [String]()
        for (indx,obj) in array_Defects.enumerated(){
            if obj.upload != ""{
                arr.append("\(self.filePath!)/" + obj.upload)
                if obj.upload == defects.upload{
                    selectedIndex = arr.firstIndex(of: "\(self.filePath!)/" + obj.upload) ?? 0
                }
            }
           
        }
        if defects.upload != ""{
        imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
        imgPreviewVC.index = selectedIndex//sender.tag
        imgPreviewVC.modalPresentationStyle = .fullScreen
        self.parentVc.present(imgPreviewVC, animated: false, completion: nil)
        }
    
    }
    
    
}
extension HandOverDefectDetailsTableViewController: PopUpMenuDelegate{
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
extension HandOverDefectDetailsTableViewController: MenuViewDelegate{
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
extension HandOverDefectDetailsTableViewController: SubmitSignatureDelegate{
    func updateOwnerSignature(signatureImage: UIImage) {
       
        self.imgView_OwnerSignature.image = signatureImage
        self.signatureImageOwner = signatureImage
        self.isSignatureDrawn = true
    }
}
extension HandOverDefectDetailsTableViewController:SignatureViewDelegate{
    func onDoneClicked(image: UIImage, name: String, signView: SignatureView) {
       
        self.signatureImageOwner = image
        self.imgView_OwnerSignature.image = image
        self.isSignatureDrawn = true
    }
    
    
}

extension Collection {
    func json() -> String? {
        guard let data = try? JSONSerialization.data(withJSONObject: self, options: []) else {
            return nil
        }
        return String(data: data, encoding: String.Encoding.utf8)
    }
}
extension HandOverDefectDetailsTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
    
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
        let defectListTVC = kStoryBoardMain.instantiateViewController(identifier: "DefectsSummaryTableViewController") as! DefectsSummaryTableViewController
        self.navigationController?.pushViewController(defectListTVC, animated: true)
    }
}


}
extension HandOverDefectDetailsTableViewController: PreviewNavigationDelegate{
    func downloadFile(url: URL) {
        
    }
    
    func downloadFile(urlString : String){
        self.onDownloadButtonPressed(filename: urlString)
    }
}
extension HandOverDefectDetailsTableViewController {
    
    private func downloadFileDataTask(urlstring: String) async -> URL? {
        if self.defect.pdf_link != ""{
            let url = URL(string: self.defect.pdf_link)!
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            
            let (data, response)  = try! await URLSession.shared.data(for: request)
            
            if let response = response as? HTTPURLResponse {
                if response.statusCode == 200 {
                    print("download finished")
                    let documentsUrl =  try! FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
                    let destinationUrl = documentsUrl.appendingPathComponent(url.lastPathComponent)
                    print(destinationUrl)
                    if FileManager().fileExists(atPath: destinationUrl.path) {
                        print("File already exists [\(destinationUrl.path)]")
                        //            try! FileManager().removeItem(at: destinationUrl)
                        return destinationUrl
                    }
                    try! data.write(to: destinationUrl)
                    return destinationUrl
                }
            }
            return nil
        }
        else{
            return nil
        }
    }
    
    
    
    private func downloadFileDownloadTaskCompletionHandler(urlstring: String, completion: @escaping (URL?, Error?) -> Void) {

        let url = URL(string: urlstring)!
        let documentsUrl =  try! FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
        let destinationUrl = documentsUrl.appendingPathComponent(url.lastPathComponent)
        print(destinationUrl)

        if FileManager().fileExists(atPath: destinationUrl.path) {
            print("File already exists [\(destinationUrl.path)]")
//            try! FileManager().removeItem(at: destinationUrl)
            completion(destinationUrl, nil)
            return
        }
        
        let request = URLRequest(url: url)

        let task = URLSession.shared.downloadTask(with: request) { tempFileUrl, response, error in
//            print(tempFileUrl, response, error)
            if error != nil {
                completion(nil, error)
                return
            }

            if let response = response as? HTTPURLResponse {
                if response.statusCode == 200 {
                    if let tempFileUrl = tempFileUrl {
                        print("download finished")
                        try! FileManager.default.moveItem(at: tempFileUrl, to: destinationUrl)
                        completion(destinationUrl, error)
                    } else {
                        completion(nil, error)
                    }

                }
            }

        }
        task.resume()
    }
    
    private func downloadFileDownloadTaskAsync(urlstring: String) async -> URL? {
        ActivityIndicatorView.show("Loading")
        let url = URL(string: urlstring)!

        let documentsUrl =  try! FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)

        let destinationUrl = documentsUrl.appendingPathComponent(url.lastPathComponent)
        print(destinationUrl)

        if FileManager().fileExists(atPath: destinationUrl.path) {
            ActivityIndicatorView.hiding()
            print("File already exists [\(destinationUrl.path)]")
//            try! FileManager().removeItem(at: destinationUrl)
            
            return destinationUrl
        }
        
        let request = URLRequest(url: url)
        let (tempFileUrl, response, error)  = await downloadTaskAsync(request: request)
        if error != nil {
            ActivityIndicatorView.hiding()
            return nil
        }
            
        if let response = response as? HTTPURLResponse {
            ActivityIndicatorView.hiding()
            if response.statusCode == 200 {
                if let tempFileUrl = tempFileUrl {
                    print("download finished")
                    try! FileManager.default.moveItem(at: tempFileUrl, to: destinationUrl)
                    return destinationUrl
                } else {
                    return nil
                }
            
            }
        }
        
        return nil
    }
    
    
    
    
    private func downloadTaskAsync(request: URLRequest) async  -> (URL?, URLResponse?, Error?) {
            
        return await withCheckedContinuation{ continuation in
            URLSession.shared.downloadTask(with: request) { tempFileUrl, response, error in
                continuation.resume(returning: (tempFileUrl, response, error))
            }.resume()
        }
        
    }

    
    
    
    
    
}
extension HandOverDefectDetailsTableViewController: UIDocumentInteractionControllerDelegate{
    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController {
        return self
    }
    func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
        documentController = nil
    }
}
