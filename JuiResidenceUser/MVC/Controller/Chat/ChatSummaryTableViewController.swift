//
//  ChatSummaryTableViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 06/09/23.
//

import UIKit
import DropDown
import GrowingTextView

enum ChatType{
    case all
    case live
    case marketplace
    case chatterbox
}
enum DeleteType{
    case post
    case comment
    case user
}

class ChatSummaryTableViewController: NewBaseTableViewController {
    
    
    let menu: MenuView = MenuView.getInstance
   let popUpMenu: PopUpMenuView = PopUpMenuView.getInstance
  
      
     //Outlets
    
    @IBOutlet var segmentControl : WMSegment!
    var deleteType: DeleteType!
    var isToBlockUser = false
    let reportview: ReportView = ReportView.getInstance
    let termsview: TermsView = TermsView.getInstance
    let alertView: AlertView = AlertView.getInstance
    let alertView_message: MessageAlertView = MessageAlertView.getInstance
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
    @IBOutlet weak var imgView_Logo: UIImageView!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_UserRole: UILabel!
    @IBOutlet weak var view_SwitchProperty: UIView!
    @IBOutlet weak var lbl_SwitchProperty: UILabel!
    @IBOutlet weak var ht_SwitchView: NSLayoutConstraint!
    @IBOutlet weak var ht_PostView: NSLayoutConstraint!
    @IBOutlet weak var inputToolbar: UIView!
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var textView: GrowingTextView!
    @IBOutlet weak var textViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var btn_Category: UIButton!
    var report_remarks = ""
    var ref_id : String!
    var imagePicker = UIImagePickerController()
    var chosenImage = UIImage()
    @IBOutlet weak var table_TopSpace: NSLayoutConstraint!
    @IBOutlet var arrViews_MarketPlace: [UIView]!
    @IBOutlet weak var width_BtnCategory: NSLayoutConstraint!
    
    @IBOutlet weak var collection_TopSpace: NSLayoutConstraint!
    @IBOutlet var arrViews_ChatterBox: [UIView]!
    
    @IBOutlet weak var lbl_PostUserName: UILabel!
    @IBOutlet weak var lbl_PostUserImage: UIImageView!
    @IBOutlet weak var lbl_PostTime: UILabel!
    @IBOutlet weak var lbl_PostTitle: UILabel!
    @IBOutlet weak var lbl_PostMessage: UILabel!
    @IBOutlet weak var lbl_PostUpload: UIImageView!
    @IBOutlet weak var table_Comments: UITableView!
    
    
    
