//
//  ThinmooDeviceListTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 21/04/22.
//

import UIKit
import DropDown
import WidgetKit
class ThinmooDeviceListTableViewController: BaseTableViewController {
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    lazy var refreshControlDevices = UIRefreshControl()
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_tableOuter: UIView!
   @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
     @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var collection_Devices: UICollectionView!
    @IBOutlet weak var view_Background: UIView!
    let alertView: AlertView = AlertView.getInstance
   
//    var deviceData: DeviceListModalBase!
//    var remoteDeviceData: RemoteDeviceListModalBase!
    
    var array_BluetoothDevices = [DeviceListModal]()
    var array_RemoteDevices = [DeviceData]()
    
    var heightSet = false
    var isBluetooth = false
    var timer : Timer!
    var isExpired = false
    
    var tableHeight: CGFloat = 0
    let pulsator_view: PulsatingView = PulsatingView.getInstance
    var tempDevDict: NSMutableDictionary!
    
    
    var isToOpenDoor = false
    var devSn = ""
    var devMac = ""
    var appEkey = ""
    var deviceModelValue = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if UserInfoModalBase.currentUser == nil
        {
            if let loadedObjects = loadUserInfo(forKey: USER_INFO) {
            UserInfoModalBase.currentUser = loadedObjects
            self.getThinmooDevicesList(isBluetooth: self.isBluetooth)
            
        }
        }
        else{
            self.getThinmooDevicesList(isBluetooth: self.isBluetooth)
        }
        tableView.refreshControl = refreshControlDevices
        refreshControlDevices.addTarget(self, action: #selector(refreshData(_:)), for: .valueChanged)
        isExpired = false
        NetworkMonitor.shared.startMonitoring()

        // Check the current status
        if NetworkMonitor.shared.isNetworkConnected {
            print("Internet is available!")
           
              //  self.getThinmooDevicesList(isBluetooth: self.isBluetooth)
          
            
            // Perform network-dependent actions
        } else {
            print("No internet connection.")
           
            // Handle offline state
            self.loadDataOffline(isBluetooth: self.isBluetooth)
            if let loadedUnitList = loadUnitListInfo(forKey: UNIT_INFO) {
                self.loadUnitInfoLocally(response: loadedUnitList)
            }
            if let loadedObjects = loadUserInfo(forKey: USER_INFO) {
                UserInfoModalBase.currentUser = loadedObjects
                self.loadUserInfoLocally()
            }
        }
       
        
        self.navigationController?.isNavigationBarHidden = true
        tempDevDict = NSMutableDictionary()
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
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
        lblTitle.text = isBluetooth ? "Bluetooth Door Open" : "Remote Door Open"
        let layout =  UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        let cellWidth = (kScreenSize.width - 70)/CGFloat(2.0)
        let size = CGSize(width: cellWidth, height: 150)
        layout.itemSize = size
        collection_Devices.collectionViewLayout = layout
    
        self.collection_Devices.reloadData()
        imgView_Profile.layer.cornerRadius = 25.0
        imgView_Profile.layer.masksToBounds = true
        imgView_Profile.layer.borderColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0).cgColor
        imgView_Profile.layer.borderWidth = 1.0
        
      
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
        
       
        let timer = Timer(fireAt: expiryDate, interval: 0, target: self, selector: #selector(expireData), userInfo: nil, repeats: false)
        RunLoop.main.add(timer, forMode: .common)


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
    func refreshData(isBluetooth: Bool){
        lblTitle.text = isBluetooth ? "Bluetooth Door Open" : "Remote Door Open"
        self.isBluetooth = isBluetooth
        self.heightSet = false
        self.getThinmooDevicesList(isBluetooth: isBluetooth)
      
    }
    @objc func refreshData(_ sender: UIRefreshControl) {
           // This method will be called when the user pulls to refresh.
           // Implement your data fetching or reloading logic here.
        self.getThinmooDevicesList(isBluetooth: self.isBluetooth)
           // Simulate a network call or data update
           DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
              
               // End the refreshing animation
               sender.endRefreshing()
           }
       }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        self.tableHeight = self.collection_Devices.contentSize.height + 20
      
