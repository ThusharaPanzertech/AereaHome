//
//  MarketPlaceTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 14/11/23.
//

import UIKit
import DropDown
import FirebaseCore
import FirebaseFirestore
enum MarketPlaceViewType{
    case sell
    case sellToInterestGroup
    case Buy
    case Profile
    case ShowSuccessList
    case YourListing
    case Favourites
    case InterestGroup
}

class MarketPlaceTableViewController: NewBaseTableViewController {
    var array_ChatLists = [ChatDataMessage]()
   var termsText = ""
    let menu: MenuView = MenuView.getInstance
    let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
    var imagePicker = UIImagePickerController()
    var selectedCategoryIndex = 0
    var selectedPickerIndex = 0
    var selectedAdId = 0
    var selectedAdUserId = 0
    var isToShowSuccessListscreen = false
    var isToDeleteAd = false
    var isToBlockUser = false
    var isToReportAd = false
    var arr_AdConditions = [AdsType]()
    var arr_MyAdList = [AdDetail]()
    var arr_AdList = [AdDetail]()
    var arr_GroupAdList = [AdDetail]()
    var arr_LikedAdList = [AdDetail]()
    let db = Firestore.firestore()
    var listener : ListenerRegistration!
     //Outlets
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var lbl_UnreadCount: UILabel!
    @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var view_Background1: UIView!
    
    @IBOutlet weak var collection_Images: UICollectionView!
    @IBOutlet weak var collection_Categories: UICollectionView!
    @IBOutlet weak var collection_Listing: UICollectionView!
    
    @IBOutlet weak var txt_Search: UITextField!
    @IBOutlet weak var txt_ListingTitle: UITextField!
    @IBOutlet weak var txt_Condition: UITextField!
    @IBOutlet weak var lbl_ConditionTitle:UILabel!
    @IBOutlet weak var btn_Condition:UIButton!
    @IBOutlet weak var imgArrow_Condition:UIImageView!
    
    @IBOutlet weak var txt_Price: UITextField!
    @IBOutlet weak var txtViewDescription: UITextView!
    @IBOutlet weak var ht_images: NSLayoutConstraint!

    @IBOutlet weak var lbl_SuccessMsg: UILabel!
    @IBOutlet weak var lbl_lSuccessDesc: UILabel!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet var arr_Add: [UIView]!
    @IBOutlet var arr_TextFields: [UITextField]!
    var viewType    : MarketPlaceViewType = .sell
    
    var arr_Categories = ["Sell","Buy","Interest Group","Liked","Profile"]
    var arr_Images = [UIImage]()
    var arr_Ads = [String]()
    var placeholder_Description = "Describe what you are selling and include any details buyer might be interested in"
    let reportview: ReportView = ReportView.getInstance
    let termsview: TermsView = TermsView.getInstance
    let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
    override func viewDidLoad() {
        super.viewDidLoad()
        getTermsText()
        lbl_UnreadCount.layer.masksToBounds = true
        lbl_UnreadCount.layer.cornerRadius = 10
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.dismissKeyboard))
        tap.delegate = self
        self.tableView.addGestureRecognizer(tap)
        let imgLogo = UserInfoModalBase.currentUser?.data.property.company_logo ?? ""
        if let url = URL(string: "\(kImageFilePath)/" + imgLogo) {
            self.imgView_Logo.af_setImage(withURL: url)
              
        }
//        let role =  UserInfoModalBase.currentUser?.data.unit?.unit ?? ""
//        let roleName =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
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
        
        view_Background1.layer.cornerRadius = 25.0
        view_Background1.layer.masksToBounds = true
        
        txtViewDescription.delegate = self
        let layout1 =  UICollectionViewFlowLayout()
        layout1.minimumInteritemSpacing = 0
        layout1.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout1.scrollDirection = .horizontal
        collection_Categories.collectionViewLayout = layout1
        DispatchQueue.main.async {
            
            self.collection_Categories.reloadData()
            self.collection_Categories.contentOffset = CGPoint(x: -30, y: 0)
            let cellWidth1 = (kScreenSize.width - 80)/CGFloat(3.0)
            let x = ((kScreenSize.width - 60) / 2) - (cellWidth1/2)
            self.collection_Images.contentOffset = CGPoint(x: -x, y: 0)
        }
        
        let layout2 =  UICollectionViewFlowLayout()
        layout2.minimumInteritemSpacing = 15
        layout2.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout2.scrollDirection = .vertical
        let cellWidth = (kScreenSize.width - 35)/CGFloat(2.0)
        let cellHt = 255//self.viewType == .Profile ? 251 : 266
        let size = CGSize(width: CGFloat(cellWidth), height: CGFloat(cellHt))
        layout2.itemSize = size
        collection_Listing.collectionViewLayout = layout2
        self.collection_Listing.reloadData()
        self.collection_Listing.isScrollEnabled = false
        
        
        let layout3 =  UICollectionViewFlowLayout()
        layout3.minimumInteritemSpacing = 10
        layout3.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        layout3.scrollDirection = .vertical
        let cellWidth1 = (kScreenSize.width - 15)/CGFloat(2.0)
        let cellHt1 = 100
        let size1 = CGSize(width: CGFloat(cellWidth1), height: CGFloat(cellHt1))
        layout3.itemSize = size1
        collection_Images.collectionViewLayout = layout3
        for vw in self.arr_Add{
            vw.layer.cornerRadius = 25.0
            vw.layer.masksToBounds = true
        }
        
        collection_Listing.backgroundColor = .clear
        collection_Categories.backgroundColor = .clear
        txtViewDescription.textColor = placeholderColor
        self.getAdConditions()
        
        self.modifyClearButtonWithImage(image: UIImage(named: "clear")!)
        txt_Search.attributedPlaceholder = NSAttributedString(string: txt_Search.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        txtViewDescription.inputAccessoryView = toolbar
        txt_Price.inputAccessoryView = toolbar
        txt_Condition.inputAccessoryView = toolbar
        
        
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        txtViewDescription.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
    }

   

