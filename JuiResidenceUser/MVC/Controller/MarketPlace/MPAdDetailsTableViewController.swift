//
//  MPAdDetailsTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 12/12/23.
//

import UIKit
import DropDown

class MPAdDetailsTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let reportview: ReportView = ReportView.getInstance
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!

    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
   
    @IBOutlet weak var imgView_AdUser: UIImageView!
    @IBOutlet weak var lbl_AdUserName: UILabel!
    @IBOutlet weak var lbl_ItemConditon: UILabel!
    @IBOutlet weak var lbl_ItemName: UILabel!
    @IBOutlet weak var lbl_ItemPrice: UILabel!
    @IBOutlet weak var lbl_likeCount: UILabel!
    @IBOutlet weak var lbl_Sold: UILabel!
    @IBOutlet weak var lbl_AdDate: UILabel!
    @IBOutlet weak var lbl_ItemDescription: UILabel!
    @IBOutlet weak var viewContainerPageView: UIView!
    var pageViewController: UIPageViewController!
    @IBOutlet weak var btn_Favorite: UIButton!
    @IBOutlet weak var btn_Chat: UIButton!
    @IBOutlet weak var btn_ToggleInterest: UIButton!
    @IBOutlet weak var btn_EditListing: UIButton!
    
    var adType    : MarketPlaceViewType!
    var ad: AdDetail!
    var isToShowSuccess = false
    var isToDeleteAd = false
    var isToBlockUser = false
    var isToMarkasSold = false
    var isToMarkasUnold = false
    var isToReportAd = false
    var arrayImages = [String]()
    var currentIndex = 0
    var isSliderCreated = false
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_AdDate.text = ""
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
        
        setData()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getAdDetail()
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

        view_Background1.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
       }
        
    func setData(){
        if ad.userdata != nil{
            if let url = URL(string: "\(kImageFilePath)/" + ad.userdata.profile_picture) {
                imgView_AdUser.af_setImage(withURL: url)
                
            }
            var prop = ""
            if ad.propetyinfo != nil{
                prop = ad.propetyinfo.property
            }
            lbl_AdUserName.text = "\(ad.userdata.first_name) \(ad.userdata.last_name) (\(prop))"
        }
        self.lbl_Sold.isHidden = ad.status == 2 ? false : true
        
        lbl_likeCount.text = "\(ad.likes_count)"
        
        if ad.like_status == 0{
            btn_Favorite.isSelected = false
        }
        else{
            btn_Favorite.isSelected = true
        }
        lbl_ItemName.text = ad.title
        lbl_ItemPrice.text = "$" + ad.price
        if ad.condition_info != nil{
            lbl_ItemConditon.text = ad.condition_info.type
        }
        if ad.condition_info == nil{
            lbl_ItemConditon.text = "\(ad.registered_count) out of \(ad.members_count!) confirmed"
            if ad.registered_status == 0{
                self.btn_ToggleInterest.setTitle("Register your interest", for: .normal)
            }
            else{
                self.btn_ToggleInterest.setTitle("Unregister your interest", for: .normal)
            }
        }
        if ad.images.count > 0{

            self.arrayImages.removeAll()
            for obj in ad.images{
                
                self.arrayImages.append(obj.upload)
            }
            if self.isSliderCreated == false{
                createPageController()
            }
        }
        lbl_ItemDescription.text = ad.notes
        
        
    }
    //MARK: Create Page Controller
    func createPageController(){
        isSliderCreated = true
        self.pageViewController = kStoryBoardeForms.instantiateViewController(withIdentifier: "PageViewController") as! PageViewController
        self.pageViewController.dataSource = self
        self.pageViewController.delegate = self
        
        let startingViewController = viewControllerAtIndex(index: 0)
        if startingViewController != nil{
            let viewControllers: NSArray = [startingViewController!]
            pageViewController.setViewControllers(viewControllers as? [UIViewController], direction: .forward, animated: true, completion: nil)
            
            pageViewController.view.frame = viewContainerPageView.bounds
            addChild(pageViewController)
            viewContainerPageView.addSubview(pageViewController.view)
            pageViewController.didMove(toParent: self)
            
        }
      
        
        
       
        
        
    }
    func loadNextController(){
        self.currentIndex += 1
        var nextViewController = viewControllerAtIndex(index: currentIndex)
        
        if (nextViewController == nil) {
            self.currentIndex = 0;
            nextViewController = viewControllerAtIndex(index: self.currentIndex)
        }
        
        self.pageViewController.setViewControllers([nextViewController!], direction: .forward, animated: true, completion: nil)
        let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
        pageControl.currentPage = currentIndex
    }
    //MARK: ViewControllerAtIndex Method
    func viewControllerAtIndex(index: Int) -> PageContentViewController?{
        if arrayImages.count == 0 || index >= arrayImages.count{
            return nil
        }
        var arr = [String]()
        for img in self.arrayImages{
            let path = "\(kImageFilePath)/" + img
            arr.append(path)
        }
        let pageContentViewController = kStoryBoardMain.instantiateViewController(withIdentifier: "PageContentViewController") as! PageContentViewController
        pageContentViewController.imageFile = arrayImages[index]
        pageContentViewController.pageIndex = index
        pageContentViewController.showDetail = true
        pageContentViewController.arrImages = arr
        pageContentViewController.isToBlurBackground = true
        return pageContentViewController
    }
    //MARK: ******  PARSING *********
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
                                 
                         self.setData()
                         let adDateStr = self.ad.created_at
                         
                         let formatter = DateFormatter()
                         formatter.locale = Locale(identifier: "en_US_POSIX")
                         formatter.dateFormat = "dd/MM/yyyy HH:mm"
                        
                         let adDate = adDateStr.toDate()
                       
                         let dateNow = Date().toCurrentTimezone()
                       
                         let timeOffset = dateNow.offset(from: adDate!)
                        print(timeOffset)
                         self.lbl_AdDate.text = "\(timeOffset) ago"
                         
                         