     @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var table_MarketPlace: UITableView!
    @IBOutlet weak var collection_ChatterBox: UICollectionView!
    @IBOutlet weak var collection_Categories: UICollectionView!
     @IBOutlet weak var imgView_Profile: UIImageView!
    @IBOutlet weak var view_Footer: UIView!
    @IBOutlet weak var view_FooterComment: UIView!
    
    
    @IBOutlet weak var txt_PostTitle: UITextField!
    @IBOutlet weak var txt_PostCategory: UITextField!
    @IBOutlet weak var txtView_PostCaption: UITextView!
    @IBOutlet weak var imgView_PostAttachment: UIImageView!
    @IBOutlet var arr_TextFields: [UITextField]!
    var isToCreatePost = false
   var createPostCategoryId = 0
    var isPopUpShown = false
    var isToShowDetail = false
    var selectedCategoryIndex = -1
    var selectedPostId = 0
    var selectedCommentId = 0
    var selectedUserId = 0
    var array_Chatterbox = [ChatterboxData]()
    var array_ChatterCategories = [ChatterboxCategory]()
    var showChatDetails = false
    var chatterboxdata: ChatterboxData!
    var chatterBoxIndex = 0
     var unitsData = [String: String]()
    var dataSource = DataSource_MarketPlace()
    var dataSource_comment = DataSource_Comment()
    var chattype: ChatType = .all
     override func viewDidLoad() {
         super.viewDidLoad()
         self.chattype = .chatterbox
         for vw in self.arrViews_MarketPlace{
             vw.isHidden = true
         }
         DispatchQueue.main.async{
             self.getTermsStatus()
           //  self.getChatterboxList()
         }
         
//         DispatchQueue.main.async{
//             self.getChatterboxCategories()
//            // self.getChatterboxList()
//         }
         
         textView.backgroundColor = .white
         table_MarketPlace.dataSource = dataSource
         table_MarketPlace.delegate = dataSource
         dataSource.parentVc = self
         collection_Categories.backgroundColor = .clear
         table_Comments.dataSource = dataSource_comment
         table_Comments.delegate = dataSource_comment
         dataSource_comment.parentVc = self
         
         table_Comments.backgroundColor = .clear
        // table_MarketPlace.backgroundColor = UIColor.white
       let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
       let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
        self.lbl_UserName.text = "\(fname) \(lname)"
                       let roleNameuser =  UserInfoModalBase.currentUser?.data.role?.name ?? ""
                       self.lbl_UserRole.text = roleNameuser
     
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
         viewBg.layer.cornerRadius = 25.0
         //viewBg.layer.masksToBounds = true
         viewBg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
         view_Background.layer.cornerRadius = 25.0
         view_Background.layer.masksToBounds = true
    //
         segmentControl.onValueChanged = { index in
             self.showChatDetails = false
             self.isToCreatePost = false
             self.view_FooterComment.removeFromSuperview()
             if index == 0{
                 self.chattype = .all
                 for vw in self.arrViews_MarketPlace{
                     vw.isHidden = false
                 }
                 DispatchQueue.main.async{
                     self.getChatterboxList()
                 }
             }
             else if index == 1{
                 self.chattype = .marketplace
                 for vw in self.arrViews_MarketPlace{
                     vw.isHidden = true
                 }
                
             }
             else if index == 2{
                 self.chattype = .live
             }
             else if index == 3{
                 self.chattype = .chatterbox
                 
                 for vw in self.arrViews_MarketPlace{
                     vw.isHidden = true
                 }
                 DispatchQueue.main.async{
                     self.getChatterboxList()
                 }
             }
             DispatchQueue.main.async{
                
                 self.tableView.reloadData()
                 self.table_MarketPlace.reloadData()
             }
         }
         setUpCollectionLayout()
         self.getChatterboxList()
         // *** Customize GrowingTextView ***
         textView.layer.cornerRadius = 8.0

         // *** Listen to keyboard show / hide ***
         NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillChangeFrame), name: UIResponder.keyboardWillChangeFrameNotification, object: nil)

         // *** Hide keyboard when tapping outside ***
         let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tapGestureHandler))
         view.addGestureRecognizer(tapGesture)

         let toolbar = UIToolbar();
         toolbar.sizeToFit()
          
         let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
         let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
         toolbar.setItems([spaceButton,doneButton], animated: false)
         textView.inputAccessoryView = toolbar
         setupUI()
         
         if isToShowDetail == true{
             self.showChatDetails = true
             self.chatterBoxIndex = 0
             DispatchQueue.main.async {
                 self.getChatterboxDetail(Id: self.ref_id)
             }
            
         }
         
     }
    func setupUI(){
        btn_Category.layer.borderWidth = 1.0
        btn_Category.layer.masksToBounds = true
        btn_Category.layer.cornerRadius = 15
        btn_Category.layer.borderColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0).cgColor
        //themeColor.cgColor
        btn_Category.setTitleColor(themeColor, for: .normal)
        btn_Category.backgroundColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0)
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
         
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(done));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        toolbar.setItems([spaceButton,doneButton], animated: false)
        txtView_PostCaption.inputAccessoryView = toolbar
        txtView_PostCaption.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        txtView_PostCaption.text = "Please enter a caption"
        txtView_PostCaption.delegate = self
        txtView_PostCaption.textColor = placeholderColor
        
        for field in arr_TextFields{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
            field.delegate = self
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
            field.backgroundColor = field.text!.isEmpty ? UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)  : .white
        }
    }
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    @objc func done(){
        self.textView.resignFirstResponder()
        self.view.endEditing(true)
        DispatchQueue.main.async{
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 200, width: (kScreenSize.width), height: 100)
        }
        view.layoutIfNeeded()
       
    }
   func setUpCollectionLayout(){
       let layout =  UICollectionViewFlowLayout()
       layout.minimumLineSpacing = 15
       layout.minimumInteritemSpacing = 10
       layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
       let size = CGSize(width: 300, height: 150)
       layout.itemSize = size
       layout.scrollDirection = .horizontal
       collection_ChatterBox.collectionViewLayout = layout
   
       self.collection_ChatterBox.reloadData()
       
       let layout1 =  UICollectionViewFlowLayout()
      // layout1.minimumLineSpacing = 15
       layout1.minimumInteritemSpacing = 0
       layout1.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
//       let size1 = CGSize(width: 300, height: 150)
//       layout1.itemSize = size1
       layout1.scrollDirection = .horizontal
       collection_Categories.collectionViewLayout = layout1
   
       self.collection_Categories.reloadData()
       
       
   }
    @objc private func keyboardWillChangeFrame(_ notification: Notification) {
        if textView.isFirstResponder{
            if let endFrame = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
                var keyboardHeight = UIScreen.main.bounds.height - endFrame.origin.y
                if #available(iOS 11, *) {
                    if keyboardHeight > 0 {
                        keyboardHeight = keyboardHeight - view.safeAreaInsets.bottom
                    }
                }
                //  textViewBottomConstraint.constant = keyboardHeight + 8
                let toolbarht = self.navigationController?.toolbar.frame.size.height ?? 50
                let y = kScreenSize.height - keyboardHeight  - 180
                DispatchQueue.main.async{
                    self.view_FooterComment.frame = CGRect(x: 0, y: y, width: (kScreenSize.width), height: 150)
                }
                view.layoutIfNeeded()
            }
        }
    }

    @objc func tapGestureHandler() {
       // textViewBottomConstraint.constant = textViewBottomConstraint.constant + 50
        textView.resignFirstResponder()
        view.endEditing(true)
        DispatchQueue.main.async{
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 200, width: (kScreenSize.width), height: 100)
        }
        view.layoutIfNeeded()
        
    }
    override  func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
       // let vw = showChatDetails ? view_FooterComment : view_Footer
        return view_Footer
   }
    override  func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return  (self.chattype == .chatterbox && showChatDetails == false && isToCreatePost == false) ? 150 : 0

   }
     override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
         if indexPath.row == 2{
             var ht = 0
             if array_ChatterCategories.count == 0{
                 ht = 0
             }
             else{
                 if chattype == .chatterbox && showChatDetails == false && isToCreatePost == false{
                     ht = 50
                 }
                 
             }
             return CGFloat(ht)
         }
           else if indexPath.row == 3{
           var ht = 0
           if (chattype == .all ) {
               table_TopSpace.constant = 60
               ht = 60 + 300
           }
           else if chattype == .marketplace{
              
               table_TopSpace.constant = 10
               ht = 310
           }
           else if chattype == .chatterbox{
               
               table_TopSpace.constant = 10
               
               var rowHt = 0
               for obj in self.array_Chatterbox{
                   let height = obj.category_info == nil ? 180 : 230
                   rowHt = rowHt + height
               }
              
               
               
               ht = rowHt + 20
           }
           else{
               ht = 0
           }
           ht = showChatDetails == true || isToCreatePost == true ? 0 : ht
           return CGFloat(ht)
       }
         else if indexPath.row == 4{
             var ht = 0
             if (chattype == .all ) {
                 for vw in arrViews_ChatterBox{
                     vw.isHidden = false
                 }
                 ht = 250
             }
            
             else{
                 ht = 0
             }
             ht = showChatDetails == true || isToCreatePost == true ? 0 : ht
             return CGFloat(ht)
         }
         else if indexPath.row == 5{
             
             if showChatDetails == true{
                 
                 
                 var height = 0
                 if self.chatterboxdata != nil{
                     for comment in self.chatterboxdata.comments{
                         let txtheight = Int(self.heightForView(text:comment.comment, font:UIFont(name: "Helvetica", size: 13.0)!, width:kScreenSize.width - 80))
                         height = height + txtheight + 75
                     }
                     let txtheight = Int(self.heightForView(text:chatterboxdata.info.notes, font:UIFont(name: "Helvetica", size: 16.0)!, width:kScreenSize.width - 60))
                     ht_PostView.constant = CGFloat(340 + txtheight)
                     height =  height + 100 + Int(ht_PostView.constant)
                     return CGFloat(height)
                 }
                 
                 else{
                    
                     return 500
                 }
             }
             else{
                 return 0
             }
             
         }
         else if indexPath.row == 6{
             
             if isToCreatePost == true{
                 
                 return super.tableView(tableView, heightForRowAt: indexPath)
             }
             else{
                 return 0
             }
             
         }
       return super.tableView(tableView, heightForRowAt: indexPath)
    }
     override func viewWillAppear(_ animated: Bool) {
         super.viewWillAppear(animated)
         lbl_SwitchProperty.text = kCurrentUnitName
         self.showBottomMenu()
         if self.showChatDetails == true{
             DispatchQueue.main.async{
                 self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 200, width: (kScreenSize.width), height: 100)
            //     let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
                 kAppDelegate.window!.addSubview(self.view_FooterComment)
             }
            
         }
     }
     override func viewWillDisappear(_ animated: Bool) {
         super.viewWillDisappear(animated)
         DispatchQueue.main.async {
             self.view_FooterComment.removeFromSuperview()
         }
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
    func showTermsView(text: String){
        self.termsview.delegate = self
       self.termsview.showInView( self.view_Background, title: text)
    }
    func showReportPostAlert(){
        self.deleteType = .post
        self.selectedPostId = chatterboxdata.info.id
        self.reportview.delegate = self
        self.reportview.showInView( self.view_Background, title: "", remtitle: "Remarks")
    }
    func showReportPostAlert(deleteIndx: Int){
        self.deleteType = .post
        self.selectedPostId = array_Chatterbox[deleteIndx].info.id
        self.reportview.delegate = self
       self.reportview.showInView( self.view_Background, title: "", remtitle: "Remarks")
    }
    func showReportCommentAlert(deleteIndx: Int){
        self.deleteType = .comment
        self.selectedCommentId =  chatterboxdata.comments[deleteIndx].id
        self.reportview.delegate = self
       self.reportview.showInView( self.view_Background, title: "Are you sure you want to report this comment?", remtitle: "Remarks")
    }
    func showDeletePostAlert(){

        self.deleteType = .post
        self.selectedPostId = chatterboxdata.info.id
        alertView.delegate = self
        let msg = IS_IPAD ? "Are you sure you want to delete this post?" : "Are you sure you want to\n delete this post?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
      
    }
    func showDeletePostAlert(deleteIndx: Int){

        self.deleteType = .post
        self.selectedPostId = array_Chatterbox[deleteIndx].info.id
        alertView.delegate = self
        let msg = IS_IPAD ? "Are you sure you want to delete this post?": "Are you sure you want to\n delete this post?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
      
    }
    func showDeleteCommentAlert(deleteIndx: Int){

        self.deleteType = .comment
        self.selectedCommentId = chatterboxdata.comments[deleteIndx].id
        alertView.delegate = self
        let msg = IS_IPAD ? "Are you sure you want to delete this comment?" : "Are you sure you want to\n delete this comment?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    func showBlockCommentUserAlert(deleteIndx: Int){
        self.isToBlockUser = true
        self.deleteType = .user
        self.selectedUserId = chatterboxdata.comments[deleteIndx].user_id
        let msg = IS_IPAD ? "Are you sure you want to block the user who posted this comment?" : "Are you sure you want to\n block the user who posted this comment?"
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    func showBlockPostUserAlert(deleteIndx: Int){
        self.isToBlockUser = true
        self.deleteType = .user
        self.selectedUserId = array_Chatterbox[deleteIndx].userdata.id
        let msg = IS_IPAD ? "Are you sure you want to block the user who posted this comment?" : "Are you sure you want to\n block the user who posted this comment?"
        alertView.delegate = self
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    func showBlockUserAlert(){
        self.isToBlockUser = true
        self.deleteType = .user
        self.selectedUserId = chatterboxdata.userdata.id
        alertView.delegate = self
        let msg = IS_IPAD ? "Are you sure you want to block this user?" : "Are you sure you want to\n block this user?"
        alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
    }
    //MARK: ******  PARSING *********
    func getTermsStatus(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        

        ApiService.get_TermsStatus(parameters: ["user_id": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? TermsStatusBase){
                   
                    
                     if response.response == 1 {
                         if response.data != nil{
                             if response.data.status == 1{
                                 DispatchQueue.main.async {
                                     self.getChatterboxList()
                                    self.getChatterboxCategories()
                                       
                                 }
                                 
                             }
                         }
                         else{
                             DispatchQueue.main.async {
                                 self.getTermsText()
                             }
                         }
                     }
                     else{
                         DispatchQueue.main.async {
                             self.getTermsText()
                         }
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
    func getTermsText(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        

        ApiService.get_TermsText(parameters: ["user_id": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? TermsTextBase){
                   
                    
                     if response.response == 1 {
                         if response.data != nil{
                          
                             self.showTermsView(text: response.data.terms_and_condition)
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
    func acceptTerms(){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        

        ApiService.accept_Terms(parameters: ["user_id": userId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AcceptTermsBase){
                   
                    
                     if response.response == 1 {
                        
                         self.termsview.removeFromSuperview()
                                 DispatchQueue.main.async {
                                     self.getChatterboxList()
                                    self.getChatterboxCategories()
                                       
                                 }
                                 
                             
                         
                           }
                         }
                     
                     else{
                         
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
    func getChatterboxList(){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let category = selectedCategoryIndex == -1 ? "" : "\(array_ChatterCategories[selectedCategoryIndex].id)"
        //
        self.array_Chatterbox.removeAll()
        ApiService.get_Chatterboxlists(parameters: ["user_id":userId ?? "0","category": category], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ChatterboxListModalBase){
                    self.array_Chatterbox = response.data
                    if(self.array_Chatterbox.count > 0){
                        self.array_Chatterbox = self.array_Chatterbox.sorted(by: { $0.info.created_at > $1.info.created_at })
                       
                          
                        
                    }
                   // self.array_AnnouncementViewStatus = response.lists
                    self.dataSource.array_Chatterbox = self.array_Chatterbox
                
                     DispatchQueue.main.async {
                         self.isToCreatePost = false
                         self.txt_PostTitle.text = ""
                         self.txt_PostCategory.text = ""
                         self.txtView_PostCaption.text = ""
                         self.imgView_PostAttachment.image = UIImage(named: "add_img")
                         self.createPostCategoryId = 0
                      
                         let indexPath = NSIndexPath(row: 0, section: 0)
                         self.tableView.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                    
                         self.tableView.reloadData()
                         self.table_MarketPlace.reloadData()
                         self.collection_ChatterBox.reloadData()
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
   
    func getChatterboxCategories(){
        ActivityIndicatorView.show("Loading")
        
        let propertyId = UserInfoModalBase.currentUser?.data.property.id ?? 0
        
        self.array_ChatterCategories.removeAll()
        ApiService.get_ChatterboxCategories(parameters: ["property": propertyId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ChatterboxCategoryModalBase){
                    self.array_ChatterCategories = response.data
                    
                     DispatchQueue.main.async{
                        
                         self.tableView.reloadData()
                         self.collection_Categories.reloadData()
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
    func createPost(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        var data: Data!
        if self.chosenImage != nil{
            data = self.chosenImage.jpegData(compressionQuality: 0.5)! as NSData as Data
        }
        ApiService.create_ChatterboxPost(attachment: data, parameters: ["user_id": "\(userId)","category": "\(createPostCategoryId)", "subject": txt_PostTitle.text!, "notes": txtView_PostCaption.text!], completion: { status, result, error in
            
       
            ActivityIndicatorView.hiding()
            
            if status  && result != nil{
                if let response = (result as? FaceUpdateModal){
                    if response.response == 1{
                       // self.displayToastMessage("Post created")
                        self.isPopUpShown = true
                        DispatchQueue.main.async {
                            self.alertView_message.delegate = self
                            self.alertView_message.showInView(self.view_Background, title: "ResiChat Post is  successfully submitted", okTitle: "Home", cancelTitle: "View ResiChat List")
                        }
                    }
                    else{
                        self.displayErrorAlert(alertStr: "", title: response.message)
                    }
                    DispatchQueue.main.async{
                        self.isToCreatePost = false
                        self.getChatterboxList()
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
    func deletePost(){
        ActivityIndicatorView.show("Loading")
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.delete_ChatterboxPost(parameters: ["user_id": userId,"id": selectedPostId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1{
                        // self.displayToastMessage("Post deleted")
                         DispatchQueue.main.async {
                             self.isPopUpShown = true
                             self.view_FooterComment.removeFromSuperview()
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Post has been deleted", okTitle: "Home", cancelTitle: "View ResiChat List")
                         }
                     }
                     else{
                         self.displayErrorAlert(alertStr: "", title: response.message)
                     }
                     DispatchQueue.main.async{
                         if self.showChatDetails == true{
                             self.showChatDetails = false
                                 self.view_FooterComment.removeFromSuperview()
                                 self.tableView.reloadData()
                            
                         }
                         self.getChatterboxList()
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
    func deleteComment(){
        ActivityIndicatorView.show("Loading")
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.delete_ChatterboxComment(parameters: ["user_id": userId,"id": selectedCommentId], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1{
                        // self.displayToastMessage("Comment deleted")
                         DispatchQueue.main.async {
                             self.isPopUpShown = true
                             self.view_FooterComment.removeFromSuperview()
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Comment has been deleted", okTitle: "Home", cancelTitle: "View ResiChat Post")
                         }
                     }
                     else{
                         self.displayErrorAlert(alertStr: "", title: response.message)
                     }
                     DispatchQueue.main.async{
                        
                         self.getChatterboxDetail()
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
    func reportPost(){
        ActivityIndicatorView.show("Loading")
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.submit_ChatterboxReport(parameters: ["user_id": userId,"ref_id": selectedPostId,"remark": report_remarks], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1{
                        // self.displayToastMessage("Post reported")
                         self.isPopUpShown = true
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "ResiChat Post has been reported", okTitle: "Home", cancelTitle: "View ResiChat List")
                         }
                     }
                     else{
                         self.displayErrorAlert(alertStr: "", title: response.message)
                     }
                     DispatchQueue.main.async{
                         if self.showChatDetails == true{
                             self.showChatDetails = false
                                 self.view_FooterComment.removeFromSuperview()
                                 self.tableView.reloadData()
                            
                         }
                         self.getChatterboxList()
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
    func reportComment(){
        ActivityIndicatorView.show("Loading")
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.report_ChatterboxComment(parameters: ["user_id": userId,"ref_id":self.selectedPostId,"comment_id": selectedCommentId,"remark": report_remarks], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1{
                        // self.displayToastMessage("Post reported")
                         self.isPopUpShown = true
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "Comment report has been submitted", okTitle: "Home", cancelTitle: "View ResiChat Post")
                         }
                     }
                     else{
                         self.displayErrorAlert(alertStr: "", title: response.message)
                     }
                     DispatchQueue.main.async{
                        
                         self.getChatterboxDetail()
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
    func getChatterboxDetail(){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let id = array_Chatterbox[chatterBoxIndex].info.id
        //
       // self.array_Chatterbox.removeAll()
        ApiService.get_ChatterboxDetail(parameters: ["user_id":userId ?? "0","id": id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ChatterboxDetailModalBase){
                    self.chatterboxdata = response.data
                     self.dataSource_comment.chatterboxdata = response.data
                     
                     self.lbl_PostUserImage.addborder(radius: 30.0)
                     if response.data != nil{
                         let data = response.data!
                         
                         let profilePic = data.userdata.profile_picture
                         if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                             self.lbl_PostUserImage.af_setImage(
                                withURL: url1,
                                placeholderImage: UIImage(named: "avatar"),
                                filter: nil,
                                imageTransition: .crossDissolve(0.2)
                             )
                         }
                         else{
                             self.lbl_PostUserImage.image = UIImage(named: "avatar")
                         }
                         self.lbl_PostTitle.text = data.info.subject
                         self.lbl_PostUserName.text = "\(data.userdata.first_name) \(data.userdata.last_name)"
                         if data.category_info != nil{
                             self.btn_Category.setTitle(data.category_info.name, for: .normal)
                             let font = UIFont(name: "Helvetica-Bold", size: 16)
                             let fontAttributes = [NSAttributedString.Key.font: font]
                             let text = data.category_info.name
                             let size = (text as NSString).size(withAttributes: fontAttributes as [NSAttributedString.Key : Any])
                             let cellsize = CGSize(width: size.width + 20, height: 50)
                             
                             self.width_BtnCategory.constant = cellsize.width
                         }
                         else{
                             self.btn_Category.isHidden = true
                         }
                         let formatter = DateFormatter()
                         formatter.locale = Locale(identifier: "en_US_POSIX")
                         formatter.dateFormat = "dd/MM/yyyy HH:mm"
                         let date = formatter.date(from: data.info.created_at)
                         formatter.dateFormat = "dd/MM/yy hh:mm a"
                         if date != nil{
                             self.lbl_PostTime.text = formatter.string(from: date ?? Date())
                         }
                         else{
                             self.lbl_PostTime.text = "-"
                         }
                         
                         self.lbl_PostMessage.text = data.info.notes
                         
                         if data.info.upload_1 != ""{
                             let upload = data.info.upload_1
                             if let url1 = URL(string: "\(kImageFilePath)/" + upload) {
                                 self.lbl_PostUpload.af_setImage(
                                    withURL: url1,
                                    placeholderImage: UIImage(named: "loader"),
                                    filter: nil,
                                    imageTransition: .crossDissolve(0.2)
                                 )
                             }
                             else{
                                 self.lbl_PostUpload.image = UIImage(named: "loader")
                             }
                         }
                         
                     }
                     
                     
                     
                     
                     
                     
                     DispatchQueue.main.async{
                         self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 200, width: (kScreenSize.width), height: 100)
                         
                       //  self.view_FooterComment.isHidden = true
                       //  let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
                         kAppDelegate.window!.addSubview(self.view_FooterComment)
                      //   self.view.addSubview(self.view_FooterComment)
                        // self.view_FooterComment.isHidden = false
                         
                         if self.isPopUpShown == true{
                             self.view.bringSubviewToFront(self.alertView_message)
                             kAppDelegate.window!.insertSubview(self.view_FooterComment, belowSubview: self.alertView_message)
                         }
                         
                         self.table_Comments.reloadData()
                         self.tableView.reloadData()
                        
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
     
    
    func getChatterboxDetail(Id: String){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let id = Id
        //
       // self.array_Chatterbox.removeAll()
        ApiService.get_ChatterboxDetail(parameters: ["user_id":userId ?? "0","id": id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ChatterboxDetailModalBase){
                    self.chatterboxdata = response.data
                     self.dataSource_comment.chatterboxdata = response.data
                     
                     self.lbl_PostUserImage.addborder(radius: 30.0)
                     if response.data != nil{
                         let data = response.data!
                         
                         let profilePic = data.userdata.profile_picture
                         if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                             self.lbl_PostUserImage.af_setImage(
                                withURL: url1,
                                placeholderImage: UIImage(named: "avatar"),
                                filter: nil,
                                imageTransition: .crossDissolve(0.2)
                             )
                         }
                         else{
                             self.lbl_PostUserImage.image = UIImage(named: "avatar")
                         }
                         self.lbl_PostTitle.text = data.info.subject
                         self.lbl_PostUserName.text = "\(data.userdata.first_name) \(data.userdata.last_name)"
                         if data.category_info != nil{
                             self.btn_Category.setTitle(data.category_info.name, for: .normal)
                             let font = UIFont(name: "Helvetica-Bold", size: 16)
                             let fontAttributes = [NSAttributedString.Key.font: font]
                             let text = data.category_info.name
                             let size = (text as NSString).size(withAttributes: fontAttributes as [NSAttributedString.Key : Any])
                             let cellsize = CGSize(width: size.width + 20, height: 50)
                             
                             self.width_BtnCategory.constant = cellsize.width
                         }
                         else{
                             self.btn_Category.isHidden = true
                         }
                         let formatter = DateFormatter()
                         formatter.locale = Locale(identifier: "en_US_POSIX")
                         formatter.dateFormat = "dd/MM/yyyy HH:mm"
                         let date = formatter.date(from: data.info.created_at)
                         formatter.dateFormat = "dd/MM/yy hh:mm a"
                         if date != nil{
                             self.lbl_PostTime.text = formatter.string(from: date ?? Date())
                         }
                         else{
                             self.lbl_PostTime.text = "-"
                         }
                         
                         self.lbl_PostMessage.text = data.info.notes
                         
                         if data.info.upload_1 != ""{
                             let upload = data.info.upload_1
                             if let url1 = URL(string: "\(kImageFilePath)/" + upload) {
                                 self.lbl_PostUpload.af_setImage(
                                    withURL: url1,
                                    placeholderImage: UIImage(named: "loader"),
                                    filter: nil,
                                    imageTransition: .crossDissolve(0.2)
                                 )
                             }
                             else{
                                 self.lbl_PostUpload.image = UIImage(named: "loader")
                             }
                         }
                         
                     }
                     
                     
                     
                     
                     
                     
                     DispatchQueue.main.async{
                         self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 200, width: (kScreenSize.width), height: 100)
                         
                       //  self.view_FooterComment.isHidden = true
                       //  let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
                         kAppDelegate.window!.addSubview(self.view_FooterComment)
                      //   self.view.addSubview(self.view_FooterComment)
                        // self.view_FooterComment.isHidden = false
                         
                         if self.isPopUpShown == true{
                             self.view.bringSubviewToFront(self.alertView_message)
                             kAppDelegate.window!.insertSubview(self.view_FooterComment, belowSubview: self.alertView_message)
                         }
                         
                         self.table_Comments.reloadData()
                         self.tableView.reloadData()
                        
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
 
    
    
    func submitChatterboxComment(){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        //
      //  self.array_Chatterbox.removeAll()
        ApiService.submit_ChatterboxComment(parameters: ["user_id":userId ?? "0","ref_id": self.chatterboxdata.info.id, "comment": textView.text!], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? ChatterboxCommentBase){
                    
                     //self.displayToastMessage("Comment created")
                     self.isPopUpShown = true
                     DispatchQueue.main.async {
                         self.alertView_message.delegate = self
                         self.alertView_message.showInView(self.view_Background, title: "Comment has been created", okTitle: "Home", cancelTitle: "View ResiChat Post")
                     }
                
                     DispatchQueue.main.async{
                        
                            
                             self.getChatterboxDetail()
                        
                         self.textView.text = ""
                         self.view.endEditing(true)
                         self.tableView.reloadData()
                        
                         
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
    func blockUser(){
        ActivityIndicatorView.show("Loading")
        
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        
        ApiService.block_ChatterboxUser(parameters: ["user_id": userId,"block_user_id": self.selectedUserId,"remark": "spam"], completion: { status, result, error in
            self.isToBlockUser   = false
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? FaceUpdateModal){
                     if response.response == 1{
                         let title = self.showChatDetails == true ? "View ResiChat Post" : "View ResiChat List"
                        // self.displayToastMessage("Post reported")
                         self.isPopUpShown = true
                         DispatchQueue.main.async {
                             self.alertView_message.delegate = self
                             self.alertView_message.showInView(self.view_Background, title: "User has been Blocked", okTitle: "Home", cancelTitle: title)
                         }
                     }
                     else{
                         self.displayErrorAlert(alertStr: "", title: response.message)
                     }
                     if self.showChatDetails == true{
                         DispatchQueue.main.async{
                            
                                
                                 self.getChatterboxDetail()
                            
                             self.textView.text = ""
                             self.view.endEditing(true)
                             self.tableView.reloadData()
                            
                             
                         }
                     }
                     else{
                         DispatchQueue.main.async{
                            
                             self.getChatterboxList()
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
   
     //MARK: UIBUTTON ACTIONS
    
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
            blockedTVC.isFromChatterBox = true
            self.navigationController?.pushViewController(blockedTVC, animated: true)
           
            
        }
        
        
      
      
    }
    @IBAction func actionOnBack(_ sender:UIButton) {
        if self.showChatDetails == true{
            if self.ref_id == nil{
                self.showChatDetails = false
                DispatchQueue.main.async {
                    self.view_FooterComment.removeFromSuperview()
                    self.tableView.reloadData()
                }
            }
            else{
                self.navigationController?.popViewController(animated: true)
            }
        }
        else if self.isToCreatePost == true{
            self.view.endEditing(true)
            let msg = IS_IPAD ? "Are you sure you want to leave this page?\nYour changes would not be saved." : "Are you sure you want to\n leave this page?\nYour changes would not\n be saved."
            alertView.delegate = self
            alertView.showInView(self.view_Background, title: msg, okTitle: "Yes", cancelTitle: "Back")
           
//            self.isToCreatePost = false
//
//            DispatchQueue.main.async {
//                self.tableView.reloadData()
//            }
        }
        else
        {
            self.navigationController?.popViewController(animated: true)
        }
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
    @IBAction func actionMoreOption_Post(_ sender: UIButton){
        var arr_Options = [String]()
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let data = self.chatterboxdata
        //var isReported = false
        for reports in self.chatterboxdata.reports{
            if reports.user_id == userId{
            //    isReported = true
            }
        }
        if data?.userdata!.id == userId{
             arr_Options = ["Delete"]
        }
        else{
          //  if isReported == false{
                arr_Options = ["Report", "Block this user"]
         //   }
//            else{
//                arr_Options = ["Undo Report", "Block this user"]
//            }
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
            else if item == "Undo Report"{
                img = "undo"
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
                self.showReportPostAlert(deleteIndx: sender.tag)
            }
            else if item == "Delete"{
               self.showDeletePostAlert()
            }
            else if item == "Block this user"{
                self.showBlockUserAlert()
            }
            
        }
        }
    @IBAction func actionShowPostImage(_ sender: UIButton){
        let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
        let selectedIndex = 0
        var arr = [String]()
        
       
        
        if chatterboxdata.info.upload_1 != ""{
            arr.append("\(kImageFilePath)/" + chatterboxdata.info.upload_1)
        imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
        imgPreviewVC.index = selectedIndex//sender.tag
        imgPreviewVC.modalPresentationStyle = .fullScreen
        self.present(imgPreviewVC, animated: false, completion: nil)
        }
    }
    @IBAction func actionPostCategory(_ sender:UIButton) {
        self.view.endEditing(true)
           let dropDown_Category = DropDown()
        dropDown_Category.anchorView = sender // UIView or UIBarButtonItem
        dropDown_Category.dataSource = array_ChatterCategories.map { $0.name }// Array(unitsData.values)
        dropDown_Category.show()
        dropDown_Category.selectionAction = { [unowned self] (index: Int, item: String) in
            self.createPostCategoryId = array_ChatterCategories[index].id
            txt_PostCategory.text = item
           }
       }
    @IBAction func actionSubmitPost(_ sender:UIButton) {
        if txt_PostTitle.text == ""{
            self.displayErrorAlert(alertStr: "", title: "Please enter Post Title")
        }
        else if txt_PostCategory.text == ""{
            self.displayErrorAlert(alertStr: "", title: "Please select Post Category")
        }
        else if txtView_PostCaption.text == ""{
            self.displayErrorAlert(alertStr: "", title: "Please enter Post Caption")
        }
        else{
            createPost()
        }
        
    }
    @IBAction func actionCreatePost(_ sender:UIButton) {
        self.isToCreatePost = true
        DispatchQueue.main.async {
            self.tableView.reloadData()
        }
    }
    @IBAction func actionPostComment(_ sender:UIButton) {
        textView.resignFirstResponder()
        var  title = textView.text!.replacingOccurrences(of: "\n", with: "")
        title = textView.text!.replacingOccurrences(of: " ", with: "")
        if title.count > 0 {
            self.submitChatterboxComment()
        }
    }
    @IBAction func actionUploadAttachment(_ sender: UIButton) {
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
//        let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ChatSummaryTableViewController") as! ChatSummaryTableViewController
//        self.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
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
extension ChatSummaryTableViewController: PopUpMenuDelegate{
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
extension ChatSummaryTableViewController: MenuViewDelegate{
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

extension ChatSummaryTableViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
   func numberOfSections(in collectionView: UICollectionView) -> Int {
       return 1
   }
   func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       return collectionView == collection_Categories ? array_ChatterCategories.count : array_Chatterbox.count
   }
   func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       if collectionView == collection_Categories{
           
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "categoryCell", for: indexPath) as! ChatterBoxCategoryCollectionViewCell
           let category = array_ChatterCategories[indexPath.row]
           cell.btn_Category.setTitle(category.name, for: .normal)
           cell.btn_Category.tag = indexPath.row
           cell.btn_Category.addTarget(self, action: #selector(self.actionSelectCategory(_:)), for: .touchUpInside)
          
           cell.btn_Category.layer.borderWidth = 1.0
           cell.btn_Category.layer.masksToBounds = true
           cell.btn_Category.layer.cornerRadius = 15
           cell.btn_Category.layer.borderColor = themeColor.cgColor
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
       else{
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "chatterboxCell", for: indexPath) as! ChatterBoxCollectionViewCell
           cell.imgView_User.addborder(radius: 30.0)
           cell.view_Outer.tag = indexPath.item
           let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
           cell.view_Outer.addGestureRecognizer(tap)

           let data = array_Chatterbox[indexPath.row]
           
           let profilePic = data.userdata.profile_picture
           if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
               cell.imgView_User.af_setImage(
                withURL: url1,
                placeholderImage: UIImage(named: "avatar"),
                filter: nil,
                imageTransition: .crossDissolve(0.2)
               )
           }
           else{
               cell.imgView_User.image = UIImage(named: "avatar")
           }
           cell.lbl_Title.text = data.info.subject
           cell.lbl_Username.text = "\(data.userdata.first_name) \(data.userdata.last_name)"
           
           let formatter = DateFormatter()
           formatter.locale = Locale(identifier: "en_US_POSIX")
           formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
           let date = formatter.date(from: data.info.created_at)
           formatter.dateFormat = "dd/MM/yy hh:mm a"
           if date != nil{
               cell.lbl_Time.text = formatter.string(from: date ?? Date())
           }
           else{
               cell.lbl_Time.text = "-"
           }
           
           cell.lbl_Message.text = data.info.notes
           return cell
       }
   }
    
    @IBAction func actionSelectCategory(_ sender: UIButton){
        selectedCategoryIndex = sender.tag
        self.collection_Categories.reloadData()
        self.getChatterboxList()
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == collection_Categories{
            let category = array_ChatterCategories[indexPath.item]
            
            let font = UIFont(name: "Helvetica-Bold", size: 16)
            let fontAttributes = [NSAttributedString.Key.font: font]
            let text = category.name
            let size = (text as NSString).size(withAttributes: fontAttributes as [NSAttributedString.Key : Any])
            let cellsize = CGSize(width: size.width + 20, height: 50)
            
            return cellsize
        }
        else{
            let size = CGSize(width: 300, height: 150)
            return size
        }
        
    }
   @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
//       let indx = (sender! as UITapGestureRecognizer).view!.tag
//       let file = array_eForms[(sender! as UITapGestureRecognizer).view!.tag]
////        switch indx {
////        case 0,1,2:
//           let infoVC = kStoryBoardeForms.instantiateViewController(identifier: "eFormCategoryInfoTableViewController") as! eFormCategoryInfoTableViewController
//           infoVC.eForm = file
//           self.navigationController?.pushViewController(infoVC, animated: true)
           
//        default:
//            break
//        }
       
   }
    
   func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
       
   }
   
     
     
   
}
extension ChatSummaryTableViewController: GrowingTextViewDelegate {
    
    // *** Call layoutIfNeeded on superview for animation when changing height ***
    
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        UIView.animate(withDuration: 0.3, delay: 0.0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.7, options: [.curveLinear], animations: { () -> Void in
            self.view.layoutIfNeeded()
        }, completion: nil)
    }
}

class DataSource_MarketPlace: NSObject, UITableViewDataSource, UITableViewDelegate {

//    var array_Announcement =  [AnnouncementRecordModal]()
    var array_Chatterbox = [ChatterboxData]()
    var parentVc: UIViewController!
    
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return  (self.parentVc as! ChatSummaryTableViewController).chattype == .chatterbox ?  array_Chatterbox.count : 3
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if  (self.parentVc as! ChatSummaryTableViewController).chattype == .chatterbox{
            let cell = tableView.dequeueReusableCell(withIdentifier: "chatterboxCell") as! ChatterBoxTableViewCell
            cell.btn_More.tag = indexPath.row
            cell.btn_More.addTarget(self, action: #selector(self.actionMore(_:)), for: .touchUpInside)
            cell.btn_Details.tag = indexPath.row
            cell.btn_Details.addTarget(self, action: #selector(self.actionChatterboxDetails(_:)), for: .touchUpInside)
            cell.selectionStyle = .none
            cell.imgView_User.addborder(radius: 30.0)
            
            
            
            
            let data = array_Chatterbox[indexPath.row]
            
            if data.category_info != nil{
                cell.btn_Category.isHidden = false
                cell.btn_Category.setTitle(data.category_info.name, for: .normal)
                let font = UIFont(name: "Helvetica-Bold", size: 16)
                let fontAttributes = [NSAttributedString.Key.font: font]
                let text = data.category_info.name
                let size = (text as NSString).size(withAttributes: fontAttributes as [NSAttributedString.Key : Any])
                let cellsize = CGSize(width: size.width + 20, height: 50)
                
                cell.width_BtnCategory.constant = cellsize.width
                
            }
            else{
                cell.btn_Category.isHidden = true
            }
            let profilePic = data.userdata.profile_picture
            if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                cell.imgView_User.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "avatar"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
            else{
                cell.imgView_User.image = UIImage(named: "avatar")
            }
            cell.lbl_Title.text = data.info.subject
            cell.lbl_Username.text = "\(data.userdata.first_name) \(data.userdata.last_name)"
           
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            let date = formatter.date(from: data.info.created_at)
            formatter.dateFormat = "dd/MM/yy hh:mm a"
            if date != nil{
                cell.lbl_Time.text = formatter.string(from: date ?? Date())
            }
            else{
                cell.lbl_Time.text = "-"
            }
            
            cell.lbl_Message.text = data.info.notes
            
            if data.info.upload_1 != ""{
                let upload = data.info.upload_1
                if let url1 = URL(string: "\(kImageFilePath)/" + upload) {
                    cell.imgView_Upload.af_setImage(
                        withURL: url1,
                        placeholderImage: UIImage(named: "loader"),
                        filter: nil,
                        imageTransition: .crossDissolve(0.2)
                    )
                }
                else{
                    cell.imgView_Upload.image = UIImage(named: "loader")
                }
            }
            
            
            
            return cell
        }
        else{
            
            
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "marketplaceCell") as! Chat_MarketPlaceTableViewCell
            
            cell.btn_Details.tag = indexPath.row
            cell.btn_Details.addTarget(self, action: #selector(self.actionDetails(_:)), for: .touchUpInside)
            cell.imgView_User.addborder(radius: 30.0)
            let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
            // cell.contentView.addGestureRecognizer(tap)
            return cell
        }
      
    }
    @IBAction func actionChatterboxDetails(_ sender: UIButton){
        (self.parentVc as! ChatSummaryTableViewController).showChatDetails = true
        (self.parentVc as! ChatSummaryTableViewController).chatterBoxIndex = sender.tag
        DispatchQueue.main.async {
            (self.parentVc as! ChatSummaryTableViewController).getChatterboxDetail()
        }
    }
    
    @IBAction func actionMore(_ sender: UIButton){
        var arr_Options = [String]()
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let data = array_Chatterbox[sender.tag]
        if data.userdata.id == userId{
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
                (self.parentVc as! ChatSummaryTableViewController).showReportPostAlert(deleteIndx: sender.tag)
            }
            else if item == "Delete"{
                (self.parentVc as! ChatSummaryTableViewController).showDeletePostAlert(deleteIndx: sender.tag)
                //   self.actionAssignDevices(sender)
            }
            else if item == "Block this user"{
                (self.parentVc as! ChatSummaryTableViewController).showBlockPostUserAlert(deleteIndx: sender.tag)
            }
            
        }
        }
    @IBAction func actionDetails(_ sender: UIButton){
        (self.parentVc as! ChatSummaryTableViewController).segmentControl.setSelectedIndex(1)
    }
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        // handling code
//        let announcement = array_Announcement[(sender! as UITapGestureRecognizer).view!.tag]
//        let announcementDetailsVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
//        announcementDetailsVC.announcement = announcement.list
//       // let unreadList = self.array_AnnouncementViewStatus.first(where:{ $0.a_id == Int(announcement.id)})
//        if announcement.list.view_status == 0{
//            announcementDetailsVC.updateStatus = true
//        }
//        self.parentVc.navigationController?.pushViewController(announcementDetailsVC, animated: true)
       
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if (self.parentVc as! ChatSummaryTableViewController).chattype == .chatterbox {
            let data = array_Chatterbox[indexPath.row]
            let ht = data.category_info == nil ? 180 : 230
            return CGFloat(ht)
        }
        else{
            return 100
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
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
//        let announcement = array_Announcement[indexPath.row]
//        let announcementDetailsVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
//        announcementDetailsVC.announcement = announcement.list
//       // let unreadList = self.array_AnnouncementViewStatus.first(where:{ $0.a_id == Int(announcement.id)})
//        if announcement.list.view_status == 0{
//            announcementDetailsVC.updateStatus = true
//        }
//        self.parentVc.navigationController?.pushViewController(announcementDetailsVC, animated: true)
    }
    @IBAction func actionSelect(_ sender: UIButton){
        sender.isSelected = !sender.isSelected
      
    }
}


class DataSource_Comment: NSObject, UITableViewDataSource, UITableViewDelegate {

    var chatterboxdata: ChatterboxData!
    var parentVc: UIViewController!
    
func numberOfSectionsInTableView(tableView: UITableView) -> Int {

    return 1;
}

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return  chatterboxdata == nil ? 0 : chatterboxdata.comments.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       
            let cell = tableView.dequeueReusableCell(withIdentifier: "commentCell") as! ChatterBoxCommentTableViewCell
            cell.btn_More.tag = indexPath.row
            cell.btn_More.addTarget(self, action: #selector(self.actionMore_Comment(_:)), for: .touchUpInside)
           
            cell.selectionStyle = .none
            cell.imgView_User.addborder(radius: 20.0)
            
            let data = chatterboxdata.comments[indexPath.row]
            
            let profilePic = data.profile_picture
            if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                cell.imgView_User.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "avatar"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
            else{
                cell.imgView_User.image = UIImage(named: "avatar")
            }
            cell.lbl_Username.text = "\(data.first_name) \(data.last_name)"
           
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "dd/MM/yyyy HH:mm"
            let date = formatter.date(from: data.created_at)
            formatter.dateFormat = "dd/MM/yy hh:mm a"
            if date != nil{
                cell.lbl_Time.text = formatter.string(from: date ?? Date())
            }
            else{
                cell.lbl_Time.text = "-"
            }
            
            cell.lbl_Comment.text = data.comment
            
           
            
            
            
            return cell
        
       
    }
    @IBAction func actionChatterboxDetails(_ sender: UIButton){
        (self.parentVc as! ChatSummaryTableViewController).showChatDetails = true
        (self.parentVc as! ChatSummaryTableViewController).chatterBoxIndex = sender.tag
        DispatchQueue.main.async {
            (self.parentVc as! ChatSummaryTableViewController).getChatterboxDetail()
        }
    }
    @IBAction func actionMore_Comment(_ sender: UIButton){
        var arr_Options = [String]()
        let userId =  UserInfoModalBase.currentUser?.data.user.id
        let data = chatterboxdata.comments[sender.tag]
        (self.parentVc as! ChatSummaryTableViewController).selectedPostId = chatterboxdata.info.id
        if data.user_id == userId{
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
                (self.parentVc as! ChatSummaryTableViewController).showReportCommentAlert(deleteIndx: sender.tag)
            }
            else if item == "Delete"{
                (self.parentVc as! ChatSummaryTableViewController).showDeleteCommentAlert(deleteIndx: sender.tag)
                
            }
            else if item == "Block this user"{
                (self.parentVc as! ChatSummaryTableViewController).showBlockCommentUserAlert(deleteIndx: sender.tag)
            }
        }
        }
    @IBAction func actionDetails(_ sender: UIButton){
        (self.parentVc as! ChatSummaryTableViewController).segmentControl.setSelectedIndex(1)
    }
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let comment = chatterboxdata.comments[indexPath.row]
        let height = self.heightForView(text:comment.comment, font:UIFont(name: "Helvetica", size: 13.0)!, width:kScreenSize.width - 80)
        
        return height + 75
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
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
//        let announcement = array_Announcement[indexPath.row]
//        let announcementDetailsVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
//        announcementDetailsVC.announcement = announcement.list
//       // let unreadList = self.array_AnnouncementViewStatus.first(where:{ $0.a_id == Int(announcement.id)})
//        if announcement.list.view_status == 0{
//            announcementDetailsVC.updateStatus = true
//        }
//        self.parentVc.navigationController?.pushViewController(announcementDetailsVC, animated: true)
    }
    
    
    
   
}
extension ChatSummaryTableViewController: AlertViewDelegate{
    func onBackClicked() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func onCloseClicked() {
        
    }
    
    func onOkClicked() {
        if self.isToCreatePost == true{
           
            
                        DispatchQueue.main.async {
                            self.isToCreatePost = false
                            self.txt_PostTitle.text = ""
                            self.txt_PostCategory.text = ""
                            self.txtView_PostCaption.text = ""
                            self.imgView_PostAttachment.image = UIImage(named: "add_img")
                            self.createPostCategoryId = 0
                            self.tableView.reloadData()
                        }
        }
        else{
            if self.deleteType == .post{
                
                self.deletePost()
                
            }
            else if self.deleteType == .comment{
                self.deleteComment()
            }
            else if self.deleteType == .user{
                self.blockUser()
            }
        }
    }
    
    
}
extension ChatSummaryTableViewController: ReportViewDelegate{
    func onYesClicked(remark: String) {
        self.report_remarks = remark
        if self.deleteType == .post{
            self.reportview.removeFromSuperview()
            self.reportPost()
        }
        else if self.deleteType == .comment{
            self.reportview.removeFromSuperview()
            self.reportComment()
        }
    }
    func onReportBackClicked(){
//        if showChatDetails == true{
//            DispatchQueue.main.async{
//                self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 200, width: (kScreenSize.width), height: 100)
//            }
//            view.layoutIfNeeded()
//        }
    }
    
}
extension ChatSummaryTableViewController: UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
extension ChatSummaryTableViewController: UITextViewDelegate{
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        
//        self.view.bringSubviewToFront(view_FooterComment)
//        kAppDelegate.window!.bringSubviewToFront(view_FooterComment)
        if textView.textColor == placeholderColor {
                textView.text = nil
            textView.textColor = textColor
            }
        //textView.backgroundColor = .white
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
               textView.text = "Please enter a caption"
               textView.textColor = placeholderColor
         //   textView.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
           }
        else{
          //  textView.backgroundColor = .white
        }
    }
}
extension  ChatSummaryTableViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage
       
            self.imgView_PostAttachment.image = choosenImage
        self.chosenImage = choosenImage
        
        picker.dismiss(animated: true, completion: nil)
        
       
    }
}
extension ChatSummaryTableViewController: MessageAlertViewDelegate{
func onHomeClicked() {
    self.isPopUpShown = false
    DispatchQueue.main.async {
        self.view_FooterComment.removeFromSuperview()
    }
    self.navigationController?.popToRootViewController(animated: true)
}

func onListClicked() {
    self.isPopUpShown = false
    
}


}
extension ChatSummaryTableViewController: TermsViewDelegate{
    func onSubmitClicked(isChecked: Bool){
        if isChecked == true{
            self.acceptTerms()
        }
        else{
            self.displayErrorAlert(alertStr: "Please accept the terms and conditions to continue", title: "")
        }
    }
}
extension ChatSummaryTableViewController: UploadOptionsViewDelegate{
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
