
//              ********************************
import UIKit
import DropDown
import SDWebImage
import WidgetKit
var global_array_Modules = [ModulesModal]()
var global_array_Permissions = [PermissionModal]()
var array_allowedModules = ["1","2","3","5","6","32"]// ["1","2","3","5","6","4"]
var array_allowedModulesBottomMenu = ["1","2","3","5","6","32","33","34","47","50","56", "61","76","77","80","81"]
var isEformEnabled = false

//"76","77"]
//tt 77- market place, 76- chatterbox commented from array_allowedModulesBottomMenu
class HomeTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let popUpMenu_Dashboard: DashboardPopUpView = DashboardPopUpView.getInstance
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    var isThinmoCalled = false
    var timerInterval = 0.0
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var collection_MarketPlace: UICollectionView!
    @IBOutlet weak var collection_HomeIcon: UICollectionView!
    @IBOutlet weak var collection_EConceirge: UICollectionView!
    @IBOutlet weak var collection_Help: UICollectionView!
    @IBOutlet weak var viewContainerPageView: UIView!
    @IBOutlet weak var viewShortcutInfo: UIView!
    
    
    @IBOutlet weak var lbl_Marketplace: UILabel!
    @IBOutlet weak var lbl_Announcememt: UILabel!
    @IBOutlet weak var viewAnnouncememt: UIView!
    
    @IBOutlet weak var lbl_AnnouncementCount: UILabel!
    @IBOutlet weak var lbl_dash: UILabel!
    @IBOutlet weak var lbl_AnnouncementInfo: UILabel!
    @IBOutlet weak var img_Announcement: UIImageView!
    @IBOutlet weak var ht_CollectionHome: NSLayoutConstraint!
   
    let alertView: AlertView = AlertView.getInstance
    var array_HelpInfo = [HelpInfo]()
    var array_MarketPlace = [AdDetail]()
    var array_EconceirgeInfo = [EConceirgeInfo]()
    
    var array_DashboardMenu = [DashboardInfo]()
    var array_Modules = [ModulesModal]()
    var array_Permissions = [PermissionModal]()
   
    var array_PermissionsAllowed = [PermissionModal]()
    var dictImages = [String:String]()
    var timer = Timer()
    var timer_autoscroll = Timer()
   var isToEdit = false
    var tempDevDict: NSMutableDictionary!
    var deviceData: DeviceListModalBase!
    var isProximityEnabled = false
    var pageViewController: UIPageViewController!
    var arrayImages = ["bg1"]
    var sliders = [SliderData]()
    let arrayHelpImages = ["help1", "help2","help3","help4"]
    let arrayEconceirgeImages = ["econceirge1", "econceirge2", "econceirge3","econceirge4"]
    var currentIndex = 0
    var isSliderCreated = false
    var isWidgetRefreshed = false
    override func viewDidLoad() {
        super.viewDidLoad()
        isWidgetRefreshed = false
        
    
        // Start monitoring when needed, e.g., in AppDelegate or a central place
               NetworkMonitor.shared.startMonitoring()

               // Check the current status
               if NetworkMonitor.shared.isNetworkConnected {
                   print("Internet is available!")
                   // Perform network-dependent actions
               } else {
                   print("No internet connection.")
                   if let loadedObjects = loadCustomObjects(forKey: USER_INFO) {
                       UserInfoModalBase.currentUser = loadedObjects
                       self.loadUserInfoLocally()
                       //print("Loaded objects: \(loadedObjects)")
                   }
                   if let loadedUnitList = loadUnitListInfo(forKey: UNIT_INFO) {
                       self.loadUnitInfoLocally(response: loadedUnitList)
                       //print("Loaded objects: \(loadedObjects)")
                   }
                   // Handle offline state
               }
       
        
        viewShortcutInfo.isHidden = true
        isThinmoCalled = false
        self.getUnitListForUser(isToRefresh: false)
        lbl_AnnouncementCount.layer.cornerRadius = 14.0
        lbl_AnnouncementCount.layer.masksToBounds = true
        view_SwitchProperty.layer.borderColor = themeColor.cgColor
        view_SwitchProperty.layer.borderWidth = 1.0
        view_SwitchProperty.layer.cornerRadius = 10.0
        view_SwitchProperty.layer.masksToBounds = true
        lbl_SwitchProperty.textAlignment = .center
        lbl_SwitchProperty.lineBreakMode = .byWordWrapping
        lbl_SwitchProperty.numberOfLines = 1
        lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
        lbl_SwitchProperty.numberOfLines = 1
        lbl_SwitchProperty.numberOfLines = 1
        lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
        
      
        self.lbl_Announcememt.isHidden = true
        self.viewAnnouncememt.isHidden = true
    
        self.lbl_Marketplace.isHidden = true
        self.collection_MarketPlace.isHidden = true
        if kCurrentUnit != nil{
            self.lbl_SwitchProperty.text =  "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
            var height = self.heightForView(text:"\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)", font:UIFont(name: "Lato-Bold", size: 16.0)!, width:kScreenSize.width - 270)
            height = height < 18 ? 18 : height
             let  ht = height + 12
                         //ht_SwitchView.constant = ht > 30 ?  51 : 30
                         self.lbl_SwitchProperty.numberOfLines = 1
        lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
        }

        let pageControl = UIPageControl.appearance()
        pageControl.pageIndicatorTintColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        pageControl.backgroundColor = UIColor.clear
        pageControl.currentPageIndicatorTintColor = themeColor//UIColor(red: 207/255, green: 72/255, blue: 132/255, alpha: 1.0)
        lbl_dash.isHidden = true
        lbl_AnnouncementCount.isHidden = true
  
        
        dictImages = ["1":"announcemenmt","2":"appointment_unit_takeover","3":"defects_list","4":"appointment_jointinspection","5":"facility_booking","6":"feedback", "32": "condo", "33": "residents", "34": "VisitorManagement", "47": "residents", "50": "face_recognition","52": "open_door", "56": "open_door", "61": "payment_menu", "76": "chat_icon",  "77": "market_place",   "80": "magazine",  "81": "user_guide"]
        

   
        self.navigationController?.isNavigationBarHidden = true
       
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        
      
        let layout1 =  UICollectionViewFlowLayout()
        layout1.minimumLineSpacing = 10
        layout1.minimumInteritemSpacing = 10
        layout1.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let size1 = CGSize(width: 141, height: 130)
        layout1.itemSize = size1
        layout1.scrollDirection = .horizontal
        collection_Help.collectionViewLayout = layout1
        self.collection_Help.reloadData()
        
        
        let layout2 =  UICollectionViewFlowLayout()
        layout2.minimumLineSpacing = 10
        layout2.minimumInteritemSpacing = 10
        layout2.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let size2 = CGSize(width: 141, height: 130)
        layout2.itemSize = size2
        layout2.scrollDirection = .horizontal
        collection_EConceirge.collectionViewLayout = layout2
        self.collection_EConceirge.reloadData()
        self.setHorizontalLayout()
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap))
        self.view.addGestureRecognizer(tap)
        
        timer_switch = Timer.scheduledTimer(timeInterval: 60.0, target: self, selector:#selector(self.countSwitching) , userInfo: nil, repeats: true)
        
          }
     func getUnitListForUser(isToRefresh: Bool){
        
        let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
         print(userId)
        ApiService.get_UnitList(parameters: ["user":userId], completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? UnitListBase){
                    self.saveUnitListInfo(objects: response, forKey: UNIT_INFO)
                    if response.response == 1{
                        kArrayUnits = response.data.sorted(by: { $0.property < $1.property})
                        kCurrentUnit = response.currentUnit
                        kCurrentUnitId = "\(response.currentUnit.unit_id)"
                        kCurrentUnit_Id = "\(response.currentUnit.unit_id)"
                        kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                        UserDefaults.standard.setValue("\(response.currentUnit.unit_id)", forKey: "UnitId")
                        UserDefaults.standard.synchronize()
                        if kCurrentUnit != nil{
                        self.lbl_SwitchProperty.text =  "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                        kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                        var height = self.heightForView(text:"\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)", font:UIFont(name: "Lato-Bold", size: 16.0)!, width:kScreenSize.width - 270)
                        height = height < 18 ? 18 : height
                        //
                       
                        self.lbl_SwitchProperty.numberOfLines = 1
                        self.lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
                        
                    }
                    if isToRefresh{
                        self.getUserInfo()
                    }
                }
                    else{
                        let alert = UIAlertController(title: response.message, message: "", preferredStyle: UIAlertController.Style.alert)
                    
                        alert.addAction(UIAlertAction(title: "Ok", style: .cancel, handler: { action in
              
                             UserDefaults.standard.removeObject(forKey: "UserId")
            UserDefaults.standard.removeObject(forKey: "AccessToken")
                            kAppDelegate.updateLogoutLogs()
                            kAppDelegate.setLogin()
                            
                            
                        }))
                        self.present(alert, animated: true, completion: nil)
                   
                    }
                }
        }
            else if error != nil{
            }
            else{
            }
        })
    }
    @objc func handleTap(){
        if self.isToEdit == true{
            self.isToEdit = false
            self.collection_HomeIcon.reloadData()
        }
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
       }
        
    func setHorizontalLayout(){
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let size = CGSize(width: 78, height: 75)
        layout.itemSize = size
        layout.scrollDirection = .horizontal
        collection_HomeIcon.collectionViewLayout = layout
    
        self.collection_HomeIcon.reloadData()
        
        let layout2 =  UICollectionViewFlowLayout()
        layout2.minimumInteritemSpacing = 15
        layout2.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout2.scrollDirection = .horizontal
        let cellWidth = (kScreenSize.width - 35)/CGFloat(2.0)
        let cellHt = 255//self.viewType == .Profile ? 251 : 266
        let size1 = CGSize(width: CGFloat(cellWidth), height: CGFloat(cellHt))
        layout2.itemSize = size1
        collection_MarketPlace.collectionViewLayout = layout2
        self.collection_MarketPlace.reloadData()
        
        
    }
    func setVerticalLayout(){
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 14
        layout.minimumInteritemSpacing = 14
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let screenwidth = (kScreenSize.width - 77) / 4
        let screenheight = screenwidth * 1.04
        
        let size = CGSize(width: screenwidth, height: screenheight)
        layout.itemSize = size
        layout.scrollDirection = .vertical
        collection_HomeIcon.collectionViewLayout = layout
    
        self.collection_HomeIcon.reloadData()
        self.tableView.reloadData()
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            if self.array_DashboardMenu.count <= 4{
                return super.tableView(tableView, heightForRowAt: indexPath)
            }
            else{
                return super.tableView(tableView, heightForRowAt: indexPath) + ht_CollectionHome.constant
            }
            
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
   
    @objc func tick() {
        updateHomebakground()
        
        self.getThinmooDevicesList()
        
    }
    @objc func autoScroll(){
        if isSliderCreated == true{
            if arrayImages.count > 1{
                self.loadNextController()
            }
        }
    }
    func updateHomebakground(){
        
        let hour = Calendar.current.component(.hour, from: Date())
        
        switch hour {
        case 5..<12 :
            lbl_Title.text = "GOOD MORNING"
            break
        case 12..<19 :
            lbl_Title.text = "GOOD AFTERNOON"//"morning"//"afternoon"
            break
        default: lbl_Title.text = "GOOD EVENING"
        }
        lbl_dash.isHidden = false
    }
    
    //MARK: Create Page Controller
    func createPageController(){
        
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
            isSliderCreated = true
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
        let pageContentViewController = kStoryBoardMain.instantiateViewController(withIdentifier: "PageContentViewController") as! PageContentViewController
        pageContentViewController.imageFile = arrayImages[index]
        pageContentViewController.sliders = self.sliders
        pageContentViewController.pageIndex = index
        pageContentViewController.parentVc = self
        pageContentViewController.isToredirect = true
        return pageContentViewController
    }
    override func getBackgroundImageName() -> String {
        let imgdefault = UserInfoModalBase.currentUser?.data.property.default_bg ?? ""
        return imgdefault
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.isNavigationBarHidden = true
        lbl_SwitchProperty.text = kCurrentUnitName
        self.getUserInfo()
        self.showBottomMenu()
       
        timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector:#selector(self.tick) , userInfo: nil, repeats: false)
        let interval = timerInterval == 0 ? Int(5.0) : Int(timerInterval)
        timer_autoscroll = Timer.scheduledTimer(timeInterval: TimeInterval(interval), target: self, selector:#selector(self.autoScroll) , userInfo: nil, repeats: true)
       
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
       timer.invalidate()
        if timer_autoscroll != nil{
            timer_autoscroll.invalidate()
        }
    }
    func showBottomMenu(){
        
         menu.delegate = self
        popUpMenu.delegate = self
        popUpMenu_Dashboard.delegate = self
        menu.showInView(self.view, title: "", message: "")
    }
    func closeMenu(){
        menu.removeView()
    }
    
    //MARK: UIButton Action
    @IBAction func actionCloseShortcut(_ sender:UIButton) {
        UserDefaults.standard.setValue(true, forKey: KShortcutInfoShown)
        self.viewShortcutInfo.isHidden = true
        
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
                
               
              //  self.navigationController?.popToRootViewController(animated: true)
            }
        }
    }
    override func switchUnitForUser(){
        switchCount = switchCount + 1
       
            let userId =  UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
            
            ApiService.switch_Unit(parameters: ["user":userId, "id": kCurrentUnitId], completion: { status, result, error in
                if status  && result != nil{
                    // if let response = (result as? PropertyListBase){
                    self.getUnitListForUser(isToRefresh: true)
                    self.updateLogStatus()
                    // }
                }
                else if error != nil{
                }
                else{
                }
            })
        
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
    @IBAction func actionMore_Dashboard(_ sender: UIButton){
        self.popUpMenu_Dashboard.showInView(self.view, title: "", message: "")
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
           // UserDefaults.standard.set(nil, forKey: kUserDetails)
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
        /*let appointmentUnitTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentUnitTakeOverTableViewController") as! AppointmentUnitTakeOverTableViewController
        appointmentUnitTVC.appointment = .unitTakeOver
        self.navigationController?.pushViewController(appointmentUnitTVC, animated: true)*/
    }
    @IBAction func actionDefectList(_ sender: UIButton){
        let defectListTVC = kStoryBoardMain.instantiateViewController(identifier: "DefectsSummaryTableViewController") as! DefectsSummaryTableViewController
        self.navigationController?.pushViewController(defectListTVC, animated: true)
    }
    @IBAction func actionAppointmentJointInspection(_ sender: UIButton){
        self.checkAppointmentStatus(type: .jointInspection)
        /*let appointmentUnitTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentUnitTakeOverTableViewController") as! AppointmentUnitTakeOverTableViewController
        appointmentUnitTVC.appointment = .jointInspection
        self.navigationController?.pushViewController(appointmentUnitTVC, animated: true)*/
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
//    func connectThinmooCall(){
//
//        let appId = UserDefaults.standard.value(forKey: kThinmooAppId) as? String ?? ""
//        let devSn = UserDefaults.standard.value(forKey: kThinmooDeviceSn) as? String ?? ""
//        let devName = UserDefaults.standard.value(forKey: kThinmooDeviceName) as? String ?? ""
//        let userId =  UserDefaults.standard.value(forKey: "UserId")as? String ?? "0"
//
//
//
//        TMRTCModule.getRecentCall("", appId: appId, userId: Int32(userId) ?? 0) { result in
//
//        print(result)
//        } onResult: { errCode, msg in
//
//            print("error : \(errCode), Message : \(msg) ")
//        }
//    }
    @IBAction func actionResidents(_ sender: UIButton){
        
       
        
        let condoTVC = kStoryBoardMain.instantiateViewController(identifier: "FileSummaryTableViewController") as! FileSummaryTableViewController
        self.navigationController?.pushViewController(condoTVC, animated: true)

    }
    @IBAction func actionVisitorSummary(_ sender: UIButton){
        let visitorsSummaryTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorsSummaryTableViewController") as! VisitorsSummaryTableViewController
        self.navigationController?.pushViewController(visitorsSummaryTVC, animated: true)
      
    }
   
    
  
    @IBAction func actionFaceRecognition(_ sender: UIButton){
        let faceRecognitionTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ViewFacesTableViewController") as! ViewFacesTableViewController
        self.navigationController?.pushViewController(faceRecognitionTVC, animated: true)
      
    }
    @IBAction func actionSubmittedEForms(_ sender: UIButton){
        let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "EFormSummaryTableViewController") as! EFormSummaryTableViewController
        self.navigationController?.pushViewController(infoVC, animated: true)
        
    }
    func goToSettings(){
        let settingsTVC = kStoryBoardMain.instantiateViewController(identifier: "SettingsTableViewController") as! SettingsTableViewController
        self.navigationController?.pushViewController(settingsTVC, animated: true)
    }
    //MARK: ******  STORING LOCALLY *********
    func saveUserInfo(objects: UserInfoModalBase, forKey key: String) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(objects) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    func saveUnitListInfo(objects: UnitListBase, forKey key: String) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(objects) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    func loadUnitListInfo(forKey key: String) -> UnitListBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(UnitListBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
    func loadCustomObjects(forKey key: String) -> UserInfoModalBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(UserInfoModalBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
    func loadUnitInfoLocally(response: UnitListBase){
       
            kArrayUnits = response.data.sorted(by: { $0.property < $1.property})
            kCurrentUnit = response.currentUnit
            kCurrentUnitId = "\(response.currentUnit.unit_id)"
            kCurrentUnit_Id = "\(response.currentUnit.unit_id)"
            kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
            UserDefaults.standard.setValue("\(response.currentUnit.unit_id)", forKey: "UnitId")
            UserDefaults.standard.synchronize()
            if kCurrentUnit != nil{
                self.lbl_SwitchProperty.text =  "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                kCurrentUnitName = "\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)"
                var height = self.heightForView(text:"\(kCurrentUnit.property),\(kCurrentUnit.building),#\(kCurrentUnit.unit)", font:UIFont(name: "Lato-Bold", size: 16.0)!, width:kScreenSize.width - 270)
                height = height < 18 ? 18 : height
                //
                
                self.lbl_SwitchProperty.numberOfLines = 1
                self.lbl_SwitchProperty.adjustsFontSizeToFitWidth = true
            }
        
    }
    func loadUserInfoLocally(){
        if UserInfoModalBase.currentUser != nil{
            DispatchQueue.main.async{
                let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
                if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
                    self.imgView_Logo.af_setImage(withURL: url)
                }
                self.array_DashboardMenu =  UserInfoModalBase.currentUser!.data.favourites
                
                if  UserInfoModalBase.currentUser!.data.favourites.count == 0{
                    let isShortcutshown =  UserDefaults.standard.value(forKey: KShortcutInfoShown) as? Bool ?? false
                    if isShortcutshown == false{
                        self.viewShortcutInfo.isHidden = false
                    }
                }
                else{
                    self.viewShortcutInfo.isHidden = true
                }
                
                if UserInfoModalBase.currentUser!.data.marketplace_item != nil{
                    self.array_MarketPlace = UserInfoModalBase.currentUser!.data.marketplace_item
                }
                self.ht_CollectionHome.constant = 75
                self.setHorizontalLayout()
                let screenheight = 75
                
                let count = self.array_DashboardMenu.count + 1
                let rowCount = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) )
                self.popUpMenu_Dashboard.setDashboardInfo(array: self.array_DashboardMenu)
                self.collection_Help.reloadData()
                self.collection_EConceirge.reloadData()
            }
            if UserInfoModalBase.currentUser!.data.sliders.count > 0{
                self.sliders = UserInfoModalBase.currentUser!.data.sliders
                self.arrayImages.removeAll()
                for obj in UserInfoModalBase.currentUser!.data.sliders{
                    self.arrayImages.append(obj.banner_image)
                }
            }
            if self.isSliderCreated == false{
                self.createPageController()
            }
            let path = UserInfoModalBase.currentUser!.data.file_path + "/"
            kImageFilePath = "\(path)"
            FileDownloader.clearAllFile()
            
            let fname = UserInfoModalBase.currentUser?.data.user.name.capitalized ?? ""
            let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name.capitalized ?? ""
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
            
            let count = UserInfoModalBase.currentUser?.data.notifications?.announcement
            if count != nil{
                if count! > 0{
                    self.lbl_AnnouncementCount.isHidden = false
                    self.lbl_AnnouncementCount.text = "\(count!)"
                    let announcmt = count == 1 ? "announcement" : "announcements"
                    self.lbl_AnnouncementInfo.text = "\(count!) Unread \(announcmt)"
                    self.lbl_AnnouncementInfo.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
                    self.img_Announcement.image = UIImage(named: "with_announcement")
                }
                else{
                    self.lbl_AnnouncementCount.isHidden = true
                    self.lbl_AnnouncementInfo.text = "No announcements at the moment"
                    self.lbl_AnnouncementInfo.textColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)
                    self.img_Announcement.image = UIImage(named: "without_announcement")
                }
            }
            let roleuser =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
            
            self.lbl_UserName.text = "\(fname) \(lname)"
            let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
            self.lbl_UserRole.text = roleNameuser
            
            
            let permissionarray = UserInfoModalBase.currentUser?.data.permissions.sorted(by: { Int($0.module_id)! < Int($1.module_id)!
            })
            self.array_Permissions.removeAll()
            self.array_PermissionsAllowed.removeAll()
            if permissionarray != nil{
                for obj in permissionarray!{
                    if obj.view == 1 && obj.blocked == 0 && obj.module_id != "4"{
                        if array_allowedModulesBottomMenu.contains(obj.module_id){
                            self.array_Permissions.append(obj)
                        }
                        // self.array_Permissions.append(obj)
                        if array_allowedModules.contains(obj.module_id){
                            self.array_PermissionsAllowed.append(obj)
                            
                        }
                    }
                }
                
                //self.array_Permissions = permissionarray!
                if UserInfoModalBase.currentUser?.data.modules != nil{
                    self.array_Modules = (UserInfoModalBase.currentUser?.data.modules)!
                }
                //  self.array_Permissions = self.array_Permissions
                global_array_Modules = self.array_Modules
                global_array_Permissions = self.array_Permissions
                
                DispatchQueue.main.async {
                    
                    
                    let permission_eforms = self.array_Permissions.first(where:{ $0.module_id == "47"})
                    isEformEnabled = permission_eforms != nil ? true : false
                    let permission_announcemennt = self.array_Permissions.first(where:{ $0.module_id == "1"})
                    if permission_announcemennt != nil{
                        self.lbl_Announcememt.isHidden = false
                        self.viewAnnouncememt.isHidden = false
                    }
                    else{
                        self.lbl_Announcememt.isHidden = true
                        self.viewAnnouncememt.isHidden = true
                        
                    }
                    let permission_MP = self.array_Permissions.first(where:{ $0.module_id == "77"})
                    if permission_MP != nil{
                        self.lbl_Marketplace.isHidden = false
                        self.collection_MarketPlace.isHidden = false
                    }
                    else{
                        self.lbl_Marketplace.isHidden = true
                        self.collection_MarketPlace.isHidden = true
                    }
                    
                    
                    self.collection_HomeIcon.reloadData()
                    self.collection_MarketPlace.reloadData()
                    self.popUpMenu.loadCollection(array_Permissions: self.array_Permissions, array_Modules: self.array_Modules)
                    self.popUpMenu_Dashboard.loadCollection(array_Permissions: self.array_Permissions, array_Modules: self.array_Modules)
                }
                
            }
            
        }
    }
    //MARK: ******  PARSING *********
    override func getUserInfo(){
        ActivityIndicatorView.show("Loading")
        var userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        if userId == "0"{
            userId = "\(UserInfoModalBase.currentUser?.data.user.id ?? 0)"
        }
        
        
        ApiService.get_User_With(userId:"\(userId)" , completion: { status, result, error in
            ActivityIndicatorView.hiding()
            
            
            if self.isThinmoCalled == false{
                self.getUserthinmooinfo()
            }
            self.getAllThinmooDevices()
            if status  && result != nil{
                if let userBase = (result as? UserInfoModalBase){
                    if userBase.response == 1{
                        UserInfoModalBase.currentUser = userBase
                        UserDefaults.standard.setValue("\(userBase.data.property.id! )", forKey: kPropertyId)
                        UserDefaults.standard.synchronize()
                        UserDefaults.standard.setValue(userBase.data.thinmoo_appId, forKey: kThinmooAppId)
                        UserDefaults.standard.synchronize()
                        
                        
                        let interval = Int(userBase.data.SLIDER_TIME_INTERVAL)
                        if interval != nil{
                            self.timer_autoscroll.invalidate()
                            self.timerInterval = Double(interval!)
                            self.timer_autoscroll = Timer.scheduledTimer(timeInterval: TimeInterval(interval!), target: self, selector:#selector(self.autoScroll) , userInfo: nil, repeats: true)
                        }
                        
                        self.saveUserInfo(objects: userBase, forKey: USER_INFO)
                        let propertyId =  "\(UserInfoModalBase.currentUser?.data.property.id ?? 0)"
                        let userId =  "\(UserInfoModalBase.currentUser?.data.user.id ?? 0)"
                        
                       
                        let encoder = JSONEncoder()
                        if let encodedUrl = try? encoder.encode("\(kBaseUrl)") {
                            // Get the shared UserDefaults instance
                            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                                // Handle error
                                return
                            }
                            
                            sharedDefaults.set(encodedUrl, forKey: "baseurl")
                        }
                        let expiry = Int(UserInfoModalBase.currentUser?.data.DOOR_DEVICES_CACHE_TTL ?? "3600000") ?? 3600000
                        if let encodedTtl = try? encoder.encode("\(expiry)") {
                            // Get the shared UserDefaults instance
                            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                                // Handle error
                                return
                            }
                            
                            sharedDefaults.set(encodedTtl, forKey: "TTL")
                        }
                        
                        if let encodedProperty = try? encoder.encode(propertyId) {
                            // Get the shared UserDefaults instance
                            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                                // Handle error
                                return
                            }
                            
                            sharedDefaults.set(encodedProperty, forKey: "propertyId")
                        }
                        if let encodedUserId = try? encoder.encode(userId) {
                            // Get the shared UserDefaults instance
                            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                                // Handle error
                                return
                            }
                            
                            sharedDefaults.set(encodedUserId, forKey: "userId")
                        }
                        if let encodedAccessToken = try? encoder.encode(kAccessToken) {
                            // Get the shared UserDefaults instance
                            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                                // Handle error
                                return
                            }
                            
                            sharedDefaults.set(encodedAccessToken, forKey: "accessToken")
                        }
                        DispatchQueue.main.async{
                            let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
                            if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {

                                self.imgView_Logo.af_setImage(withURL: url)
                            }
                            self.array_DashboardMenu = userBase.data.favourites
                            
                            if userBase.data.favourites.count == 0{
                            let isShortcutshown =  UserDefaults.standard.value(forKey: KShortcutInfoShown) as? Bool ?? false
                                if isShortcutshown == false{
                                    self.viewShortcutInfo.isHidden = false
                                }
                            }
                            else{
                                self.viewShortcutInfo.isHidden = true
                            }
                            
                         //  self.array_HelpInfo = userBase.data.help_banner
                           // self.array_EconceirgeInfo = userBase.data.econcierge
                            //tt
                            if userBase.data.marketplace_item != nil{
                                self.array_MarketPlace = userBase.data.marketplace_item
                            }
                            self.ht_CollectionHome.constant = 75
                            self.setHorizontalLayout()
                            let screenheight = 75
                            
                            let count = self.array_DashboardMenu.count + 1
                            let rowCount = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) )
                            let ht1 =  CGFloat(screenheight) * CGFloat(rowCount)
                            self.popUpMenu_Dashboard.setDashboardInfo(array: self.array_DashboardMenu)
                            self.collection_Help.reloadData()
                            self.collection_EConceirge.reloadData()
                        }
                        if userBase.data.sliders.count > 0{
                            self.sliders = userBase.data.sliders
                            self.arrayImages.removeAll()
                            for obj in userBase.data.sliders{
                                
                                self.arrayImages.append(obj.banner_image)
                            }
                        }
                        if self.isSliderCreated == false{
                            self.createPageController()
                        }
                        let path = userBase.data.file_path + "/"
                        kImageFilePath = "\(path)"
                        FileDownloader.clearAllFile()
                        var imgs: [String] = []
                     /*   if userBase.data.property != nil{
                            if userBase.data.property.company_logo != nil{
                                imgs.append(kImageFilePath + userBase.data.property.company_logo)
                            }
                            if userBase.data.property.default_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.default_bg)
                            }
                            if userBase.data.property.inspection_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.inspection_bg)
                            }
                            if userBase.data.property.announcement_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.announcement_bg)
                            }
                            if userBase.data.property.defect_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.defect_bg)
                            }
                            if userBase.data.property.feedback_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.feedback_bg)
                            }
                            if userBase.data.property.facilities_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.facilities_bg)
                            }
                            if userBase.data.property.takeover_bg != nil{
                                imgs.append(kImageFilePath + userBase.data.property.takeover_bg)
                            }
                            FileDownloader.downloadFiles(files: imgs)
                        }*/
                        /*let encoder = JSONEncoder()
                        let jsonData = try encoder.encode( UserInfoModalBase.currentUser)
                        UserDefaults.standard.set(jsonData, forKey: kUserDetails)
                        */
                        
                       
                      //  self.loadBackgroundImage()
                        let fname = UserInfoModalBase.currentUser?.data.user.name.capitalized ?? ""
                        let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name.capitalized ?? ""
                        let profilePic = UserInfoModalBase.currentUser?.data.moreInfo.profile_picture ?? ""
                        //if profilePic_
                       // self.imgView_Profile.af_
                        if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                            self.imgView_Profile.af_setImage(
                                        withURL: url1,
                                        placeholderImage: UIImage(named: "avatar"),
                                        filter: nil,
                                        imageTransition: .crossDissolve(0.2)
                                    )
                           // self.imgView_Profile.af_setImage(withURL: url1)
                        }
                        else{
                            self.imgView_Profile.image = UIImage(named: "avatar")
                        }
                        
                        let count = UserInfoModalBase.currentUser?.data.notifications?.announcement
                        if count != nil{
                            if count! > 0{
                                self.lbl_AnnouncementCount.isHidden = false
                                self.lbl_AnnouncementCount.text = "\(count!)"
                                let announcmt = count == 1 ? "announcement" : "announcements"
                                self.lbl_AnnouncementInfo.text = "\(count!) Unread \(announcmt)"
                                self.lbl_AnnouncementInfo.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
                                self.img_Announcement.image = UIImage(named: "with_announcement")
                            }
                            else{
                                self.lbl_AnnouncementCount.isHidden = true
                                self.lbl_AnnouncementInfo.text = "No announcements at the moment"
                                self.lbl_AnnouncementInfo.textColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)
                                self.img_Announcement.image = UIImage(named: "without_announcement")
                            }
                        }
                        let roleuser =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
                        
                         self.lbl_UserName.text = "\(fname) \(lname)"
                        let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                        self.lbl_UserRole.text = roleNameuser
                        
                        
                     
                        let permissionarray = UserInfoModalBase.currentUser?.data.permissions.sorted(by: { Int($0.module_id)! < Int($1.module_id)!
                        })
                        self.array_Permissions.removeAll()
                        self.array_PermissionsAllowed.removeAll()
                        if permissionarray != nil{
                            for obj in permissionarray!{
                                if obj.view == 1 && obj.blocked == 0 && obj.module_id != "4"{
                                    if array_allowedModulesBottomMenu.contains(obj.module_id){
                                    self.array_Permissions.append(obj)
                                    }
                                   // self.array_Permissions.append(obj)
                                    if array_allowedModules.contains(obj.module_id){
                                        self.array_PermissionsAllowed.append(obj)
                                       
                                    }
                                }
                            }
                           
                            //self.array_Permissions = permissionarray!
                            if UserInfoModalBase.currentUser?.data.modules != nil{
                                self.array_Modules = (UserInfoModalBase.currentUser?.data.modules)!
                            }
                          //  self.array_Permissions = self.array_Permissions
                            global_array_Modules = self.array_Modules
                            global_array_Permissions = self.array_Permissions
                          
                            DispatchQueue.main.async {
                                
                                let permission_announcemennt = self.array_Permissions.first(where:{ $0.module_id == "1"})
                                if permission_announcemennt != nil{
                                    self.lbl_Announcememt.isHidden = false
                                    self.viewAnnouncememt.isHidden = false
                                }
                                else{
                                    self.lbl_Announcememt.isHidden = true
                                    self.viewAnnouncememt.isHidden = true
                                
                                }
                                let permission_MP = self.array_Permissions.first(where:{ $0.module_id == "77"})
                                if permission_MP != nil{
                                    self.lbl_Marketplace.isHidden = false
                                    self.collection_MarketPlace.isHidden = false
                                }
                                else{
                                    self.lbl_Marketplace.isHidden = true
                                    self.collection_MarketPlace.isHidden = true
                                }
                                
                                
                                self.collection_HomeIcon.reloadData()
                                self.collection_MarketPlace.reloadData()
                                self.popUpMenu.loadCollection(array_Permissions: self.array_Permissions, array_Modules: self.array_Modules)
                                self.popUpMenu_Dashboard.loadCollection(array_Permissions: self.array_Permissions, array_Modules: self.array_Modules)
                            }
                            
                        }
                        
                        
                       
                    }
                    else if userBase.response == 101{
                        kAppDelegate.minimiseApp()
                    }
                    else{
                   
//                        if userBase.message == "Account has been de-activated!"{
//                            kAppDelegate.minimiseApp()
//                        }
//                        else{
                        self.view.endEditing(true)
                        self.displayErrorAlert(alertStr: "", title: userBase.message)
                        //}
                    }
                }
        }
            else if error != nil{
                
                if error!.code == -1009{
                   // self.displayToastMessage("Internet connection appears offline")
                }
                else{
                    self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
                }
            }
            else{
              //  self.displayToastMessage("ffffff" + error?.code)
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        
        })
          
    }
    func showSubscriptionAlert(title:String){
        self.displayErrorAlert(alertStr: "\(title) is currently not available in your subscription. Please contact us to find out more on how to unlock this function for your property.", title: "")
    }
    func getDashboardinfo(){
        ActivityIndicatorView.show("Loading")
      //  let userId = UserInfoModalBase.currentUser?.data.user.id
        let userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        let propertyId = UserDefaults.standard.value(forKey: kPropertyId) as? String ?? "0"
        
        let params = ["user":userId , "property": propertyId]
       // UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.get_DashboardInfo(parameters: params, completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            self.getThinmooDevicesList()
            if status  && result != nil{
                if let response = (result as? DashboardInfoModalBase){
                    DispatchQueue.main.async{
                    self.array_DashboardMenu = response.favourites
                        self.ht_CollectionHome.constant = 75
                        self.setHorizontalLayout()
                        let screenheight = 75
                        
                        let count = self.array_DashboardMenu.count + 1
                        let rowCount = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) )
                        let ht1 =  CGFloat(screenheight) * CGFloat(rowCount)
                        self.popUpMenu_Dashboard.setDashboardInfo(array: self.array_DashboardMenu)
                      /*  if self.array_DashboardMenu.count <= 4{
                            self.ht_CollectionHome.constant = 75
                            self.setHorizontalLayout()
                        }
                        else{
                            self.setVerticalLayout()
                            let screenwidth = (kScreenSize.width - 77) / 4
                            let screenheight = screenwidth * 1.04
                            
                            let count = self.array_DashboardMenu.count + 1
                            let rowCount = (Int(count/4) + (Int(count%4) > 0 ? 1  : 0) )
                            let ht1 =  screenheight * CGFloat(rowCount)
                            self.ht_CollectionHome.constant =  ht1 + CGFloat((15 * (rowCount - 1)))
                        }
                       */
                    }
                }
        }
            else if error != nil{
                //self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func getUserthinmooinfo(){
        ActivityIndicatorView.show("Loading")
      //  let userId = UserInfoModalBase.currentUser?.data.user.id
        let userId = UserDefaults.standard.value(forKey: "UserId") as? String ?? "0"
        ApiService.get_ThinmooInfo(parameters: ["user_id":userId ], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                self.isThinmoCalled = true
                if let response = (result as? ThinmooInfoModalBase){
                    if response.data != nil{
                        if let info = response.data.household_device_info {
                            if info.data.count > 0{
                                let deviceInfo = info.data[0]
                                let deviceSn = deviceInfo.devSn
                                let devName = deviceInfo.devName
                                let devicemac = deviceInfo.devMac
                                let appEkey = deviceInfo.appEkey
                                
                                
                                
                                
                                UserDefaults.standard.setValue(appEkey, forKey: kThinmooDeviceEKey)
                                UserDefaults.standard.setValue(devicemac, forKey: kThinmooDeviceMacAddress)
                                UserDefaults.standard.setValue(deviceSn, forKey: kThinmooDeviceSn)
                                UserDefaults.standard.setValue(devName, forKey: kThinmooDeviceName)
                                UserDefaults.standard.synchronize()
                            }
                        }
                    }
                }
        }
            else if error != nil{
                //self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    
    func addToFavourites(moduleId: Int){
        
        let propertyId =   UserInfoModalBase.currentUser?.data.property.id ?? 0 //38//
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0 //269/
        ApiService.addToFavourites(parameters: ["user": userId, "property":propertyId, "menu": moduleId, "unit_no": kCurrentUnit_Id], completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? EnquiryResponseModal){
                    
                        self.displayErrorAlert(alertStr: "", title: response.message)
                   // self.getDashboardinfo()
                    self.getUserInfo()
                }
                
              
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
        })
    }
    
    func removeFromFavourites(moduleId: Int){
        
        let propertyId =   UserInfoModalBase.currentUser?.data.property.id ?? 0 //38//
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0 //269/
        ApiService.removeFromFavourites(parameters: ["user": userId, "property":propertyId, "menu": moduleId,"unit_no": kCurrentUnit_Id], completion: { status, result, error in
            self.isToEdit = false
            
            if status  && result != nil{
                if let response = (result as? EnquiryResponseModal){
                    
                        self.displayErrorAlert(alertStr: "", title: response.message)
               //     self.getDashboardinfo()
                    self.getUserInfo()
               
                }
                
              
        }
            else if error != nil{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
        })
    }

   
    func getAllThinmooDevices(){
        
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.get_AllUserDevices(parameters: ["user_id": userId, "property":propertyId], completion: { status, result, error in
           
            if status  && result != nil{
                if let response = (result as? AllDeviceListBase){
                    
                        self.saveAllDevices(objects: response, forKey: ALLDEVICES_INFO)
                    }
                
                 
        }
            
        })
    }
    func saveAllDevices(objects: AllDeviceListBase, forKey key: String) {
        let expiry = Int(UserInfoModalBase.currentUser?.data.DOOR_DEVICES_CACHE_TTL ?? "3600000") ?? 3600000
       // let expiry =  10000
        let expiryInSeconds =  Int(expiry/1000)
        let expiryDate = Date().addingTimeInterval(TimeInterval(expiryInSeconds))
        

        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(objects) {
            UserDefaults.standard.set(encoded, forKey: key)
            UserDefaults.standard.set(expiryDate, forKey: ALLDEVICES_EXPIRY)

            // Get the shared UserDefaults instance
            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                // Handle error
                return
            }

            sharedDefaults.set(encoded, forKey: ALLDEVICES_INFO)
            if let encodedExpiry = try? encoder.encode(expiryDate) {
                sharedDefaults.set(encodedExpiry, forKey: ALLDEVICES_EXPIRY)
            }
            WidgetCenter.shared.reloadAllTimelines()
        }
    }
   
   
    func getThinmooDevicesList(){
        
        let propertyId =   UserInfoModalBase.currentUser?.data.property.id ?? 0 //38//
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0 //269/
        ApiService.get_AuthorizedDevices(isBluetooth: true, parameters: ["user_id": userId, "property":propertyId], completion: { status, result, error in
            if status  && result != nil{
                if let response = (result as? DeviceListModalBase){
                    self.deviceData = response
                   
                    self.tempDevDict = NSMutableDictionary()
                    var flag = false
                    for device in response.data{
                        if device.moreinfo.proximity_setting == 1{
                            self.isProximityEnabled = true
                            let devSn = device.thinmoo.devSn
                            let model = LibDevModel()
                            model.devSn = device.thinmoo.devSn
                            model.devMac = device.thinmoo.devMac
                            model.eKey = device.thinmoo.appEkey
                            model.devType = Int32(device.thinmoo.deviceModelValue)
                            self.tempDevDict[devSn] = model
                            flag = true
                        }
                    }
                    if flag == false{
                        self.isProximityEnabled = false
                    }
                    if self.isProximityEnabled == true
                    {
                        LibDevModel.startBackgroundMode()
                        LibDevModel.onBGScanOver { scanDevDict in
                            if scanDevDict?.count == 0{
                                return
                            }
                            if scanDevDict != nil{
                                self.openNearDeviceByScan(scanDevDict: NSMutableDictionary(dictionary: scanDevDict!))
                            }
                        }
                    }
                    else{
                        LibDevModel.stopBackgroundMode()
                    }
                }
                
              
        }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
            else{
              //  self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
            }
        })
    }
    func openNearDeviceByScan(scanDevDict:NSMutableDictionary){

        
        if scanDevDict.allValues is [String]{
        let rssiArray = scanDevDict.allValues as! [String]
        let rssiSortedArray = rssiArray.sorted(by: <)
        let devSn = self.getOpenDevSn(rssiArray: rssiSortedArray as NSArray, scanDict: scanDevDict)
       // print("====Open devsn: \(devSn)")
        if self.tempDevDict[devSn] != nil{
          //  ActivityIndicatorView.show("Loading")
            let devModel = self.tempDevDict[devSn] as! LibDevModel
            let ret = LibDevModel.controlDevice(devModel, andOperation: 0x00)
            if ret != 0{
                self.displayToastMessage("Open Failure，reason ret= \(ret)")
                return
            }
            // Receive the open result - the callback function
            LibDevModel.onControlOver { ret, msgDict in
                //ActivityIndicatorView.hiding()
                self.onCommOver(model: devModel, ret: Int(ret), msgDict: msgDict!)
            }
        }
        else{
          //  self.displayToastMessage("There are no devices within the permissions")
        }
        }
        else{
            if scanDevDict.allValues is [Int]{
            let rssiArray = scanDevDict.allValues as! [Int]
            let rssiSortedArray = rssiArray.sorted(by: <)
            let devSn = self.getOpenDevSn1(rssiArray: rssiSortedArray as NSArray, scanDict: scanDevDict)
          //  print("====Open devsn: \(devSn)")
            if self.tempDevDict[devSn] != nil{
              //  ActivityIndicatorView.show("Loading")
                let devModel = self.tempDevDict[devSn] as! LibDevModel
                let ret = LibDevModel.controlDevice(devModel, andOperation: 0x00)
                if ret != 0{
                   // ActivityIndicatorView.hiding()
                    self.displayToastMessage("Open Failure，reason ret= \(ret)")
                    return
                }
                // Receive the open result - the callback function
                LibDevModel.onControlOver { ret, msgDict in
                    //ActivityIndicatorView.hiding()
                    self.onCommOver(model: devModel, ret: Int(ret), msgDict: msgDict!)
                }
            }
            else{
             //   self.displayToastMessage("There are no devices within the permissions")
            }
            
            }
            
            
        }
        }
    
    func getOpenDevSn(rssiArray: NSArray, scanDict: NSMutableDictionary) -> String?{
    
//        let maxIndex = rssiArray.count - 1
//        for index in stride(from: maxIndex, to: 0, by: -1)
//        {
        let maxIndex = rssiArray.count - 1
        for index in 0...maxIndex {
            for obj in scanDict
            {
                let devSn = obj.key as! Int64
                let signal = obj.value as! String
                if (signal == rssiArray[index] as! String)
                {
               
                    // If you want to limit the distance, add rssi judgment
    //                if ([rssiArray[i] intValue] >= -75) // 如果需要判断开门距离，这里添加判断（rssi >= -65 近距离，rssi >= -75 中距离）
    //                {
                        // User must has the auth device
                        if (self.tempDevDict[String(devSn)] != nil) // 用户需要有设备的权限
                        {
                            return String(devSn)//obj as! String
                        }
    //                }
                }
            }
        }
        return nil
    }
    
    
    
    
    func getOpenDevSn1(rssiArray: NSArray, scanDict: NSMutableDictionary) -> String?{
        let maxIndex = rssiArray.count - 1
        for index in stride(from: maxIndex, to: -1, by: -1){
            for obj in scanDict
            {
                let devSn = obj.key as! String
                let signal = obj.value as! Int
                if (signal == rssiArray[index] as! Int)
                {
               
                        if (self.tempDevDict[String(devSn)] != nil) // 用户需要有设备的权限
                        {
                            return String(devSn)//obj as! String
                        }
                }
            }
        }
        return nil
    }
    func onCommOver(model: LibDevModel, ret:Int, msgDict: NSMutableDictionary){
        if ret == 0{
//            self.displayToastMessage("Open door success")
            self.alertView.delegate = self
            self.alertView.showInViewAsSuccess(self.view_Background, title: "Door has been opened", okTitle: "Home", cancelTitle: "Back", iconName: "moveIOsuccess")
            insertThinmooRecord(device: model, status: 1)
        }
        else{
           // self.displayToastMessage("Open door failure，ret= \(ret)")
            var msg = ""
             switch ret{
             case -101,49,-100,-103:
                 msg  = "Bluetooth on the phone is not turned on"
             case -104:
                 msg  = "Failed to open the door"
             case -105:
                 msg  = "No response from Device"
             case -106:
                 msg  = "Device is not around"
             case -107:
                 msg  = "Device is busy"
               default:
                 msg = "\(ret)- Something went wrong when opening the door. Please try again in a moment."
             }
             self.displayErrorAlert(alertStr: "Operation device failure - \(msg) ", title: "Oops")
            insertThinmooRecord(device: model, status: 0)
        }
    }
    func insertThinmooRecord(device : LibDevModel, status: Int){
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let insertDate = formatter.string(from:  Date())
       
        
        ApiService.insert_thinmooRecord(parameters: ["user_id": userId, "property_id":propertyId, "devSn": device.devSn!, "devMac":device.devMac, "devType": device.devType, "eKey" :  device.eKey,"status": "\(status)", "call_date_time": "\(insertDate)", "action_type": 1], completion: { status, result, error in
        
        
           
         //   ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? ThinmooRecordBase){
                   //Success
                }
        }
            else if error != nil{
             //   self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    //MARK: GET AD DETAIL
    func getAdDetail(ad:AdDetail){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.mp_AdDetail(  parameters: ["user_id": userId, "id": ad.id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdDetailBase){
                   
                    
                     if response.response == 1 {
                         let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
                            
                        let ad = response.data
                         let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPAdDetailsTableViewController") as! MPAdDetailsTableViewController
                         infoVC.ad = ad
                     infoVC.adType =  ad!.userdata.id == userId ? .Profile : .Buy
                        self.navigationController?.pushViewController(infoVC, animated: true)
                             
                        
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
    //MARK: ******  PARSING *********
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
    deinit {
           // Stop monitoring when no longer needed, if started specifically in this class
            NetworkMonitor.shared.stopMonitoring()
       }
}

extension HomeTableViewController: DashboardPopUpMenuDelegate{
    func onDashboardCloseClicked(_ sender: UIButton) {
        self.popUpMenu_Dashboard.closeAlert()
    }
    
    func onDashboardPopUpMenuClicked(_ sender: UIButton) {
        if self.array_DashboardMenu.count <= 5{
            self.addToFavourites(moduleId: sender.tag)
        }
        else{
            self.displayErrorAlert(alertStr: "You can add upto 6 menus in dashboard", title: "Oops")
        }
    }
    
    
}


extension HomeTableViewController: PopUpMenuDelegate{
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
        case 20:
            self.goToSettings()
        case 21:
            self.actionLogout(sender)
        case 22:
            self.actionChat(sender)
        case 23:
            self.actionMarketPlace(sender)
        case 24:
            self.actionMagazine(sender)
        case 25:
            self.actionUserGuide(sender)
        
        default:
            break
        
        }
    }
    
    
}
extension HomeTableViewController: MenuViewDelegate{
    func onMenuClicked(_ sender: UIButton) {
        switch sender.tag {
        case 1:
            
            self.getUserInfo()
            break
        case 2:
            actionNotification(sender)
            
            break
        case 3:
            actionMore(sender)
            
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
extension HomeTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.collection_HomeIcon{
            return self.array_DashboardMenu.count >= 6 ? 6 : array_DashboardMenu.count + 1
            //array_DashboardMenu.count + 1//self.array_DashboardMenu.count > 6 ? 6 : array_DashboardMenu.count
        }
        if collectionView == self.collection_Help{
            return  array_HelpInfo.count
        }
        if collectionView == self.collection_MarketPlace{
            return  array_MarketPlace.count
        }
        else{
            return array_EconceirgeInfo.count
        }
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == self.collection_HomeIcon{
            if indexPath.row < array_DashboardMenu.count{
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "homeCell", for: indexPath) as! HomeIconCollectionViewCell
                
                let info = array_DashboardMenu[indexPath.item]
                cell.lbl_Heading.text = (info.id == 52 || info.id == 56) ? "Door Open" : info.name
                
                
                cell.btn_Remove.isHidden = !isToEdit
                cell.btn_Remove.tag = indexPath.item
                cell.btn_Remove.addTarget(self, action: #selector(HomeTableViewController.actionRemoveFavourite(_:)), for: .primaryActionTriggered)
                
                let name = "\(info.id)"
//                info.name.trimmingTrailingSpaces == nil ? info.name : info.name.trimmingTrailingSpaces
                let img = dictImages[name]
                cell.img_Icon.image = UIImage(named: img ?? "announcement")
                cell.btn_Icon.tag = indexPath.item
                cell.btn_Icon.addTarget(self, action: #selector(HomeTableViewController.actionIcon(_:)), for: .primaryActionTriggered)
                
                
//                let tapGesture = UITapGestureRecognizer(target: self, action: #selector (tap))  //Tap function will call when user tap on button
                let longGesture = UILongPressGestureRecognizer(target: self, action: #selector(longpressed(_:)))  //Long function will call when user long press on button.
//                  tapGesture.numberOfTapsRequired = 1
//                cell.btn_Icon.addGestureRecognizer(tapGesture)
                cell.btn_Icon.addGestureRecognizer(longGesture)
                
                
                //            let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
                //            cell.view_Outer.addGestureRecognizer(tap)
                
                return cell
            }
            else{
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "addCell", for: indexPath) as! HomeIconCollectionViewCell
                cell.btn_Icon.addTarget(self, action: #selector(HomeTableViewController.actionMore_Dashboard(_:)), for: .primaryActionTriggered)
                return cell
                
            }
        }
        else  if collectionView == self.collection_Help{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "helpCell", for: indexPath) as! ImageCollectionViewCell
            cell.view_img.layer.cornerRadius = 10.0
            cell.view_img.layer.masksToBounds = true
            let img = array_HelpInfo[indexPath.item]
            if let url1 = URL(string: "\(kImageFilePath)/" + img.ad_image) {
               // self.imgView_Profile.af_setImage(withURL: url1)
                cell.view_img.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
            else{
                cell.view_img.image = UIImage(named: "help1")
            }
           // cell.view_img.image = UIImage(named: img)
            return cell
        }
        else if collectionView == self.collection_MarketPlace{
           // MP_ProfileCell
           let userid = UserInfoModalBase.currentUser?.data.user.id
            let item = array_MarketPlace[indexPath.item]
            var identifier =  "MP_itemCell"
            if item.userdata != nil{
                identifier = item.userdata.id == userid ? "MP_ProfileCell" : "MP_itemCell"
            }
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! MarketPlaceItemCollectionViewCell
            
            if cell.img_User != nil{
                cell.img_User.addborder(radius: 10.0)
            }
            cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            cell.view_Outer.layer.cornerRadius = 12.0
            cell.view_Outer.layer.masksToBounds = true
            
            
            //            cell.btn_More.tag = indexPath.row
            //            cell.btn_More.addTarget(self, action: #selector(self.actionMore_Ad(_:)), for: .touchUpInside)
            //
            cell.btn_More.isHidden = true
            
            cell.view_Outer.tag = indexPath.item
            let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap1(_:)))
            cell.view_Outer.addGestureRecognizer(tap)
            
            
            
            if identifier == "MP_ProfileCell"{
                cell.lbl_ItemName.text = item.title
                cell.lbl_ItemPrice.text = "$" + item.price
                if item.condition_info != nil{
                    cell.lbl_ItemCondition.text = item.condition_info.type
                }
                if item.condition_info == nil{
                    cell.view_Info.isHidden = false
                    cell.lbl_Info.text = "\(item.registered_count) out of \(item.members_count!) confirmed"
                }
                else{
                    cell.view_Info.isHidden = true
                }
                cell.lbl_Likes.text = "\(item.likes_count) likes"
                if item.images.count > 0{
                    let img = item.images[0].upload
                    if let url = URL(string: "\(kImageFilePath)/" + img) {
                       
                        cell.img_Item.af_setImage(
                            withURL: url,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)) { img in
                                if !(img is UIImage) {
                                   
                                    self.getData(from: url) { data, response, error in
                                        guard let data = data, error == nil else { return }
                                       
                                        DispatchQueue.main.async() { [weak self] in
                                            cell.img_Item.image = UIImage(data: data)
                                        }
                                    }
                                }
                            }
                          
                    }
                }
            }
            else {
               
              
                
                
                cell.lbl_ItemName.text = item.title
                cell.lbl_ItemPrice.text = "$" + item.price
                if item.condition_info != nil{
                    cell.lbl_ItemCondition.text = item.condition_info.type
                }
                if item.userdata != nil{
                    cell.lbl_UserName.text = item.userdata.first_name
                    if let url = URL(string: "\(kImageFilePath)/" + item.userdata.profile_picture) {
                        cell.img_User.af_setImage(
                            withURL: url,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)) { img in
                                
                            }
                        
                    }
                }
                cell.view_Info.isHidden = true
                if item.images.count > 0{
                    let img = item.images[0].upload
                    if let url = URL(string: "\(kImageFilePath)/" + img) {
                        
                        cell.img_Item.af_setImage(
                            withURL: url,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)) { img in
                                if !(img is UIImage) {
                                    
                                    self.getData(from: url) { data, response, error in
                                        guard let data = data, error == nil else { return }
                                        
                                        DispatchQueue.main.async() { [weak self] in
                                            cell.img_Item.image = UIImage(data: data)
                                        }
                                    }
                                }
                            }
                        
                    }
                }
                if item.like_status == 0{
                    cell.btn_Favorite.isSelected = false
                }
                else{
                    cell.btn_Favorite.isSelected = true
                }
                
            }
            return cell
        }
        else{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "econceirgeCell", for: indexPath) as! ImageCollectionViewCell
            cell.view_img.layer.cornerRadius = 10.0
            cell.view_img.layer.masksToBounds = true
            let img = array_EconceirgeInfo[indexPath.item]
            if let url1 = URL(string: "\(kImageFilePath)/" + img.banner_image) {
               // self.imgView_Profile.af_setImage(withURL: url1)
                cell.view_img.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
            else{
                cell.view_img.image = UIImage(named: "econceirge1")
            }
           // cell.view_img.image =  UIImage(named: img)
            return cell
        }
    }
    @objc func handleTap1(_ sender: UITapGestureRecognizer? = nil) {
        let indx = (sender! as UITapGestureRecognizer).view!.tag
        let item =  array_MarketPlace[indx]
           
            
        self.getAdDetail(ad: item)
        
    }

    @objc func longpressed(_ sender: UITapGestureRecognizer? = nil) {

        print("Long press")
        self.isToEdit = true
        self.collection_HomeIcon.reloadData()
    }
    @objc @IBAction func actionRemoveFavourite(_ sender: UIButton){
        let info = self.array_DashboardMenu[sender.tag]
        removeFromFavourites(moduleId: info.id)
    }
    @objc @IBAction func actionIcon(_ sender: UIButton){
        self.view.endEditing(true)
//        let permission = array_PermissionsAllowed[sender.tag]
//        let module = self.array_Modules.first(where:{ $0.id == Int(permission.module_id)})
        let info = array_DashboardMenu[sender.tag]
        let permission = info.permission
        if permission == 2{
            self.showSubscriptionAlert(title:info.name)
        }
        else{
            switch info.id {
            case 1:
                self.actionAnnouncement(UIButton())
            case 2:
                self.actionAppointmemtUnitTakeOver(UIButton())
            case 3:
                self.actionDefectList(UIButton())
            case 4:
                self.actionAppointmentJointInspection(UIButton())
            case 5:
                self.actionFacilityBooking(sender)
                break
            case 6:
                self.actionFeedback(sender)
                break
           
            case 32:
                self.actionCondo(sender)
                break
            case 33:
                self.actionResidents(sender)
                break
            case 34:
                self.actionVisitorSummary(sender)
                break
            case 50:
                self.actionFaceRecognition(sender)
                break
            case 47:
                self.actionSubmittedEForms(sender)
            case 52, 56:
                self.getThinmooDevices()
            case 61:
                self.actionInvoiceSummary(sender)
           
            case 76:
                self.actionChat(sender)
            case 77:
                self.actionMarketPlace(sender)
            case 80:
                self.actionMagazine(UIButton())
            case 81:
                self.actionUserGuide(UIButton())
            
            default:
                break
            }
       // if module != nil{
//            switch info.name.trimmingTrailingSpaces {
//            case kAnnouncement:
//                self.actionAnnouncement(UIButton())
//            case kUnitTakeOver:
//                self.actionAppointmemtUnitTakeOver(UIButton())
//            case kDefect:
//                self.actionDefectList(UIButton())
//            case kJointInspection:
//                self.actionAppointmentJointInspection(UIButton())
//            case kFacilities:
//                self.actionFacilityBooking(UIButton())
//            case kFeedback:
//                self.actionFeedback(UIButton())
//            case kCondoDocuments:
//                self.actionCondo(UIButton())
//            case kResidentsFileUpload:
//                self.actionResidents(UIButton())
//
//            case kFAQ:
//                actionFAQ(UIButton())
//            case kVisitorManagement:
//                actionVisitorSummary(UIButton())
//            case kFacialRecognition:
//                actionFaceRecognition(UIButton())
//            case kEFormSubmissions:
//               actionSubmittedEForms(UIButton())
//            case kBluetooth, kDoorOpen:
//               getThinmooDevices()
//            case kPayment:
//                actionInvoiceSummary(UIButton())
//
//            default:
//                break
//            }
        }
            
            
      //  }
    }
    
    

    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
        self.view.endEditing(true)
      //  let permission = array_PermissionsAllowed[(sender! as UITapGestureRecognizer).view!.tag]
       // let module = self.array_Modules.first(where:{ $0.id == Int(permission.module_id)})
        let info = array_DashboardMenu[(sender! as UITapGestureRecognizer).view!.tag]
        let permission = info.permission
        if permission == 2{
            self.showSubscriptionAlert(title:info.name)
        }
        else{
       // if module != nil{
            switch info.id {
            case 1:
                self.actionAnnouncement(UIButton())
            case 2:
                self.actionAppointmemtUnitTakeOver(UIButton())
            case 3:
                self.actionDefectList(UIButton())
            case 4:
                self.actionAppointmentJointInspection(UIButton())
            case 5:
                self.actionFacilityBooking(UIButton())
                break
            case 6:
                self.actionFeedback(UIButton())
                break
           
            case 32:
                self.actionCondo(UIButton())
                break
            case 33:
                self.actionResidents(UIButton())
                break
            case 34:
                self.actionVisitorSummary(UIButton())
                break
            case 50:
                self.actionFaceRecognition(UIButton())
                break
            case 47:
                self.actionSubmittedEForms(UIButton())
            case 52, 56:
                self.getThinmooDevices()
            case 61:
                self.actionInvoiceSummary(UIButton())
           
            case 76:
                self.actionChat(UIButton())
            case 77:
                self.actionMarketPlace(UIButton())
            case 80:
                self.actionMagazine(UIButton())
            case 81:
                self.actionUserGuide(UIButton())
            
            default:
                break
            }
        }
            
            
       // }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
}
    
extension UIViewController{
    func openDoor(){
        
    }
}
extension HomeTableViewController: UIPageViewControllerDataSource,UIPageViewControllerDelegate{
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
extension HomeTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    
}
