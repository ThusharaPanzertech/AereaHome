//
//  RenovationTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 21/01/22.
//

import UIKit
import DropDown
var form1Data = [String:Any]()
var form2Data = [String:Any]()
var form1Ht : CGFloat = 0
var form2Ht : CGFloat = 0
class RenovationTableViewController: NewBaseTableViewController {
    var eFormDetail: eFormDetailModalBase!
    var eForm : String!
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    var rowHeight = 1630
    var isFirstTime = false
     //Outlets
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
      @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_SubTitle: UILabel!
    @IBOutlet weak var btn_Next: UIButton!
    @IBOutlet weak var btn_Submit: UIButton!
    @IBOutlet var arr_Buttons: [UIButton]!
    @IBOutlet weak var btn_Prev: UIButton!
     @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
    var isToShowSucces = false
     @IBOutlet weak var imgView_Profile: UIImageView!
     var unitsData = [String: String]()
    var pageViewController: UIPageViewController!
    @IBOutlet weak var viewContainerPageView: UIView!
    var currentIndex = 0
    var form1VC : RenovationForm1TableViewController!
    var form2VC : RenovationForm2TableViewController!
    @IBOutlet weak var lbl_SuccessTitle: UILabel!
    @IBOutlet weak var lbl_SuccessSubTitle: UILabel!
     override func viewDidLoad() {
         super.viewDidLoad()
       //  getEFormDetail()
         let msg = IS_IPAD ?  "Renovation Work Application has been submitted" :  "Renovation Work\nApplication has\nbeen submitted"
         let msg1 = IS_IPAD ?  "Your form has been submitted and we will get back to you on the status of the application" :  "Your form has been submitted and we \nwill get back to you on the status of the\napplication"
        lbl_SuccessTitle.text = msg
        lbl_SuccessSubTitle.text = msg1
        for btn in arr_Buttons{
            btn.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            btn.layer.cornerRadius = 8.0
        }
        arr_Workers = [[String: String]]()
        arr_RenovationDesc = [""]
        form1Data = [kResidentName: "",
               kUnitNo: "",
               kContactNo: "",
               kEmailAddress: "",
               kCompanyName: "",
               kPersonName: "",
               kCompanyAddress: "",
               kCompanyContact: "",
               kStartDate: "",
               kEndDate: "",
               kRenovationStartDate: "",
               kRenovationEndDate: "",
               kRenovationDescription: []]
        
        form2Data = [kDateOfSign: "",
                     kOwnerName: "",
                     kNomineeName: "",
                     kOwnerSign: "",
                     kNomineeSign: "",
                     kContactDetails: "",
              ]
        btn_Next.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
        btn_Next.titleLabel?.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
        btn_Next.imageView?.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
       view_Background1.layer.cornerRadius = 25.0
       view_Background1.layer.masksToBounds = true
        let pageControl = UIPageControl.appearance()
        pageControl.pageIndicatorTintColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        pageControl.backgroundColor = UIColor.clear
        pageControl.currentPageIndicatorTintColor = themeColor//UIColor(red: 207/255, green: 72/255, blue: 132/255, alpha: 1.0)
        
        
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
    //    btn_Next.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
    //    btn_Next.layer.cornerRadius = 8.0
         view_Background.layer.cornerRadius = 25.0
         view_Background.layer.masksToBounds = true
        
        var title = ""
        var subtitle = ""
        switch eForm {
        case kMovingInOut:
            title = kMovingInOut.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident & appointed mover)"
            break
        case kRenovationWork:
            title = kRenovationWork.replacingOccurrences(of: "\n", with: "")
            subtitle = "(To be completed by resident & appointed contractor)"
            break
        default:
            break
        }
        self.lbl_Title.text = title
        self.lbl_SubTitle.text = subtitle
        self.createPageController()
     }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        // get pageControl and scroll view from view's subviews
        let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
        pageControl.backgroundColor = .clear
        pageControl.subviews.forEach {
            $0.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }
    }

     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       if indexPath.row == 1{
        if isToShowSucces == false{
            btn_Next.isHidden = currentIndex == 1
            btn_Prev.isHidden = currentIndex == 0
            
            var height: CGFloat = 0
            for (indx,data) in arr_Workers.enumerated(){
                let data = arr_Workers[indx]
                let rowHt: CGFloat =  data[kWorkerIdType] == "Work Permit" ? 420 : 320
                height = height + rowHt
            }
            
             
            
            
            
            let ht = currentIndex == 0 ? CGFloat((250 * arr_RenovationDesc.count) + 1500) : height + 1200
            
            return CGFloat(ht)
            //currentIndex == 0 ? form1Ht == 0 ? CGFloat(ht) : form1Ht :
           // form2Ht == 0 ? CGFloat(ht) : form2Ht
            //CGFloat(ht)
        }
        else{
            return 0
        }
       // return CGFloat(rowHeight)
       }
       else if indexPath.row == 2{
        let ht = currentIndex == 0 ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        return isToShowSucces ? 0 : CGFloat(ht)
       }
       else if indexPath.row == 3{
        let ht = !isToShowSucces ? 0 : super.tableView(tableView, heightForRowAt: indexPath)
        return CGFloat(ht)
       }
       return super.tableView(tableView, heightForRowAt: indexPath)
    }
     override func viewWillAppear(_ animated: Bool) {
         super.viewWillAppear(animated)
         lbl_SwitchProperty.text = kCurrentUnitName
     //   self.currentIndex = 0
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
    func reload(cellHeight : Int){
        DispatchQueue.main.async {
         
        self.tableView.reloadData()
        }
    }
    //MARK: Create Page Controller
    func createPageController(){
        self.pageViewController = kStoryBoardeForms.instantiateViewController(withIdentifier: "PageViewController") as! PageViewController
        self.pageViewController.dataSource = self
        self.pageViewController.delegate = self
        
        let startingViewController = viewControllerAtIndex(index: 0)
        let viewControllers: NSArray = [startingViewController!]
        pageViewController.setViewControllers(viewControllers as? [UIViewController], direction: .forward, animated: true, completion: nil)
        
        pageViewController.view.frame = viewContainerPageView.bounds
        addChild(pageViewController)
        viewContainerPageView.addSubview(pageViewController.view)
        pageViewController.didMove(toParent: self)
        
      
        
    }
    
   
    //MARK: ViewControllerAtIndex Method
    func viewControllerAtIndex(index: Int) -> UIViewController?{
      
        if index == 0{
            self.currentIndex = 0;
            let pageContentViewController = kStoryBoardeForms.instantiateViewController(withIdentifier: "RenovationForm1TableViewController") as! RenovationForm1TableViewController
            pageContentViewController.parentController = self
            form1VC = pageContentViewController
            return pageContentViewController
        }
        if index == 1{
             self.currentIndex = 1;
            let pageContentViewController = kStoryBoardeForms.instantiateViewController(withIdentifier: "RenovationForm2TableViewController") as! RenovationForm2TableViewController
            form2VC = pageContentViewController
                return pageContentViewController
        }
        return nil
        
    }
    //MARK: ******  PARSING *********
//    func getEFormDetail(){
//        ActivityIndicatorView.show("Loading")
//        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
//        let typeId = "41"
//        ApiService.get_eformDetail(parameters: ["property":propertyId, "id" : typeId], completion: { status, result, error in
//
//            ActivityIndicatorView.hiding()
//            if status  && result != nil{
//                if let response = (result as? eFormDetailModalBase){
//                    self.eFormDetail = response
//                    se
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
   func submitAppication(){
    
    let residentName = form1Data[kResidentName] as! String
     let unitNo = form1Data[kUnitNo] as! String
     let contactNo = form1Data[kContactNo] as! String
     let emailAddress = form1Data[kEmailAddress] as! String
     let companyName = form1Data[kCompanyName] as! String
     let personName = form1Data[kPersonName] as! String
     let companyAddress = form1Data[kCompanyAddress] as! String
     let companyContact = form1Data[kCompanyContact] as! String
     let startDate = form1Data[kStartDate] as! String
     let endDate = form1Data[kEndDate] as! String
     let renovationStartDate = form1Data[kRenovationStartDate] as! String
     let renovationEndDate = form1Data[kRenovationEndDate] as! String
    
    
       let formatter = DateFormatter()
       formatter.locale = Locale(identifier: "en_US_POSIX")
       formatter.dateFormat = "dd/MM/yy"
       let date_start = formatter.date(from: startDate)
       let date_end = formatter.date(from: endDate)
    let date_start1 = formatter.date(from: renovationStartDate)
    let date_end1 = formatter.date(from: renovationEndDate)
       formatter.dateFormat = "yyyy-MM-dd"
       let dateStr_start = formatter.string(from: date_start ?? Date())
       let dateStr_end = formatter.string(from: date_end ?? Date())
    let dateStr_start1 = formatter.string(from: date_start1 ?? Date())
    let dateStr_end1 = formatter.string(from: date_end1 ?? Date())
  //  let date_sign = formatter.date(from: form2VC.txt_Date.text!)
    //let dateStr_sign = formatter.string(from: date_sign ?? Date())
    let dateStr_today = formatter.string(from:  Date())
       
               ActivityIndicatorView.show("Loading")
       let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
       let params = NSMutableDictionary()
       params.setValue("\(userId)", forKey: "user_id")
    params.setValue(dateStr_today, forKey: "reno_date")
       params.setValue(residentName, forKey: "resident_name")
       params.setValue(unitNo, forKey: "unit_no")
       params.setValue(contactNo, forKey: "contact_no")
       params.setValue(emailAddress, forKey: "email")
       params.setValue(companyName, forKey: "reno_comp")
       params.setValue(personName, forKey: "in_charge_name")
       params.setValue(companyAddress, forKey: "comp_address")
       params.setValue(companyContact, forKey: "comp_contact_no")
       params.setValue("\(dateStr_start)", forKey: "reno_start")
       params.setValue("\(dateStr_end)", forKey: "reno_end")
    params.setValue("\(dateStr_start1)", forKey: "hacking_work_start")
    params.setValue("\(dateStr_end1)", forKey: "hacking_work_end")
     
    params.setValue("\(form2VC.owner)", forKey: "owner_name")
    params.setValue("\(form2VC.nominee)", forKey: "nominee_name")
    params.setValue(dateStr_today, forKey: "date_of_sign")
    params.setValue("\(form2VC.txtView_Details.text ?? "")", forKey: "nominee_contact_no")
    
    for (indx, obj) in arr_Workers.enumerated(){
        formatter.dateFormat = "dd/MM/yy"
        let date = formatter.date(from: obj[kWorkerExpDate]!)
        var  dateStr = ""
        if date != nil{
            formatter.dateFormat = "yyyy-MM-dd"
         dateStr = formatter.string(from: date!)
        }
        let id = obj[kWorkerIdType] == "Passport" ? 1 :
            obj[kWorkerIdType] == "NRIC" ? 2 :
            3
        params.setValue("\(id)", forKey: "id_type_\(indx+1)")
        params.setValue(obj[kWorkerName], forKey: "workman_\(indx+1)")
        params.setValue(obj[kWorkerId], forKey: "id_number_\(indx+1)")
        params.setValue(dateStr, forKey: "permit_expiry_\(indx+1)")
    
    }
       
    for (indx, obj) in arr_RenovationDesc.enumerated(){
        
         params.setValue(obj, forKey: "detail_\(indx+1)")
    
    }
       var arrData = [Data]()
    if form2VC.signature1 != nil{
        arrData.append(form2VC.signature1.jpegData(compressionQuality: 0.5)! as NSData as Data)
    }
    if form2VC.signature2 != nil{
        arrData.append(form2VC.signature2.jpegData(compressionQuality: 0.5)! as NSData as Data)
    }
       var docFiles = [[String:Any]]()
       if form2VC.docDetails != nil{
          
          
              
              
               if form2VC.docDetails [kFileData] as? Data != nil{
                   var file_extension = "application/pdf"
                   let path = (form2VC.docDetails [kFilePath] as! URL).absoluteString
                   let arr = path.components(separatedBy: ".")
                   if arr.count > 0{
                        file_extension = arr.last == "doc" || arr.last == "docx" ? "application/msword" : "application/pdf"
                       
                   }
                   docFiles.append(["name":"letter_of_authorization","image":form2VC.docDetails [kFileData] as! Data, "extension": file_extension])
             
               }
           
           
          
       }
       
       ApiService.submit_Renovation(parameters: params as! [String : Any], datas: arrData, fileData: docFiles) { status, result, error in
      
      
                   ActivityIndicatorView.hiding()
                   if status  && result != nil{
                       if let response = (result as? RenovationBase){
                           if response.response == 1{
                               self.isToShowSucces =  true
                               DispatchQueue.main.async {
                               self.tableView.reloadData()
                                   let indexPath = NSIndexPath(row: 0, section: 0)
                                   self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                               }
                           }
                           else{
                               self.displayErrorAlert(alertStr: response.message, title: "Oops")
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
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionSubmittedForms(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        infoVC.formName = kRenovationWork
       // infoVC.unitsData = /[Str]/self.unitsData
       // infoVC.eForm = self.eForm
        infoVC.eFormDetail = self.eFormDetail
        
         //   infoVC.formType = .renovation
            
       
      
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionSubmit(_sender: UIButton){
       
       let residentName = form1Data[kResidentName] as! String
        let unitNo = form1Data[kUnitNo] as! String
        let contactNo = form1Data[kContactNo] as! String
        let emailAddress = form1Data[kEmailAddress] as! String
        let companyName = form1Data[kCompanyName] as! String
        let personName = form1Data[kPersonName] as! String
        let companyAddress = form1Data[kCompanyAddress] as! String
        let companyContact = form1Data[kCompanyContact] as! String
        let startDate = form1Data[kStartDate] as! String
        let endDate = form1Data[kEndDate] as! String
        let renovationStartDate = form1Data[kRenovationStartDate] as! String
        let renovationEndDate = form1Data[kRenovationEndDate] as! String
            guard residentName.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide the name of resident", title: "")
                return
            }
            guard unitNo.count  > 0 else {
                displayErrorAlert(alertStr: "Please provide unit", title: "")
                return
            }
        guard contactNo.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide contact number", title: "")
            return
        }
        guard emailAddress.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide email", title: "")
            return
        }
        
            guard emailAddress.isValidEmail() == true else {
                displayErrorAlert(alertStr: "Please provide a valid email address", title: "")
                return
            }
        guard companyName.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the name of contractor company", title: "")
            return
        }
        guard companyContact.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide contractor company's  contact no.", title: "")
            return
        }
        
        guard personName.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the name of person in charge", title: "")
            return
        }
        guard companyAddress.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide the address of contractor company", title: "")
            return
        }
    guard startDate.count  > 0 else {
        displayErrorAlert(alertStr: "Please select work \"start date\"", title: "")
        return
    }
    guard endDate.count  > 0 else {
        displayErrorAlert(alertStr: "Please select work \"end date\"", title: "")
        return
    }
        guard renovationStartDate.count  > 0 else {
            displayErrorAlert(alertStr: "Please select hacking \"start date\"", title: "")
            return
        }
        guard renovationEndDate.count  > 0 else {
            displayErrorAlert(alertStr: "Please select hacking \"end date\"", title: "")
            return
        }
        guard arr_Workers.count  > 0 else {
            displayErrorAlert(alertStr: "Please enter atleast one worker info", title: "")
            return
        }
        guard arr_RenovationDesc.count  > 0 else {
            displayErrorAlert(alertStr: "Please provide atleast one description for renovation", title: "")
            return
        }
//        guard form2VC.txt_Date.text!.count  > 0 else {
//            displayErrorAlert(alertStr: "Please enter the date of sign", title: "")
//            return
//        }
        if form2VC.signature1 == nil{
            displayErrorAlert(alertStr: "Owner's signature is required", title: "")
            return
        }
        if form2VC.signature2 != nil{
            if form2VC.txtView_Details.textColor == placeholderColor{
                displayErrorAlert(alertStr: "Please provide the contact number of nominee", title: "")
                return
            }
            if form2VC.docDetails[kFilePath] as? URL == nil{
                displayErrorAlert(alertStr: "Please provide the authorization letter of nominee", title: "")
                return
            }
        }
        
        var flag = false
        for obj in arr_RenovationDesc{
            if obj  == "" {
                flag = true
                break
            }
        }
        if flag == true{
            self.displayErrorAlert(alertStr: "Please provide the description of work", title: "")
        }
        else{
            
            var flag = false
            var errType = ""
            for obj in arr_Workers{
                if obj[kWorkerIdType] != "Work Permit"{
                    if obj[kWorkerId]  == "" || obj[kWorkerIdType]  == "" || obj[kWorkerName]  == "" {
                        flag = true
                        errType = obj[kWorkerId]  == "" ? "id" :
                        obj[kWorkerIdType]  == "" ? "idtype" :
                        obj[kWorkerName]  == "" ? "name" :
                         ""
                        break
                    }
                }
                else if obj[kWorkerIdType] == "Work Permit"{
                    if obj[kWorkerId]  == "" || obj[kWorkerIdType]  == "" || obj[kWorkerName]  == "" || obj[kWorkerExpDate]  == "" {
                        flag = true
                        errType = obj[kWorkerId]  == "" ? "id" :
                        obj[kWorkerIdType]  == "" ? "idtype" :
                        obj[kWorkerName]  == "" ? "name" :
                        obj[kWorkerExpDate]  == "" ? "expiry" : ""
                        break
                    }
                }
            }
            if flag == true{
                let msg = errType == "name" ? "Please provide the name of Workman/Sub-Contractors" :
                errType == "idtype" ? "Please select Id Type" :
                errType == "id" ? "Please provide NRIC/Passport no./Work permit no." :
                errType == "expiry" ? "Please select the  expiry date of Work permit" :
                "Please fill all the fields of workmen/sub contractor details"
                self.displayErrorAlert(alertStr: msg, title: "")
            }
            else{
                submitAppication()
            }
        }
 
    }
    @IBAction func actionNext(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "MoveInOutTableViewController") as! MoveInOutTableViewController
        infoVC.eForm = self.eForm
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionNextPage(_ sender: UIButton){
        let nextViewController = viewControllerAtIndex(index: 1)
        self.pageViewController.setViewControllers([nextViewController!], direction: .forward, animated: true, completion: nil)
        let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
        pageControl.currentPage = 1
        DispatchQueue.main.async {
                self.tableView.reloadData()
                let indexPath = NSIndexPath(row: 0, section: 0)
            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false) }
}