        if self.tableHeight > 0 && heightSet == false{
        DispatchQueue.main.async {
            self.collection_Devices.reloadData()
            self.tableView.reloadData()
            self.heightSet = true
        }
       }
        
            
            view_Background.roundCorners(corners: [.topLeft, .topRight], radius: 25.0)
        
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 1{
            return tableHeight > 0 ?  tableHeight + 195 :  super.tableView(tableView, heightForRowAt: indexPath)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        lbl_SwitchProperty.text = kCurrentUnitName
        self.showBottomMenu()
     
       /* if isBluetooth{
            var flag = false
            for obj in self.deviceData.data{
                if obj.moreinfo.proximity_setting == 1{
                    flag = true
                    break
                }
            }
            if flag == true{
                    LibDevModel.startBackgroundMode()
                    LibDevModel.onBGScanOver { scanDevDict in
                        if scanDevDict?.count == 0{
                            return
                        }
                        if scanDevDict != nil{
                        self.openNearbyDevicebyScan(scanDevDict: scanDevDict!)
                        }
                    }
               
            }
            else{
                LibDevModel.stopBackgroundMode()
            }
        }*/
    }
    func loadUserInfo(forKey key: String) -> UserInfoModalBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(UserInfoModalBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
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
    func loadUserInfoLocally(){
        if UserInfoModalBase.currentUser != nil{
            DispatchQueue.main.async{
                let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
                if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
                    self.imgView_Logo.af_setImage(withURL: url)
                }
               
            }
           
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
            
           let roleuser =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
            
            self.lbl_UserName.text = "\(fname) \(lname)"
            let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
            self.lbl_UserRole.text = roleNameuser
            
            
            
            
        }
    }
/*    func openNearbyDevicebyScan(scanDevDict: NSMutableDictionary){
        // Get the open device sn
        let rssiArray = scanDevDict.allValues
        // Signal values are sorted in ascending order. Example: [-85, -73, -65]
        let rssiSortedArray = rssiArray.sort(by: <)
        let devSn = [self getOpenDevSn:rssiSortedArray andScanDict:scanDevDict];
        NSLog(@"====Open devsn:%@", devSn);
        if (self.tempDevDict[devSn] != nil)
        {
            // Use SDK Open door
            MBProgressHUD *hud = [MBProgressHUD showMessage:@"openning..."];
            LibDevModel *devModel = self.tempDevDict[devSn];
            int ret = [LibDevModel controlDevice:devModel andOperation:0x00];  // E.g 1：Use controlDevice interface
            //    int ret = [LibDevModel openDoor:self.tempDevDict[devSn]]; // E.g 2：Use openDoor interface
            
            if (ret != SUCCESS)
            {
                [hud hide:YES afterDelay:0];
                [self showMsg:[NSString stringWithFormat:@"Open Failure，reason ret=%d", ret]];
                return;
            }
            // 接收开门结果--回调函数
            // Receive the open result - the callback function
            [LibDevModel onControlOver:^(int ret, NSMutableDictionary *msgDict) {
                [hud hide:YES afterDelay:0];
    //            [self showMsg:[NSString stringWithFormat:@"Device：%@ Open Success", devSn]];
                [self onCommOver:ret andMsgDict:msgDict];
            }];
        }
        else
        {
            self.displayToastMessage("There are no devices within the permissions")
            return
        }
    }
    
    func getOpenDevSn(rssiArray: NSArray, scanDict: NSMutableDictionary) -> String{
    
        let maxIndex = rssiArray.count - 1
        for index in stride(from: maxIndex, to: 0, by: -1)
        {
            for obj in scanDict
            {
                if (scanDict[(obj as! NSString)] == rssiArray[index])
                {
                    // If you want to limit the distance, add rssi judgment
    //                if ([rssiArray[i] intValue] >= -75) // 如果需要判断开门距离，这里添加判断（rssi >= -65 近距离，rssi >= -75 中距离）
    //                {
                        // User must has the auth device
                        if (self.tempDevDict[obj] != nil) // 用户需要有设备的权限
                        {
                            return obj as! String
                        }
    //                }
                }
            }
        }
        return nil;
    }
*/
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        self.closeMenu()
        if timer != nil{
            timer.invalidate()
        }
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
        let imgdefault = UserInfoModalBase.currentUser?.data.property.default_bg ?? UserInfoModalBase.currentUser?.data.property.default_bg
        
        return imgdefault ?? ""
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
    