//                         let formatter1 = DateFormatter()
//                         formatter1.locale = Locale(identifier: "en_US_POSIX")
//                         formatter1.dateFormat = "dd/MM/yy hh:mm a"
//                         let dateStr_today = formatter1.string(from:  Date())
//                         let date2 = formatter1.date(from: dateStr_today)
//                         let str1 =  formatter.string(from: date1 ?? Date())
//                         let str2 =  formatter1.string(from: date2 ?? Date())
//
//                         print("today \(str1)")
//                         print("Ad date \(str2)" )
//
//                         let timeOffset = date2!.offset(from: date1!)
//                         print(timeOffset)
//                     //   let d = formatter.calendar.
//                         let timestamp = NSDate().timeIntervalSince1970
//                         let myTimeInterval = TimeInterval(timestamp)
//                         let time = NSDate(timeIntervalSince1970: TimeInterval(myTimeInterval))
//                         print(time)
//                         if date1 != nil{
//                             let timeOffset = Date().offset(from: date1!) // "9M"
//                             self.lbl_AdDate.text = "\(timeOffset) ago"
//                         }
//
                         
//                         if self.ad.created_at != ""{
//                             let arr = self.ad.created_at.components(separatedBy: " ")
//                             if arr.count > 0{
//                                 let date = arr[0]
//                                 let offset = Date().offset(from: da)
//                                 self.lbl_AdDate.text = "\(offser)"
//                             }
//                         }
                        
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
    func utcToLocal(dateStr: String) -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy HH:mm"
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        
        if let date = dateFormatter.date(from: dateStr) {
            dateFormatter.timeZone = TimeZone.current
          //  dateFormatter.dateFormat = "h:mm a"
        
            return dateFormatter.string(from: date)
        }
        return nil
    }
    //MARK: DELETE MY AD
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
    
    //MARK: REPORT AD
    func reportAd(remark: String){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.report_Ad(parameters: ["user_id": userId, "ref_id": "\( self.ad.id)","remark": remark], completion: { status, result, error in
         
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1 {
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Listing has been reported", okTitle: "Home", cancelTitle: "View Listings")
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
    
    
    //MARK: BLOCK AD USER
    func blockAdUser(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.block_AdUser(parameters: ["user_id": userId, "block_user_id": "\( self.ad.id)", "remark": "spam"], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1 {
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "User has been blocked", okTitle: "Home", cancelTitle: "View Listings")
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
    //MARK: Mark item as Sold/Unsold
    func toggleAdSoldStatus(isSold: Bool){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        let msg = isSold ? "sold" : "unsold"
        ApiService.toggle_AdSoldStatus(isSold: isSold, parameters: ["user_id": userId, "id": "\( self.ad.id)", ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1 {
                         DispatchQueue.main.async {
                             self.getAdDetail()
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Item has been marked as \(msg)", okTitle: "Home", cancelTitle: "View Listings")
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
    //MARK: TOGGLE LIKE STATUS
    func toggleAdLikeStatus(isToLike: Bool){
      //  ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.toggle_AdLikeStatus(isToLike: isToLike, parameters: ["user_id": userId, "ref_id": "\( self.ad.id)"], completion: { status, result, error in
           
        //    ActivityIndicatorView.hiding()
            if status  && result != nil{
                DispatchQueue.main.async {
                    self.getAdDetail()
                }
        }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
            //    self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    //MARK: TOGGLE REGISTER STATUS
    func toggleAdRegisterInterestStatus(isToRegister: Bool){
      //  ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.toggle_AdRegistereStatus(isToRegister: isToRegister, parameters: ["user_id": userId, "ref_id": "\( self.ad.id)"], completion: { status, result, error in
           
        //    ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FaceUpdateModal){
                    if response.response == 1 {
                        self.isToShowSuccess = true
                        DispatchQueue.main.async {
                            self.tableView.reloadData()
                        }
                    }
                    else{
                        self.displayErrorAlert(alertStr: response.message, title: "")
                    }
                    
                }
            }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
            //    self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let rowHt = super.tableView(tableView, heightForRowAt: indexPath)
        if indexPath.row == 1{
            return isToShowSuccess ? 0 : rowHt
        }
        else if indexPath.row == 2{
            return isToShowSuccess ? 0 : rowHt
        }
        else if indexPath.row == 3{
            let ht = self.adType == .Favourites || self.adType == .Buy ? rowHt : 0
            return  isToShowSuccess ? 0 : ht
        }
        else if indexPath.row == 4{
            let ht = self.adType == .InterestGroup ? rowHt : 0
            return  isToShowSuccess ? 0 : ht
        }
        else if indexPath.row == 5{
            let ht = self.adType == .Profile ? rowHt : 0
            return  isToShowSuccess ? 0 : ht
        }
        else if indexPath.row == 6{
            return isToShowSuccess ? rowHt : 0
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    //MARK: BUTTON ACTIONS
    @IBAction func actionMore_Ad(_ sender: UIButton){
        var arr_Options = [String]()
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let item = self.ad!
        let title = self.ad.status == 2 ? "Mark item as Unsold" : "Mark item as Sold"
        if item.userdata.id == userId{
             arr_Options = [title,"Delete"]
        }
        else{
            arr_Options = ["Report", "Block this user"]
        }
        
        let dropDown = DropDown()
        dropDown.anchorView = sender // UIView or UIBarButtonItem
        dropDown.dataSource = arr_Options
        
        dropDown.cellNib = UINib(nibName: "MyCell", bundle: nil)

        dropDown.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
           guard let cell = cell as? MyCell else { return }

            var img = ""
            if item == "Delete"{
                img = "delete_post"
            }
            else if item == "Mark item as Unsold"{
                img = "unsold"
            }
            else if item == "Mark item as Sold"{
                img = "sold"
            }
            else if item == "Report"{
                img = "report_post"
            }
            else if item == "Block this user"{
                img = "block_user"
            }
           // Setup your custom UI components
           cell.logoImageView.image = UIImage(named: img)
        }
        
        
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            
            if item == "Report"{
                self.showReportAdAlert()
            }
            else if item == "Delete"{
                self.showDeleteAdAlert()
                //   self.actionAssignDevices(sender)
            }
            else if item == "Block this user"{
                self.showBlockAdUserAlert()
            }
            else if item == "Block this user"{
                self.showBlockAdUserAlert()
            }
            else if item == "Mark item as Unsold"{
                self.showMarkAlert(isSold: false)
            }
            else if item == "Mark item as Sold"{
                self.showMarkAlert(isSold: true)
            }
            
        }
        }
    
    @IBAction func actionChatNow(_ sender: UIButton){
        
        let chatTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPChatViewController") as! MPChatViewController
        chatTVC.isFromChatNow = true
        chatTVC.ad = self.ad
        self.navigationController?.pushViewController(chatTVC, animated: true)
    }
    @IBAction func actionToggleRegister(_ sender: UIButton){
        let istolike = ad.registered_status == 0 ? true : false
        self.toggleAdRegisterInterestStatus(isToRegister: istolike)
    }
    @IBAction func actionEditListing(_ sender: UIButton){
        let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPEditAdTableViewController") as! MPEditAdTableViewController
        infoVC.ad = ad
    infoVC.adType = self.adType
       self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    @IBAction func actionToggleLikeStatus(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
       
       
        
        let istolike = ad.like_status == 0 ? true : false
        self.toggleAdLikeStatus(isToLike: istolike)
        
    }
    @IBAction func actionHome(_ sender: UIButton){
        self.navigationController?.popToRootViewController(animated: true)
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
            let marketPlaceTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MarketPlaceTableViewController") as! MarketPlaceTableViewController
            self.navigationController?.pushViewController(marketPlaceTVC, animated: true)
        }
    }
    @IBAction func actionMagazine(_ sender: UIButton){
        let magazineTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MagazineSummaryTableViewController") as! MagazineSummaryTableViewController
        self.navigationController?.pushViewController(magazineTVC, animated: true)
    }
    @IBAction func actionUserGuide(_ sender: UIButton){
       getUserGuideList()
    }
    //MARK: REPORT AD ALERT
    func showReportAdAlert(){
        let item = self.ad!
        
        self.reportview.delegate = self
       self.reportview.showInView( self.view_Background, title: "Are you sure you want to report this listing?", remtitle: "Remarks")
    }
    //MARK: DELETE AD ALERT
    func showDeleteAdAlert(){
        
        let item = self.ad!
        let msg = IS_IPAD ? "Are you sure you want to delete this listing?" : "Are you sure you want to\n delete this listing?"
       
        
        self.isToDeleteAd = true
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
        
    }
    //MARK: BLOCK AD USER ALERT
    func showBlockAdUserAlert(){
        self.isToBlockUser = true
       
        let msg = IS_IPAD ? "Are you sure you want to block the user who posted this listing?" : "Are you sure you want to\n block the user who posted this listing?"
        
       

        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    func showMarkAlert(isSold: Bool){
        self.isToMarkasSold = isSold
        self.isToMarkasUnold = !isSold
        let title = isSold ? "sold" : "unsold"
        let msg = IS_IPAD ? "Are you sure you want to mark the item as \(title)?" : "Are you sure you want to\n mark the item as \(title)?"
       
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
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
   
    @IBAction func actionLogout(_ sender: UIButton){
        let alert = UIAlertController(title: "Are you sure you want to logout?", message: "", preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "Logout", style: .default, handler: { action in
 UserDefaults.standard.removeObject(forKey: "UserId")
       //     UserDefaults.standard.removeObject(forKey: "AccessToken")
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

extension MPAdDetailsTableViewController: PopUpMenuDelegate{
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
extension MPAdDetailsTableViewController: MenuViewDelegate{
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

extension MPAdDetailsTableViewController: AlertViewDelegate{
    func onBackClicked() {
        if self.isToDeleteAd == true{
            self.isToDeleteAd = false
        }
        else if self.isToBlockUser == true{
            self.isToBlockUser = false
        }
        else if self.isToReportAd == true{
            self.isToReportAd = false
        }
        else if self.isToMarkasSold == true{
            self.isToMarkasSold = false
        }
        else if self.isToMarkasUnold == true{
            self.isToMarkasUnold = false
        }
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        if self.isToDeleteAd == true{
            self.deleteAd()
        }
        else if self.isToBlockUser == true{
            self.blockAdUser()
        }
        else if self.isToReportAd == true{
            
        }
        else if self.isToMarkasSold == true{
            self.toggleAdSoldStatus(isSold: true)
        }
        else if self.isToMarkasUnold == true{
            self.toggleAdSoldStatus(isSold: false)
        }
    }
    
    
}
extension MPAdDetailsTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
    
    self.navigationController?.popViewController(animated: true)
}


}
extension MPAdDetailsTableViewController: ReportViewDelegate{
    func onYesClicked(remark: String) {
        self.reportview.removeFromSuperview()
        self.reportAd(remark: remark)
    }
    func onReportBackClicked(){

    }
    
}
extension MPAdDetailsTableViewController: UIPageViewControllerDataSource,UIPageViewControllerDelegate{
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
       
        
        
        
        var index: Int = (viewController as! PageContentViewController).pageIndex
        if index == NSNotFound{
            return nil
        }
        index += 1
        if index == arrayImages.count {
            return nil
        }
        return viewControllerAtIndex(index: index)
    }
   func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        var index: Int = (viewController as! PageContentViewController).pageIndex
        if index == 0 || index == NSNotFound{
            return nil
        }
       index -= 1
        return viewControllerAtIndex(index: index)
    }
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool){
        let currentViewController = pageViewController.viewControllers?[0] as! PageContentViewController
        self.currentIndex = Int(currentViewController.pageIndex)
        let pageControl = pageViewController.view.subviews.filter{ $0 is UIPageControl }.first! as! UIPageControl
        pageControl.currentPage = currentIndex
    }
    func presentationCount(for pageViewController: UIPageViewController) -> Int{
        return arrayImages.count
    }
    func presentationIndex(for pageViewController: UIPageViewController) -> Int{
        return 0
    }
  }
extension String {

    func toDate(withFormat format: String = "dd/MM/yyyy HH:mm")-> Date?{

        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)//TimeZone(identifier: "Asia/Singapore")
        dateFormatter.locale = .current
        dateFormatter.dateFormat = format
        let date = dateFormatter.date(from: self)

        return date

    }
}
extension Date {
    func toCurrentTimezone() -> Date {
        let timeZoneDifference =
        TimeInterval(TimeZone(identifier: "Asia/Singapore")!.secondsFromGMT())
        return self.addingTimeInterval(timeZoneDifference)
   }
}