@IBAction func actionPrevPage(_ sender: UIButton){
    let prevViewController = viewControllerAtIndex(index: 0)
    self.pageViewController.setViewControllers([prevViewController!], direction: .forward, animated: true, completion: nil)
    let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
    pageControl.currentPage = 0
    DispatchQueue.main.async {
            self.tableView.reloadData()
            let indexPath = NSIndexPath(row: 0, section: 0)
        self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false) }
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
extension RenovationTableViewController: PopUpMenuDelegate{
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
extension RenovationTableViewController: MenuViewDelegate{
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
extension RenovationTableViewController: UIPageViewControllerDataSource,UIPageViewControllerDelegate{
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
      
            if viewController.isKind(of: RenovationForm1TableViewController.self){
            if isFirstTime == false{
                let nextViewController = viewControllerAtIndex(index: 1)
                self.pageViewController.setViewControllers([nextViewController!], direction: .forward, animated: true, completion: nil)
                let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
                pageControl.currentPage = 1
                isFirstTime = true
                DispatchQueue.main.async {
                            self.tableView.reloadData()
                            let indexPath = NSIndexPath(row: 0, section: 0)
                    self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false) }
            }
            return viewControllerAtIndex(index: 1)
        }
        else if viewController.isKind(of: RenovationForm2TableViewController.self){
            return nil
        }
        return nil
    }
   func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
       
  
    if viewController.isKind(of: RenovationForm1TableViewController.self){
        return nil
    }
    else if viewController.isKind(of: RenovationForm2TableViewController.self){
        currentIndex = 0
        return viewControllerAtIndex(index: 0)
    }
    return nil
   
    }
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool){
        let currentViewController = previousViewControllers[0]
        let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
        if currentViewController.isKind(of: RenovationForm1TableViewController.self){
            currentIndex = 1
    }
    else if currentViewController.isKind(of: RenovationForm2TableViewController.self){
        currentIndex = 0
    }
        
       print("CURRENT INDEX  --- \(currentIndex)")
        pageControl.currentPage = currentIndex
        DispatchQueue.main.async {
                    self.tableView.reloadData()
                    let indexPath = NSIndexPath(row: 0, section: 0)
            self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false) }
    }
    func presentationCount(for pageViewController: UIPageViewController) -> Int{
        return 2
    }
    func presentationIndex(for pageViewController: UIPageViewController) -> Int{
        return 0
    }
  }