    func openDoor_Bluetooth(device : DeviceListModal?, devSn: String, devMac: String, appEkey: String, deviceModelValue: String){
        let model = LibDevModel()
//        let devSn = UserDefaults.standard.value(forKey: kThinmooDeviceSn) as? String ?? ""
//        let devName = UserDefaults.standard.value(forKey: kThinmooDeviceName) as? String ?? ""
//        let devEkey = UserDefaults.standard.value(forKey: kThinmooDeviceEKey) as? String ?? ""
//        let devMac = UserDefaults.standard.value(forKey: kThinmooDeviceMacAddress) as? String ?? ""
        if device != nil{
            model.devSn = device!.thinmoo.devSn
            model.devMac = device!.thinmoo.devMac
            model.eKey = device!.thinmoo.appEkey
            model.devType = Int32(device!.thinmoo.deviceModelValue)
        }
        else{
            model.devSn = devSn
            model.devMac = devMac
            model.eKey = appEkey
            model.devType = Int32(deviceModelValue) ?? 0
       
        }
        
        pulsator_view.showInView(self.view_Background)
        
        
     
      
       let returnData = LibDevModel.openDoor(model)
       
        
        if returnData == 0{
            LibDevModel.onControlOver { ret, msgDict in
                if ret == 0{
                    self.pulsator_view.removeView()
                 
                    self.alertView.delegate = self
                    self.alertView.showInViewAsSuccess(self.view_Background, title: "Door opened successfully", okTitle: "Home", cancelTitle: "Back", iconName: "moveIOsuccess")
                   
                    self.insertThinmooRecord(device: device, devSn: device != nil ? device!.thinmoo.devSn : devSn, devMac: device != nil ? device!.thinmoo.devMac : devMac, appEkey: device != nil ? device!.thinmoo.appEkey : appEkey, deviceModelValue: device != nil ? "\(device!.thinmoo.deviceModelValue)": deviceModelValue, status: 1)
                }
                else{
                    self.pulsator_view.removeView()
                   // ActivityIndicatorView.hiding()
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
                    //self.displayToastMessage("Operation device failure，ret= \(ret)")
                    self.insertThinmooRecord(device: device, devSn: device != nil ? device!.thinmoo.devSn : devSn, devMac: device != nil ? device!.thinmoo.devMac : devMac, appEkey: device != nil ? device!.thinmoo.appEkey : appEkey, deviceModelValue: device != nil ? "\(device!.thinmoo.deviceModelValue)": deviceModelValue, status: 0)
              
                }
            }
        }
        else{
            pulsator_view.removeView()
        //    ActivityIndicatorView.hiding()
            var msg = ""
             switch returnData{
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
                 msg = "\(returnData)- Something went wrong when opening the door. Please try again in a moment."
             }
             self.displayErrorAlert(alertStr: "Operation device failure - \(msg) ", title: "Oops")
            
          //  self.displayToastMessage("Operation device failure，ret= \(returnData)")
            self.insertThinmooRecord(device: device, devSn: device != nil ? device!.thinmoo.devSn : devSn, devMac: device != nil ? device!.thinmoo.devMac : devMac, appEkey: device != nil ? device!.thinmoo.appEkey : appEkey, deviceModelValue: device != nil ? "\(device!.thinmoo.deviceModelValue)": deviceModelValue, status: 0)
      
        }
        
    }
    func insertThinmooRecord(device : DeviceListModal?, devSn: String, devMac: String, appEkey: String, deviceModelValue: String, status: Int){
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let insertDate = formatter.string(from:  Date())
       
        var devSn = ""
        var devMac = ""
        var appEkey = ""
        var deviceModelValue = ""
        
        if device != nil{
            devSn = device!.thinmoo.devSn
            devMac = device!.thinmoo.devMac
            appEkey = device!.thinmoo.appEkey
            deviceModelValue = "\(device!.thinmoo.deviceModelValue)"
        }
        else{
            devSn = self.devSn
            devMac = self.devMac
            appEkey = self.appEkey
            deviceModelValue = "\(self.deviceModelValue)"
       
        }
        
        ApiService.insert_thinmooRecord(parameters: ["user_id": userId, "property_id":propertyId, "devSn": devSn, "devMac": devMac, "devType":  deviceModelValue, "eKey" :  appEkey,"status": "\(status)", "call_date_time": "\(insertDate)", "action_type": 0], completion: { status, result, error in
        
        
           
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
  
    
    func callRemoteDoorOpen(device : DeviceData?, devSn: String, token: String){
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
       
        let snNo = device == nil ? devSn : device!.devSn
        
        ApiService.openRemoteDoor(parameters: ["user_id": userId, "property":propertyId, "devSn": snNo], completion: { status, result, error in
        
        
           
         //   ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? RemoteDoorOpenBase){
                    let msg = response.message
                    let code = response.code
                    if msg == "成功" || code == 0{
                        DispatchQueue.main.async {
                           // self.displayToastMessage("Success")
                            self.alertView.delegate = self
                            self.alertView.showInViewAsSuccess(self.view_Background, title: "Door has been opened", okTitle: "Home", cancelTitle: "Back", iconName: "moveIOsuccess")
                           
                        }
                       
                    }
                     else if code == 99999{
                         self.getThinmooToken(device: device, devSn: devSn)
                        }
                        else if msg == "设备离线，操作失败"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                            }
                        }
                        else if msg == "设备离线，操作失败"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                            }
                        }
                        else if msg == "缺少accessToken参数"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                            }
                        }
                        else if msg == "Invalid token"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                            }
                        }
                        else if msg == "设备序列号不能为空"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door. Device SN not found. Please try again.", title: "")
                            }
                        }
                        else if msg == "设备不存在"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door. Device not found. Please try again.", title: "")
                            }
                        }
                        else if msg == "extCommunityId和extCommunityUuid不能同时为空"
                        {
                            DispatchQueue.main.async{
                                self.displayErrorAlert(alertStr: "Unable to open the door due to property not found. Please try again.", title: "")
                            }
                        }
                    
                    
                    
                    
                   //Success
                }
        }
            else if error != nil{
               self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
                self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
     /*   let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
         let url = URL(string: "https://api-cloud.thinmoo.com/sqDoor/extapi/remoteOpenDoor")!
         var request = URLRequest(url: url)
         request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
         request.httpMethod = "POST"
         let parameters: [String: Any] = [
             "accessToken": token,
             "extCommunityUuid": propertyId,
             "devSn": device.devSn,
             "delay":"5",
             "empUuid": userId
         ]
         request.httpBody = parameters.percentEncoded()

         let task = URLSession.shared.dataTask(with: request) { data, response, error in
             guard let data = data,
                 let response = response as? HTTPURLResponse,
                 error == nil else {                                              // check for fundamental networking error
                 print("error", error ?? "Unknown error")
                 return
             }

             guard (200 ... 299) ~= response.statusCode else {                    // check for http errors
                 print("statusCode should be 2xx, but is \(response.statusCode)")
                 print("response = \(response)")
               //  self.displayToastMessage("Response: \(response)")
                 return
             }

             let responseString = String(data: data, encoding: .utf8)
            // let str = "{\"code\":0,\"msg\":\"成功\",\"time\":\"50ms\",\"data\":0}"
             let jsonDict = self.convertStringToDictionary(text: responseString!)
             if jsonDict != nil{
                 let msg = jsonDict!["msg"] as? String
                 let code = jsonDict!["code"] as? Int
                 if msg != nil && code != nil{
                 if msg == "成功" || code == 0{
                     DispatchQueue.main.async {
                        // self.displayToastMessage("Success")
                         self.alertView.delegate = self
                         self.alertView.showInViewAsSuccess(self.view_Background, title: "Door has been opened", okTitle: "Home", cancelTitle: "Back", iconName: "moveIOsuccess")
                        
                     }
                    
                 }
                  else if code == 99999{
                         self.getThinmooToken(device: device)
                     }
                     else if msg == "设备离线，操作失败"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                         }
                     }
                     else if msg == "设备离线，操作失败"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door because the device is offline. Please try again.", title: "")
                         }
                     }
                     else if msg == "缺少accessToken参数"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                         }
                     }
                     else if msg == "Invalid token"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door due to an invalid access token. Please try again.", title: "")
                         }
                     }
                     else if msg == "设备序列号不能为空"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door. Device SN not found. Please try again.", title: "")
                         }
                     }
                     else if msg == "设备不存在"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door. Device not found. Please try again.", title: "")
                         }
                     }
                     else if msg == "extCommunityId和extCommunityUuid不能同时为空"
                     {
                         DispatchQueue.main.async{
                             self.displayErrorAlert(alertStr: "Unable to open the door due to property not found. Please try again.", title: "")
                         }
                     }
                     
                 }
             }
            // self.displayToastMessage("Response: \(responseString!)")
           
             print("responseString = \(responseString)")
         }

         task.resume()
     */
    }
    func loadDataOffline(isBluetooth: Bool){

        if let loadedObjects = loadAllDeviceInfo(forKey: ALLDEVICES_INFO) {
            self.array_BluetoothDevices = loadedObjects.bluetooth_data
            self.array_RemoteDevices = loadedObjects.remote_data
                DispatchQueue.main.async {
                    self.collection_Devices.reloadData()
                    self.tableView.reloadData()
                    if self.isToOpenDoor{
                        if self.isExpired{
                            self.displayToastMessage("Device data is expired.Please refresh and try again!")
                        }
                        else{
                            if self.isBluetooth{
                                self.openDoor_Bluetooth(device: nil, devSn: self.devSn, devMac: self.devMac, appEkey: self.appEkey, deviceModelValue: self.deviceModelValue)
                            }
                            
                        }
                    }
                }
            }
           
        
       
    }
    func loadAllDeviceInfo(forKey key: String) -> AllDeviceListBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            
            let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget")
            var storedExpiryDate : Date!
            if let savedObjectsData = sharedDefaults?.data(forKey: "ALLDEVICES_EXPIRY") {
                let decoder = JSONDecoder()
                if let loadedbaseUrl = try? decoder.decode(Date.self, from: savedObjectsData) {
                    storedExpiryDate = loadedbaseUrl
                }
            }
            
            
           // if let storedExpiryDate = UserDefaults.standard.object(forKey: ALLDEVICES_EXPIRY) as? Date{
            if storedExpiryDate != nil{
                if Date() < storedExpiryDate {
                
            } else {
                self.isExpired = true
                DispatchQueue.main.async {
                    
                    self.collection_Devices.reloadData()
                }
               // print("Data expired and removed.")
            }
        } else {
           // print("Data not found or no expiry date set.")
        }
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(AllDeviceListBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
    /*
    func saveBluetoothInfo(objects: DeviceListModalBase, forKey key: String) {
     //   let expiry =  10000
        let expiry = Int(UserInfoModalBase.currentUser?.data.DOOR_DEVICES_CACHE_TTL ?? "3600000") ?? 3600000
        let expiryInSeconds =  Int(expiry/1000)
        let expiryDate = Date().addingTimeInterval(TimeInterval(expiryInSeconds))
        let timer = Timer(fireAt: expiryDate, interval: 0, target: self, selector: #selector(expireData), userInfo: nil, repeats: false)
        RunLoop.main.add(timer, forMode: .common)

        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(objects) {
            UserDefaults.standard.set(encoded, forKey: key)
            UserDefaults.standard.set(expiryDate, forKey: BLUETOOTH_EXPIRY)
            
           // let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget")
            // Get the shared UserDefaults instance
            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                // Handle error
                return
            }

            sharedDefaults.set(encoded, forKey: "bluetooth")

            WidgetCenter.shared.reloadAllTimelines()
        }
    }
     
    func loadBluetoothInfo(forKey key: String) -> DeviceListModalBase? {
        if let savedObjectsData = UserDefaults.standard.data(forKey: key) {
            if let storedExpiryDate = UserDefaults.standard.object(forKey: BLUETOOTH_EXPIRY) as? Date{
                if Date() < storedExpiryDate {
                
            } else {
                self.isExpired = true
                DispatchQueue.main.async {
                    
                    self.collection_Devices.reloadData()
                }
               // print("Data expired and removed.")
            }
        } else {
           // print("Data not found or no expiry date set.")
        }
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(DeviceListModalBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
   
    func saveRemoteInfo(objects: RemoteDeviceListModalBase, forKey key: String) {
        let expiry = Int(UserInfoModalBase.currentUser?.data.DOOR_DEVICES_CACHE_TTL ?? "3600000") ?? 3600000
       // let expiry =  10000
        let expiryInSeconds =  Int(expiry/1000)
        let expiryDate = Date().addingTimeInterval(TimeInterval(expiryInSeconds))
         timer = Timer(fireAt: expiryDate, interval: 0, target: self, selector: #selector(expireData), userInfo: nil, repeats: false)
        RunLoop.main.add(timer, forMode: .common)

        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(objects) {
            UserDefaults.standard.set(encoded, forKey: key)
            UserDefaults.standard.set(expiryDate, forKey: REMOTE_EXPIRY)

            // Get the shared UserDefaults instance
            guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
                // Handle error
                return
            }

            sharedDefaults.set(encoded, forKey: "remote")
            WidgetCenter.shared.reloadAllTimelines()
        }
    }
    */
    @objc func expireData() {
            print("Method executed at the specified time!")
            // Invalidate the timer if it's a one-time event and you don't need it anymore
        
        self.isExpired = true
        DispatchQueue.main.async {
            
            self.collection_Devices.reloadData()
        }
        if timer != nil{
            timer.invalidate()
        }
        }
    /*
    func loadRemoteInfo(forKey key: String) -> RemoteDeviceListModalBase? {
        
        
        
        if let savedObjectsData = UserDefaults.standard.data(forKey: key)
        {
            
            if let storedExpiryDate = UserDefaults.standard.object(forKey: REMOTE_EXPIRY) as? Date{
                if Date() < storedExpiryDate {
                
            } else {
                self.isExpired = true
                DispatchQueue.main.async {
                    
                    self.collection_Devices.reloadData()
                }
               // print("Data expired and removed.")
            }
        } else {
           // print("Data not found or no expiry date set.")
        }
    
            
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(RemoteDeviceListModalBase.self, from: savedObjectsData) {
                return loadedObjects
            }
        }
        return nil
    }
    */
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
    func getThinmooDevicesList(isBluetooth: Bool){
        
        ActivityIndicatorView.show("Loading")
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.get_AuthorizedDevices(isBluetooth: isBluetooth, parameters: ["user_id": userId, "property":propertyId], completion: { status, result, error in
            self.getAllThinmooDevices()
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                
                if isBluetooth{
                if let response = (result as? DeviceListModalBase){
                    self.isExpired = false
                  //  self.saveBluetoothInfo(objects: response, forKey: BLUETOOTH_INFO)
                    self.array_BluetoothDevices = response.data
                    self.collection_Devices.reloadData()
                    self.heightSet = false
                   
                        DispatchQueue.main.async {
                            self.collection_Devices.reloadData()
                            self.tableView.reloadData()
                           
                            if self.isToOpenDoor{
                                
                                self.openDoor_Bluetooth(device: nil, devSn: self.devSn, devMac: self.devMac, appEkey: self.appEkey, deviceModelValue: self.deviceModelValue)
                            }
                    }
                }
                }
                else{
                    if let response = (result as? RemoteDeviceListModalBase){
                        self.isExpired = false
                      //  self.saveRemoteInfo(objects: response, forKey: REMOTE_INFO)
                        self.array_RemoteDevices = response.data
                        self.collection_Devices.reloadData()
                        self.heightSet = false
                       
                            DispatchQueue.main.async {
                                self.collection_Devices.reloadData()
                                self.tableView.reloadData()
                               
                                if self.isToOpenDoor{
                                    
                                    self.getThinmooToken(device: nil, devSn: self.devSn)
                                }
                        }
                    }
                }
                 
        }
            else if error != nil{
                if error!.code == -1009{
                }
                else{
                    self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
                }
                self.loadDataOffline(isBluetooth: isBluetooth)
            }
            else{
                self.displayErrorAlert(alertStr: "Server busy. Please try again shortly.", title: "Oops")
                self.loadDataOffline(isBluetooth: isBluetooth)
            }
        })
    }
   // (device: device, devSn: "", devMac: "", appEkey: "", deviceModelValue: "")
    func getThinmooToken(device : DeviceData?, devSn: String){
        ActivityIndicatorView.show("Loading")
        let propertyId =  UserInfoModalBase.currentUser?.data.property.id ?? 0
        ApiService.getThinmooAccessToken(parameters: ["property":propertyId ]) { status, result, error in
           ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? ThinmooTokenBase){
                    
                    let token = response.token
                    
                    self.callRemoteDoorOpen(device: device != nil ? device! : nil, devSn: devSn,  token: token)
                    
                }
                
                
            }
            
        
            else if error != nil{
               
            }
            else{
              
            }
        }
        
        
        
        
     /*   let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let url = URL(string: "https://api-cloud.thinmoo.com/sqDoor/extapi/remoteOpenDoor")!
        var request = URLRequest(url: url)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        let parameters: [String: Any] = [
            "accessToken": self.accesstoken,
            "extCommunityUuid": self.extCommunityuuid,
            "devSn": self.deviceSn,
            "delay":"5",
            "empUuid": userId
        ]
        request.httpBody = parameters.percentEncoded()

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data,
                let response = response as? HTTPURLResponse,
                error == nil else {                                              // check for fundamental networking error
                print("error", error ?? "Unknown error")
                return
            }

            guard (200 ... 299) ~= response.statusCode else {                    // check for http errors
                print("statusCode should be 2xx, but is \(response.statusCode)")
                print("response = \(response)")
              //  self.displayToastMessage("Response: \(response)")
                return
            }

            let responseString = String(data: data, encoding: .utf8)
           // let str = "{\"code\":0,\"msg\":\"成功\",\"time\":\"50ms\",\"data\":0}"
            let jsonDict = self.convertStringToDictionary(text: responseString!)
            if jsonDict != nil{
                let msg = jsonDict!["msg"] as? String
                let code = jsonDict!["code"] as? Int
                if msg != nil && code != nil{
                if msg == "成功" || code == 0{
                    self.displayToastMessage("Success")
                }
                    else if code == 99999{
                        self.getThinmooAccessToken()
                    }
                }
            }
           // self.displayToastMessage("Response: \(responseString!)")
          
            print("responseString = \(responseString)")
        }

        task.resume()*/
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
        self.navigationController?.popViewController(animated: true)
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
}
extension ThinmooDeviceListTableViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

        if isBluetooth{
            return array_BluetoothDevices.count
        }
        else{
            return array_RemoteDevices.count
        }
      
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "deviceCell", for: indexPath) as! DeviceCollectionViewCell
       // cell.lbl_DeviceName.text = "Main Gate"
        let imgName = isBluetooth ? "bluetooth_white" : "remote_white"
        let image = UIImage(named: imgName)
        cell.imgIcon.image = image
        if !isExpired{
            cell.imgIcon.setImageColor(color: themeColor)
            cell.lbl_DeviceName.textColor = themeColor
        }
        else{
            cell.imgIcon.setImageColor(color: .lightGray)
            cell.lbl_DeviceName.textColor = .lightGray
        }
        if isBluetooth{
            
            let device =  array_BluetoothDevices[indexPath.item]
                
                cell.lbl_DeviceName.text = device.thinmoo.devName
          
        }
        else{
            let device = array_RemoteDevices[indexPath.item]
            cell.lbl_DeviceName.text = device.devName
        }
        cell.view_Outer.tag = indexPath.item
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        cell.view_Outer.addGestureRecognizer(tap)
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        cell.view_Outer.layer.cornerRadius = 10.0
        cell.view_Outer.layer.masksToBounds = true
        cell.btn_Icon.tag = indexPath.item
        cell.btn_Icon.addTarget(self, action: #selector(self.actionIcon(_:)), for: .primaryActionTriggered)
        return cell
    }
    @objc @IBAction func actionIcon(_ sender: UIButton){
        if isExpired{
            self.displayToastMessage("Device data is expired.Please refresh and try again!")
        }
        else{
            if self.isBluetooth{
                let device = array_BluetoothDevices[sender.tag]
                
                self.openDoor_Bluetooth(device: device, devSn: "", devMac: "", appEkey: "", deviceModelValue: "")
            }
            else{
                let device = array_RemoteDevices[sender.tag]
                self.getThinmooToken(device: device, devSn: "")
            }
        }
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        if isExpired{
            self.displayToastMessage("Device data is expired.Please refresh and try again!")
        }
        else{
            if self.isBluetooth{
                let device = array_BluetoothDevices[(sender! as UITapGestureRecognizer).view!.tag]
                
                
                self.openDoor_Bluetooth(device: device, devSn: "", devMac: "", appEkey: "", deviceModelValue: "")
            }
            else{
                let device = array_RemoteDevices[(sender! as UITapGestureRecognizer).view!.tag]
                self.getThinmooToken(device: device, devSn: "")
            }
        }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
       
      
    
}
extension ThinmooDeviceListTableViewController: PopUpMenuDelegate{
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
             break
        case 18:
             
            self.actionInvoiceSummary(sender)
            break
        case 20:
             
            self.goToSettings()
        case 21:
             actionLogout(sender)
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

extension ThinmooDeviceListTableViewController: MenuViewDelegate{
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
extension ThinmooDeviceListTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        self.navigationController?.popToRootViewController(animated: true)
    }
    
    
}