override func viewWillAppear(_ animated: Bool) {
    super.viewWillAppear(animated)
    getChatSummary()
    lbl_SwitchProperty.text = kCurrentUnitName

   
    self.showBottomMenu()
    self.popUpMenu.loadCollection(array_Permissions: global_array_Permissions, array_Modules: global_array_Modules)
    
    if self.viewType == .Buy{
       
       self.get_SearchAdsList(isToSearch: false)
   }
   else if self.viewType == .InterestGroup{
      
       self.getGroupAdsList(isToSearch: false)
   }
   else if self.viewType == .Favourites{
       
       self.getMyLikedAdsList()
   }
   else if self.viewType == .Profile{
       
       self.getMyAdsList()
   }
    
}
override func viewWillDisappear(_ animated: Bool) {
    super.viewWillDisappear(animated)
    
    self.closeMenu()
    if self.listener != nil{
        self.listener.remove()
    }
}
    func getChatSummary() {
        self.array_ChatLists.removeAll()
    
        var unRead = 0
        self.listener = db.collection(FIRESTORE_CHAT_PATH).whereField("memberIds", arrayContains: "\(userId)").whereField("messages", isNotEqualTo: []).addSnapshotListener { querySnapshot, err in
           
            if let err = err {
                print("Error getting documents: \(err)")
            } else {
                unRead = 0
                for document in querySnapshot!.documents {
                    let results = document.data()
                    do{
                        
                        var listingtem = try ChatDataMessage(results)
                        listingtem.documentId = document.documentID
                       
                        if let row = self.array_ChatLists.firstIndex(where: {$0.listingItem.id == listingtem.listingItem.id &&  $0.memberIds == listingtem.memberIds}) {
                            self.array_ChatLists[row] = listingtem
                        }
                      
                        else{
                            self.array_ChatLists.append(listingtem)
                        }
                       
                        
                     /* 
                      let chatUserId = listingtem.memberIds.first(where: { $0 == "\(self.userId)" } )
                      if chatUserId != nil{
                            if let udata = listingtem.members[chatUserId!] as? NSDictionary{
                                let lastReadUuid = udata["lastReadMessageUuid"] as? String
                                if lastReadUuid != nil{
                                    let indx = listingtem.messages.firstIndex(where: { $0.uuid == lastReadUuid})
                                    if indx != nil{
                                        let count = (listingtem.messages.count - (indx! + 1))
                                       
                                        unRead = unRead + count
                                    }
                                    else{
                                        let count = (listingtem.messages.count - 1)
                                        unRead = unRead + count
                                    }
                                }
                                else{
                                    let count = (listingtem.messages.count -  1)
                                    unRead = unRead + count
                                }
                            }
                            } */
                        
                    }catch let error {
                        print(error)
                       
                    }
                }
                print("----------------")
                print(self.array_ChatLists)
                print("----------------\(self.array_ChatLists.count)")
               
                unRead = 0
                for listingtem in self.array_ChatLists{
                    let chatUserId = listingtem.memberIds.first(where: { $0 == "\(self.userId)" } )
                    if chatUserId != nil{
                        if let udata = listingtem.members[chatUserId!] as? NSDictionary{
                            let lastReadUuid = udata["lastReadMessageUuid"] as? String
                            if lastReadUuid != nil{
                                let indx = listingtem.messages.firstIndex(where: { $0.uuid == lastReadUuid})
                                if indx != nil{
                                    let count = (listingtem.messages.count - (indx! + 1))
                                    
                                    unRead = unRead + count
                                }
                                else{
                                    let count = (listingtem.messages.count - 1)
                                    unRead = unRead + count
                                }
                            }
                            else{
                                let count = (listingtem.messages.count -  1)
                                unRead = unRead + count
                            }
                        }
                    }
                }
                print("*****\(unRead)")
                DispatchQueue.main.async {
                    self.lbl_UnreadCount.isHidden = unRead == 0
                    self.lbl_UnreadCount.text = "\(unRead)"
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
    func modifyClearButtonWithImage(image : UIImage) {
        let clearButton = UIButton(type: .custom)
        clearButton.setImage(image, for: .normal)
        clearButton.frame = CGRect(x: 0, y: 0, width: 12, height: 12)
        clearButton.contentMode = .scaleAspectFit
        clearButton.addTarget(self, action: #selector(self.clear(sender:) ), for: .touchUpInside)
        txt_Search.rightView = clearButton
        clearButton.alpha = 0.7
        txt_Search.rightViewMode = .whileEditing
    }
    func searchAds(){
        if self.viewType == .Buy{
           
           self.get_SearchAdsList(isToSearch: true)
       }
       else if self.viewType == .InterestGroup{
           self.viewType = .InterestGroup
           self.getGroupAdsList(isToSearch: true)
       }
       else if self.viewType == .Favourites{
           
           self.getMyLikedAdsList()
       }
       else if self.viewType == .Profile{
           
           self.getMyAdsList()
       }
        
        else if self.viewType == .sell || self.viewType == .sellToInterestGroup{
            self.viewType = .Buy
            self.selectedCategoryIndex = 1
            DispatchQueue.main.async {
                self.collection_Categories.reloadData()
                self.tableView.reloadData()
                self.get_SearchAdsList(isToSearch: true)
            }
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
    @objc func done(){
        self.txtViewDescription.resignFirstResponder()
        self.view.endEditing(true)
       
       
    }
    func clearTexts(){
        self.txt_ListingTitle.text = ""
        self.txt_Price.text = ""
        self.txt_Condition.text = ""
        self.txtViewDescription.text = placeholder_Description
        arr_Images.removeAll()
    
    let count = arr_Images.count < 10 ? arr_Images.count + 1 : arr_Images.count
    let ht_Menu = (Int(count/3) + (Int(count%3) > 0 ? 1  : 0) ) * 82
    ht_images.constant = CGFloat(ht_Menu + 10)
    DispatchQueue.main.async {
        self.collection_Images.reloadData()
        self.tableView.reloadData()
        let cellWidth1 = (kScreenSize.width - 80)/CGFloat(3.0)
        let x = ((kScreenSize.width - 60) / 2) - (cellWidth1/2)
        self.collection_Images.contentOffset = CGPoint(x: -x, y: 0)
        self.collection_Categories.contentOffset = CGPoint(x: -30, y: 0)
    }
        
    }
     func downloadImage(from url: URL, imgView: UIImageView) {
       // print("Download Started")
        getData(from: url) { data, response, error in
            guard let data = data, error == nil else { return }
            print(response?.suggestedFilename ?? url.lastPathComponent)
           // print("Download Finished")
            // always update the UI from the main thread
            DispatchQueue.main.async() { [weak self] in
                imgView.image = UIImage(data: data)
            }
        }
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let rowHt = super.tableView(tableView, heightForRowAt: indexPath)
        if indexPath.row == 1
        {
            return viewType == .ShowSuccessList  ? 0 : rowHt
        }
        else if indexPath.row == 2{
            return viewType == .sell || viewType == .sellToInterestGroup ?  ht_images.constant + 605 : 0
        }
        else  if indexPath.row == 3{
            return viewType == .ShowSuccessList  ? rowHt : 0
        }
        else if indexPath.row == 4{
            
          
          
            
            
            return CGFloat(viewType == .Profile ? rowHt : 0)
        }
        else if indexPath.row == 5{
            return viewType == .InterestGroup ? rowHt : 0
        }
        else if indexPath.row == 6{
            
            let count = self.viewType == .Profile ? arr_MyAdList.count :
            self.viewType == .InterestGroup ? arr_GroupAdList.count :
            self.viewType == .Favourites ? arr_LikedAdList.count :
            arr_AdList.count
            //viewType == .Profile ? arr_MyAdList.count : arr_AdList.count
            let rowCount = (Int(count/2) + (Int(count%2) > 0 ? 1  : 0) )
            let cellHt = self.viewType == .Profile ? 260 : 275
            let htRow = rowCount * cellHt
          
            
            return CGFloat(viewType == .Profile || viewType == .Favourites || viewType == .InterestGroup || viewType == .Buy ? htRow : 0)
        }
        return super.tableView(tableView, heightForRowAt: indexPath)
   }
    func checkTerms(){
        let isTermsAccepted =  UserDefaults.standard.value(forKey: KMarketPlace_TermsShown) as? Bool ?? false
        if isTermsAccepted == false{
            self.showTermsView(text: termsText)
        }
    }
    @objc func clear(sender : AnyObject) {
        self.txt_Search.text = ""
        if self.viewType == .Buy{
           
           self.get_SearchAdsList(isToSearch: false)
       }
       else if self.viewType == .InterestGroup{
          
           self.getGroupAdsList(isToSearch: false)
       }
       else if self.viewType == .Favourites{
           
           self.getMyLikedAdsList()
       }
       else if self.viewType == .Profile{
           
           self.getMyAdsList()
       }
        //sendActions(for: .editingChanged)
    }
    //MARK: ******  PARSING *********
    func getTermsText(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        

        ApiService.get_TermsText(parameters: ["user_id": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? TermsTextBase){
                   
                    
                     if response.response == 1 {
                         if response.data != nil{
                             self.termsText = response.data.terms_and_condition
                             self.checkTerms()
                         }
                         else{
                             
                         }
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
    
    //MARK: SUBMIT AD
    func submitAd(){
        
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        
       
        
        
        let params = NSMutableDictionary()
        params.setValue("\(userId)", forKey: "user_id")
        if self.viewType == .sell{
            self.lbl_SuccessMsg.text = "You've successfully listed your item!"
            self.lbl_lSuccessDesc.text = "Congrats! Your item has been listed on our market place!"
            params.setValue("2", forKey: "type")
            let condition = self.arr_AdConditions.first(where:{ $0.type == "\(txt_Condition.text!)"})
            if condition != nil{
                params.setValue("\(condition!.id)", forKey: "item_condition")
            }
        }
        else{
            self.lbl_SuccessMsg.text = "You've successfully listed in Interest Group"
            self.lbl_lSuccessDesc.text = "Congrats! Your item has been listed on our interest group!"
            params.setValue("1", forKey: "type")
            params.setValue(txt_Condition.text, forKey: "members_count")
            
        }
        params.setValue(txt_ListingTitle.text!, forKey: "title")
        params.setValue(txtViewDescription.text!, forKey: "notes")
        params.setValue(txt_Price.text!, forKey: "price")
       
        var arrData = [[String:Any]]()
        for (indx,img) in self.arr_Images.enumerated(){
            arrData.append(["name": "upload_\(indx + 1)", "image":img.jpegData(compressionQuality: 0.5)! as NSData as Data])
        }
    

        ApiService.mp_SubmitAd(files:arrData, parameters: params as! [String : Any], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdSubmitBase){
                   
                    
                     if response.response == 1 {
                        
                         self.viewType = .ShowSuccessList
                         DispatchQueue.main.async {
                             
                             self.tableView.reloadData()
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
    //MARK: GET MY ADS
    func getMyAdsList(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.get_MyAdsList(parameters: ["user_id": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? MyAdsListBase){
                   
                    
                     if response.response == 1 {
                        
                            
                                 self.arr_MyAdList = response.result
                         
                         
                         
                         DispatchQueue.main.async {
                             self.collection_Listing.reloadData()
                             self.tableView.reloadData()
                         }
                                 
                             
                        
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
    
    //MARK: GET / SEARCH ADS
    func get_SearchAdsList(isToSearch: Bool){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        let params = isToSearch ? ["user_id": userId, "search_key": txt_Search.text!] : ["user_id": userId]
        ApiService.get_AdsList(parameters: params, completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? MyAdsListBase){
                   
                    
                     if response.response == 1 {
                        // self.arr_AdList = response.result
                         let arr   = response.result
                         self.arr_AdList = response.result.filter { $0.userdata != nil
                         }
                         self.arr_AdList = self.arr_AdList.filter { $0.userdata.id != userId
                         }
                                
                         
                         DispatchQueue.main.async {
                             self.collection_Listing.reloadData()
                             self.tableView.reloadData()
                         }
                                 
                             
                        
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
    
    //MARK: GET MY FAVORITE ADS
    func getMyLikedAdsList(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.get_MyLikedAdsList(parameters: ["user_id": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? MyAdsListBase){
                   
                    
                     if response.response == 1 {
                        
                            
                                // self.arr_LikedAdList = response.result
                         let arr   = response.result
                         self.arr_LikedAdList = response.result.filter { $0.userdata != nil
                         }
                         
//                         self.arr_LikedAdList = response.result.filter { $0.userdata.id != userId
//                         }
                         DispatchQueue.main.async {
                             self.collection_Listing.reloadData()
                             self.tableView.reloadData()
                         }
                                 
                             
                        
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
    //MARK: GET INTEREST GROUP ADS
    func getGroupAdsList(isToSearch: Bool){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let params = isToSearch ? ["user_id": userId, "search_key": txt_Search.text!] : ["user_id": userId]
        ApiService.get_InterestGroupAdsList(parameters: params, completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? MyAdsListBase){
                   
                    
                     if response.response == 1 {
                        
                            
                          //  self.arr_GroupAdList = response.result
//                         self.arr_GroupAdList = response.result.filter { $0.userdata.id != userId
//                         }
                         let arr   = response.result
                         self.arr_GroupAdList = response.result.filter { $0.userdata != nil
                         }
                         self.arr_GroupAdList = self.arr_GroupAdList.filter { $0.userdata.id != userId
                                                 }
                         DispatchQueue.main.async {
                             self.collection_Listing.reloadData()
                             self.tableView.reloadData()
                         }
                                 
                             
                        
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
    
    //MARK: DELETE MY AD
    func deleteAd(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.delete_MyAd(parameters: ["user_id": userId, "id": "\( self.selectedAdId)"], completion: { status, result, error in
           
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

        ApiService.report_Ad(parameters: ["user_id": userId, "ref_id": "\( self.selectedAdId)","remark": remark], completion: { status, result, error in
           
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

        ApiService.block_AdUser(parameters: ["user_id": userId, "block_user_id": "\( self.selectedAdUserId)", "remark": "spam"], completion: { status, result, error in
           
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
    
    //MARK: TOGGLE LIKE STATUS
    func toggleAdLikeStatus(isToLike: Bool){
      //  ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.toggle_AdLikeStatus(isToLike: isToLike, parameters: ["user_id": userId, "ref_id": "\( self.selectedAdId)"], completion: { status, result, error in
           
        //    ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if self.viewType == .Favourites{
                        
                        self.getMyLikedAdsList()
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
    func acceptTerms(){
        UserDefaults.standard.setValue(true, forKey: KMarketPlace_TermsShown)
        self.termsview.removeFromSuperview()
    }
    //MARK: BUTTON ACTIONS
    
    @IBAction func actionViewBlockedList(_ sender:UIButton) {
        
        let dropDown = DropDown()
        dropDown.anchorView = sender // UIView or UIBarButtonItem
        dropDown.dataSource = ["Blocked List"]
        
        dropDown.cellNib = UINib(nibName: "MyCell", bundle: nil)

        dropDown.customCellConfiguration = { (index: Index, item: String, cell: DropDownCell) -> Void in
           guard let cell = cell as? MyCell else { return }

           
           // Setup your custom UI components
           cell.logoImageView.image = UIImage(named: "list")
        }
        
        
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            let blockedTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "BlockedListTableViewController") as! BlockedListTableViewController
            blockedTVC.isFromChatterBox = false
            self.navigationController?.pushViewController(blockedTVC, animated: true)
           
            
        }
        
        
      
      
    }
    @IBAction func actionListItem(_ sender:UIButton) {
        let isTermsAccepted =  UserDefaults.standard.value(forKey: KMarketPlace_TermsShown) as? Bool ?? false
        if isTermsAccepted == false{
            self.showTermsView(text: termsText)
        }
        else{
            if txt_ListingTitle.text == ""{
                self.displayErrorAlert(alertStr: "Please enter the listing title", title: "")
            }
            else if txt_Condition.text == ""{
                let msg = self.viewType == .sell ? "Please select the condition" : "Please enter the number of people"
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
    }
    @IBAction func actionCondition(_ sender:UIButton) {
        let dropDown_Unit = DropDown()
        dropDown_Unit.anchorView = sender // UIView or UIBarButtonItem
        if self.viewType == .sell{
            dropDown_Unit.dataSource = arr_AdConditions.map { $0.type }
        }
        else{
            
        }
        dropDown_Unit.show()
        dropDown_Unit.selectionAction = { [unowned self] (index: Int, item: String) in
            txt_Condition.text = item
           
        }
    }
    @IBAction func actionHome(_ sender:UIButton) {
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func actionFavorites(_ sender:UIButton) {
        self.viewType = .Favourites
        selectedCategoryIndex = 3
        self.getMyLikedAdsList()
        DispatchQueue.main.async {
            self.collection_Categories.reloadData()
            self.tableView.reloadData()
        }
    }
    @IBAction func actionChats(_ sender:UIButton) {
        let chatTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPChatSummaryTableViewController") as! MPChatSummaryTableViewController
        self.navigationController?.pushViewController(chatTVC, animated: true)
        
    }
    
    @IBAction func actionList(_ sender:UIButton) {
        self.viewType = .Profile
        selectedCategoryIndex = 4
        
        DispatchQueue.main.async {
            self.collection_Categories.reloadData()
            self.getMyAdsList()
            self.tableView.reloadData()
        }
    }
    @IBAction func actionAddNewInterestGroup(_ sender:UIButton) {
        clearTexts()
        btnSubmit.setTitle("Submit", for: .normal)
        self.viewType = .sellToInterestGroup
        
       // self.checkTerms()
        self.lbl_ConditionTitle.text = "Number of People"
        self.txt_Condition.placeholder = "Enter number"
        self.btn_Condition.isHidden = true
        self.imgArrow_Condition.isHidden = true
        DispatchQueue.main.async {
            self.collection_Categories.reloadData()
            self.tableView.reloadData()
        }
    }
    @IBAction func actionAddNewItem(_ sender:UIButton) {
        clearTexts()
        btnSubmit.setTitle("Submit", for: .normal)
        self.viewType = .sell
      //  self.checkTerms()
        self.selectedCategoryIndex = 0
        self.lbl_ConditionTitle.text = "Condition"
        self.txt_Condition.placeholder = "Please select"
        self.btn_Condition.isHidden = false
        self.imgArrow_Condition.isHidden = false
        
        
        DispatchQueue.main.async {
            self.collection_Categories.reloadData()
            self.tableView.reloadData()
        }
        
    }
    //MARK: Show Terms Dialog
    func showTermsView(text: String){
        self.termsview.delegate = self
       self.termsview.showInView( self.view_Background, title: text)
    }
    //MARK: REPORT AD ALERT
    func showReportAdAlert(deleteIndx: Int){
        let item = self.viewType == .Profile ? arr_MyAdList[deleteIndx] :
        self.viewType == .Buy ? arr_AdList[deleteIndx] :
        self.viewType == .Favourites ? arr_LikedAdList[deleteIndx] :
         arr_GroupAdList[deleteIndx]
        
        self.selectedAdId = item.id
        self.reportview.delegate = self
        self.reportview.showInView( self.view_Background, title: "Are you sure you want to report this listing?", remtitle: "Remarks")
    }
    //MARK: DELETE AD ALERT
    func showDeleteAdAlert(deleteIndx: Int){
        
        let item = self.viewType == .Profile ? arr_MyAdList[deleteIndx] :
        self.viewType == .Buy ? arr_AdList[deleteIndx] :
        self.viewType == .Favourites ? arr_LikedAdList[deleteIndx] :
         arr_GroupAdList[deleteIndx]
        
        self.selectedAdId = item.id
        
        self.isToDeleteAd = true
        alertView.delegate = self
        let msg = IS_IPAD ? "Are you sure you want to delete this listing?" : "Are you sure you want to\n delete this listing?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
        
    }
    //MARK: BLOCK AD USER ALERT
    func showBlockAdUserAlert(deleteIndx: Int){
        self.isToBlockUser = true
       
        let item = self.viewType == .Profile ? arr_MyAdList[deleteIndx] :
        self.viewType == .Buy ? arr_AdList[deleteIndx] :
        self.viewType == .Favourites ? arr_LikedAdList[deleteIndx] :
         arr_GroupAdList[deleteIndx]
        let msg = IS_IPAD ? "Are you sure you want to block the user who posted this listing?" : "Are you sure you want to\n block the user who posted this listing?"
        self.selectedAdId = item.id
        self.selectedAdUserId = item.userdata.id
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    //MARK: MENU ACTIONS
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
      //      UserDefaults.standard.removeObject(forKey: "AccessToken")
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

extension MarketPlaceTableViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
   func numberOfSections(in collectionView: UICollectionView) -> Int {
       return 1
   }
   func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       let listCount = self.viewType == .Profile ? arr_MyAdList.count :
       self.viewType == .InterestGroup ? arr_GroupAdList.count :
       self.viewType == .Favourites ? arr_LikedAdList.count :
       arr_AdList.count
       return collectionView == collection_Categories ? arr_Categories.count :
       collectionView == collection_Listing ? listCount :
       arr_Images.count < 10 ? arr_Images.count + 1 : arr_Images.count
   }
   func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       if collectionView == collection_Categories{
           
           
           
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "categoryCell", for: indexPath) as! ChatterBoxCategoryCollectionViewCell
           let category = arr_Categories[indexPath.row]
           cell.btn_Category.setTitle(category, for: .normal)
           cell.btn_Category.tag = indexPath.row
           cell.btn_Category.addTarget(self, action: #selector(self.actionSelectCategory(_:)), for: .touchUpInside)
          
        //   cell.btn_Category.layer.borderWidth = 1.0
           cell.btn_Category.layer.masksToBounds = true
           cell.btn_Category.layer.cornerRadius = 8
         //  cell.btn_Category.layer.borderColor = themeColor.cgColor
           if indexPath.item == selectedCategoryIndex{
               cell.btn_Category.setTitleColor(.white, for: .normal)
               cell.btn_Category.backgroundColor = themeColor
           }
           else{
               cell.btn_Category.setTitleColor(themeColor, for: .normal)
               cell.btn_Category.backgroundColor = .white
           }
           
           return cell
       }
       else if collectionView == collection_Listing{
           
           let identifier = self.viewType == .Profile ? "MP_ProfileCell" : "MP_itemCell"
           
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! MarketPlaceItemCollectionViewCell
          
           if cell.img_User != nil{
               cell.img_User.addborder(radius: 10.0)
           }
           cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
           cell.view_Outer.layer.cornerRadius = 12.0
           cell.view_Outer.layer.masksToBounds = true
          
           
           cell.btn_More.tag = indexPath.row
           cell.btn_More.addTarget(self, action: #selector(self.actionMore_Ad(_:)), for: .touchUpInside)
           
           if   self.viewType != .Profile{
               cell.btn_Favorite.tag = indexPath.row
               cell.btn_Favorite.addTarget(self, action: #selector(self.actionToggleLikeStatus(_:)), for: .touchUpInside)
           }
           
           cell.view_Outer.tag = indexPath.item
           let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
           cell.view_Outer.addGestureRecognizer(tap)

           
           if self.viewType == .Profile{
               let item = arr_MyAdList[indexPath.item]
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
           else if self.viewType == .Buy{
               let item = arr_AdList[indexPath.item]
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
           else if self.viewType == .Favourites{
               let item = arr_LikedAdList[indexPath.item]
               cell.lbl_ItemName.text = item.title
               cell.lbl_ItemPrice.text = item.price
               if item.condition_info != nil{
                   cell.lbl_ItemCondition.text = item.condition_info.type
               }
               if item.userdata != nil{
                   cell.lbl_UserName.text = item.userdata.first_name
                   if let url = URL(string: "\(kImageFilePath)/" + item.userdata.profile_picture) {
                       cell.img_User.af_setImage(withURL: url)
                       
                   }
               }
               if item.condition_info == nil{
                   cell.view_Info.isHidden = false
                   cell.lbl_Info.text = "\(item.registered_count) out of \(item.members_count ?? 0) confirmed"
               }
               else{
                   cell.view_Info.isHidden = true
               }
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
           else if self.viewType == .InterestGroup{
               let item = arr_GroupAdList[indexPath.item]
               cell.lbl_ItemName.text = item.title
               cell.lbl_ItemPrice.text = item.price
           //    cell.lbl_ItemCondition.text = item.condition_info.type
               if item.userdata != nil{
                   cell.lbl_UserName.text = item.userdata.first_name
                   if let url = URL(string: "\(kImageFilePath)/" + item.userdata.profile_picture) {
                       cell.img_User.af_setImage(withURL: url)
                       
                   }
               }
               if item.condition_info == nil{
                   cell.view_Info.isHidden = false
                   cell.lbl_Info.text = "\(item.registered_count) out of \(item.members_count!) confirmed"
               }
               else{
                   cell.view_Info.isHidden = true
               }
               if item.images.count > 0{
                   let img = item.images[0].upload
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
   }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        let indx = (sender! as UITapGestureRecognizer).view!.tag
        let item = self.viewType == .Profile ? arr_MyAdList[indx] :
        self.viewType == .Buy ? arr_AdList[indx] :
        self.viewType == .Favourites ? arr_LikedAdList[indx] :
         arr_GroupAdList[indx]
            let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPAdDetailsTableViewController") as! MPAdDetailsTableViewController
            infoVC.ad = item
        infoVC.adType = self.viewType
           self.navigationController?.pushViewController(infoVC, animated: true)
            

        
    }
    
    @IBAction func actionToggleLikeStatus(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
        let item = self.viewType == .Profile ? arr_MyAdList[sender.tag] :
        self.viewType == .Buy ? arr_AdList[sender.tag] :
        self.viewType == .Favourites ? arr_LikedAdList[sender.tag] :
         arr_GroupAdList[sender.tag]
        self.selectedAdId = item.id
        
        let istolike = item.like_status == 0 ? true : false
        self.toggleAdLikeStatus(isToLike: istolike)
        
    }
    @IBAction func actionMore_Ad(_ sender: UIButton){
        var arr_Options = [String]()
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let item = self.viewType == .Profile ? arr_MyAdList[sender.tag] :
        self.viewType == .Buy ? arr_AdList[sender.tag] :
        self.viewType == .Favourites ? arr_LikedAdList[sender.tag] :
         arr_GroupAdList[sender.tag]
        if item.userdata != nil{
        if item.userdata.id == userId{
             arr_Options = ["Delete"]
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
                    self.showReportAdAlert(deleteIndx: sender.tag)
                }
                else if item == "Delete"{
                    self.showDeleteAdAlert(deleteIndx: sender.tag)
                    //   self.actionAssignDevices(sender)
                }
                else if item == "Block this user"{
                    self.showBlockAdUserAlert(deleteIndx: sender.tag)
                }
            }
        }
        }
    @IBAction func actionSelectCategory(_ sender: UIButton){
        clearTexts()
        txt_Search.text = ""
        selectedCategoryIndex = sender.tag
        self.collection_Categories.reloadData()
        if selectedCategoryIndex == 0{
            btnSubmit.setTitle("Submit", for: .normal)
            self.viewType = .sell
            self.lbl_ConditionTitle.text = "Condition"
            self.txt_Condition.placeholder = "Please select"
            self.btn_Condition.isHidden = false
            self.imgArrow_Condition.isHidden = false
          //  self.checkTerms()
        }
        else if selectedCategoryIndex == 1{
            self.viewType = .Buy
            self.get_SearchAdsList(isToSearch: false)
        }
        else if selectedCategoryIndex == 2{
            self.viewType = .InterestGroup
            self.getGroupAdsList(isToSearch: false)
        }
        else if selectedCategoryIndex == 3{
            self.viewType = .Favourites
            self.getMyLikedAdsList()
        }
        else if selectedCategoryIndex == 4{
            self.viewType = .Profile
            self.getMyAdsList()
        }
        DispatchQueue.main.async {
            self.collection_Listing.reloadData()
            self.tableView.reloadData()
        }
    }
    @IBAction func actionRemoveImage(_ sender: UIButton){
        if sender.tag < arr_Images.count{
            arr_Images.remove(at: sender.tag)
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
       
        
        
        self.view.endEditing(true)
        self.selectedPickerIndex = sender.tag
        DispatchQueue.main.async {
            self.alertView_upload.delegate = self
            self.alertView_upload.showInView(self.view_Background)
        }
        
       /*
        self.view.endEditing(true)
        self.selectedPickerIndex = sender.tag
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
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == collection_Categories{
            let category = arr_Categories[indexPath.item]
            
            let font = UIFont(name: "Helvetica-Bold", size: 16)
            let fontAttributes = [NSAttributedString.Key.font: font]
            let text = category
            let size = (text as NSString).size(withAttributes: fontAttributes as [NSAttributedString.Key : Any])
            let cellsize = CGSize(width: size.width + 40, height: 55)
            
            return cellsize
        }
        else  if collectionView == collection_Listing{
            let cellWidth = (kScreenSize.width - 35)/CGFloat(2.0)
            let cellHt = 255//self.viewType == .Profile ? 255 : 266
            let size = CGSize(width: CGFloat(cellWidth), height: CGFloat(cellHt))
            return size
            
        }
        else{
            let cellWidth1 = (kScreenSize.width - 80)/CGFloat(3.0)

            // let size1 = CGSize(width:
                           //     layout3.itemSize = size
            let size = CGSize(width: cellWidth1, height: 82)
            return size
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        if collectionView == collection_Images{
            
        }
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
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
extension MarketPlaceTableViewController: PopUpMenuDelegate{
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
extension MarketPlaceTableViewController: MenuViewDelegate{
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
extension MarketPlaceTableViewController: AlertViewDelegate{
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
    }
    
    
}
extension MarketPlaceTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
    
     if self.viewType == .Buy{
        
        self.get_SearchAdsList(isToSearch: false)
    }
    else if self.viewType == .InterestGroup{
        self.viewType = .InterestGroup
        self.getGroupAdsList(isToSearch: false)
    }
    else if self.viewType == .Favourites{
        
        self.getMyLikedAdsList()
    }
    else if self.viewType == .Profile{
        
        self.getMyAdsList()
    }
}


}
extension  MarketPlaceTableViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage

        
        if selectedPickerIndex < arr_Images.count{

          //  arr_Images.insert(choosenImage, at: selectedPickerIndex)
            arr_Images[selectedPickerIndex] = choosenImage
          // print(self.arr_Images)
        }
        else{
            arr_Images.append(choosenImage)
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
extension MarketPlaceTableViewController: UITextViewDelegate{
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
extension MarketPlaceTableViewController: ReportViewDelegate{
    func onYesClicked(remark: String) {
        
            self.reportview.removeFromSuperview()
        self.reportAd(remark:remark)
    }
    func onReportBackClicked(){

    }
    
}
extension MarketPlaceTableViewController: UITextFieldDelegate{
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if txt_Search.isFirstResponder{
            searchAds()
        }
        textField.resignFirstResponder()
        return true
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == txt_Search{
            print("----\(textField.text)")
            print(string)
            let textFieldRange = NSRange(location: 0, length: textField.text?.count ?? 0)
                if NSEqualRanges(range, textFieldRange) && string.count == 0 {
                    // Do whatever you want when text field is empty.
               
                if self.viewType == .Buy{
                   
                   self.get_SearchAdsList(isToSearch: false)
               }
               else if self.viewType == .InterestGroup{
                  
                   self.getGroupAdsList(isToSearch: false)
               }
               else if self.viewType == .Favourites{
                   
                   self.getMyLikedAdsList()
               }
               else if self.viewType == .Profile{
                   
                   self.getMyAdsList()
               }
            }
        }
        return true
    }

}
extension MarketPlaceTableViewController: TermsViewDelegate{
    func onSubmitClicked(isChecked: Bool){
        if isChecked == true{
            self.acceptTerms()
        }
        else{
            self.displayErrorAlert(alertStr: "Please accept the terms and conditions to continue", title: "")
        }
    }
}
extension Date {
    /// Returns the amount of years from another date
    func years(from date: Date) -> Int {
        return Calendar.current.dateComponents([.year], from: date, to: self).year ?? 0
    }
    /// Returns the amount of months from another date
    func months(from date: Date) -> Int {
        return Calendar.current.dateComponents([.month], from: date, to: self).month ?? 0
    }
    /// Returns the amount of weeks from another date
    func weeks(from date: Date) -> Int {
        return Calendar.current.dateComponents([.weekOfMonth], from: date, to: self).weekOfMonth ?? 0
    }
    /// Returns the amount of days from another date
    func days(from date: Date) -> Int {
        return Calendar.current.dateComponents([.day], from: date, to: self).day ?? 0
    }
    /// Returns the amount of hours from another date
    func hours(from date: Date) -> Int {
        return Calendar.current.dateComponents([.hour], from: date, to: self).hour ?? 0
    }
    /// Returns the amount of minutes from another date
    func minutes(from date: Date) -> Int {
        return Calendar.current.dateComponents([.minute], from: date, to: self).minute ?? 0
    }
    /// Returns the amount of seconds from another date
    func seconds(from date: Date) -> Int {
        return Calendar.current.dateComponents([.second], from: date, to: self).second ?? 0
    }
    /// Returns the a custom time interval description from another date
        func offset(from date: Date) -> String {
            if years(from: date)   > 0 { return years(from: date) == 1 ? "\(years(from: date)) year" :   "\(years(from: date)) years" }
            if months(from: date)  > 0 { return months(from: date) == 1 ? "\(months(from: date)) month" : "\(months(from: date)) months"  }
            if weeks(from: date)   > 0 { return weeks(from: date) == 1 ? "\(weeks(from: date)) week" : "\(weeks(from: date)) weeks"   }
            if days(from: date)    > 0 { return days(from: date) == 1 ? "\(days(from: date)) day" : "\(days(from: date)) days"     }
            if hours(from: date)   > 0 { return hours(from: date) == 1 ? "\(hours(from: date)) hour"  : "\(hours(from: date)) hours" }
            if minutes(from: date) > 0 { return minutes(from: date) == 1 ? "\(minutes(from: date)) minute" : "\(minutes(from: date)) minutes" }
            if seconds(from: date) > 0 { return  seconds(from: date) == 1 ? "\(seconds(from: date)) second" : "\(seconds(from: date)) seconds" }
            return ""
        }
    }

extension UITextField {
    func modifyClearButtonWithImage(image : UIImage) {
        let clearButton = UIButton(type: .custom)
        clearButton.setImage(image, for: .normal)
        clearButton.frame = CGRect(x: 0, y: 0, width: 12, height: 12)
        clearButton.contentMode = .scaleAspectFit
        clearButton.addTarget(self, action: #selector(MarketPlaceTableViewController.clear(sender:) ), for: .touchUpInside)
        self.rightView = clearButton
        clearButton.alpha = 0.7
        self.rightViewMode = .whileEditing
    }

  
}
extension MarketPlaceTableViewController: UploadOptionsViewDelegate{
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
