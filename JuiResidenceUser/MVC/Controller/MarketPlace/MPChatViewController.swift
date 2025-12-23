//
//  MPChatViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 03/04/24.
//

import UIKit
import FirebaseCore
import FirebaseFirestore
import GrowingTextView
class MPChatViewController: UIViewController {
    @IBOutlet weak var lbl_Username: UILabel!
    @IBOutlet weak var imgView_User: UIImageView!
    @IBOutlet weak var imgView_Chat: UIImageView!
    @IBOutlet weak var table_Chats: UITableView!
    @IBOutlet weak var imgView_Product: UIImageView!
    @IBOutlet weak var lbl_ProductName: UILabel!
    @IBOutlet weak var lbl_ProductName1: UILabel!
    @IBOutlet weak var lbl_ProductAmount: UILabel!
    @IBOutlet weak var view_Product: UIView!
    @IBOutlet weak var view_FooterComment: UIView!
        // @IBOutlet weak var viewChatImg: UIView!
    @IBOutlet weak var textView: GrowingTextView!
    @IBOutlet weak var textViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var imgHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnDelete: UIButton!
    var msgDictionary = [DateComponents:  [ChatMessage]]()
    var headers = [DateComponents]()
    var messages = [ChatMessage]()
    var listener : ListenerRegistration!
    var chatId = ""
    var listingItem: Listingtem!
    var memberId : String!
    var memberData: NSDictionary!
    var ad: AdDetail!
    var isFromChatNow: Bool!
    var imageSelected = false
    let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
    let db = Firestore.firestore()
    let alertView_upload: UploadOptionsView = UploadOptionsView.getInstance
    var imagePicker = UIImagePickerController()
    var chosenImage = UIImage()
    
    override func viewDidLoad()   {
        super.viewDidLoad()
        setUpUI()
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
        DispatchQueue.main.async{
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 100, width: (kScreenSize.width), height: 100)
            self.imgHeightConstraint.constant = 0
            self.btnDelete.isHidden = true
            self.imgView_Chat.isHidden = true
        }
        view.layoutIfNeeded()
        // Do any additional setup after loading the view.
        table_Chats.register(ChatCell.self, forCellReuseIdentifier: "ChatCell")
        table_Chats.backgroundColor = .clear
        view_Product.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        
        view_Product.layer.cornerRadius = 10.0
        imgView_Product.addborder(radius: 10.0)
        imgView_User.addborder(radius: 30.0)
        view.addSubview(self.view_FooterComment)
       // view.addSubview(self.viewChatImg)
      
        
      
    }
    
//    func getChats() async{
//        if isFromChatNow{
//            await self.getChatRoom_ChatNow()
//        }
//        else{
//            await self.getChatRoom()
//        }
//    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        Task{
            if self.chatId != ""{
                await self.goToChatRoom()
            }
            else{
                if isFromChatNow{
                    await self.getChatRoom_ChatNow()
                }
                else{
                    
                    await self.getChatRoom()
                }
            }
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if self.listener != nil{
            self.listener.remove()
        }
    }
    func setUpUI(){
        // *** Customize GrowingTextView ***
        imgView_Chat.addborder(radius: 10)
        textView.layer.cornerRadius = 8.0
        textView.delegate = self
        textView.backgroundColor = .white
        
        if self.ad != nil{
            lbl_ProductName.text = self.ad.title
            lbl_ProductName1.text = self.ad.title
            lbl_ProductAmount.text = self.ad.price
            lbl_Username.text = "\(self.ad.userdata.first_name) \(self.ad.userdata.last_name)"
            let profilePic = self.ad.userdata.profile_picture
            if let url1 = URL(string: "\(kImageFilePath)/" + profilePic) {
                self.imgView_User.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "avatar"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
            else{
                self.imgView_User.image = UIImage(named: "avatar")
            }
            
            if self.ad.images.count > 0{
                let upload = self.ad.images.first!.upload
                let imgUrl = "\(kImageFilePath)/" + upload
                if let url1 = URL(string: imgUrl) {
                    self.imgView_Product.af_setImage(
                                withURL: url1,
                                placeholderImage: UIImage(named: "loader"),
                                filter: nil,
                                imageTransition: .crossDissolve(0.2)
                            )
                }
                else{
                    self.imgView_Product.image = UIImage(named: "loader")
                }
            }
        }
        if self.listingItem != nil{
            lbl_ProductName.text = self.listingItem.title
            lbl_ProductName1.text = self.listingItem.title
            lbl_ProductAmount.text = self.listingItem.price
            lbl_Username.text = "\(String(describing: memberData["firstName"]!)) \(String(describing: memberData["lastName"]!))"
            
            let profilePic = memberData["profilePictureUrl"] as! String
            if let url1 = URL(string: profilePic ) {
                imgView_User.af_setImage(
                    withURL: url1,
                    placeholderImage: UIImage(named: "avatar"),
                    filter: nil,
                    imageTransition: .crossDissolve(0.2)
                )
            }
            else{
                imgView_User.image = UIImage(named: "avatar")
            }
            
            if self.listingItem.thumbnailUrl != ""{
               
                let imgUrl = self.listingItem.thumbnailUrl
                if let url1 = URL(string: imgUrl) {
                    self.imgView_Product.af_setImage(
                                withURL: url1,
                                placeholderImage: UIImage(named: "loader"),
                                filter: nil,
                                imageTransition: .crossDissolve(0.2)
                            )
                }
                else{
                    self.imgView_Product.image = UIImage(named: "loader")
                }
            }
        }
        
       
    }
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
//        let ht = chosenImage == nil ? 0 : 90
//        self.viewChatImg.frame = CGRect(x: 0, y: self.view_FooterComment.frame.origin.y , width: (kScreenSize.width), height: CGFloat(ht))
    }
    @objc func done(){
        self.textView.resignFirstResponder()
        self.view.endEditing(true)
        DispatchQueue.main.async{
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 100, width: (kScreenSize.width), height: 100)
        }
        view.layoutIfNeeded()
       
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
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - 100, width: (kScreenSize.width), height: 100)
        }
        view.layoutIfNeeded()
        
    }
    func goToADDetailsScreen(){
  
        if self.listingItem != nil{
            
            ActivityIndicatorView.show("Loading")
            
            let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
            
            ApiService.mp_AdDetail(  parameters: ["user_id": userId, "id": self.listingItem.id], completion: { status, result, error in
                
                ActivityIndicatorView.hiding()
                if status  && result != nil{
                    if let response = (result as? AdDetailBase){
                        
                        
                        if response.response == 1 {
                            
                            
                            
                            if self.isFromChatNow{
                                var controller: UIViewController!
                                for cntroller in self.navigationController!.viewControllers as Array {
                                    if cntroller.isKind(of: MPAdDetailsTableViewController.self) {
                                        controller = cntroller
                                        break
                                    }
                                }
                                if controller != nil{
                                    self.navigationController!.popToViewController(controller, animated: true)
                                }
                                else{
                                    
                                    let ad = response.data
                                    let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPAdDetailsTableViewController") as! MPAdDetailsTableViewController
                                    infoVC.ad = ad
                                    infoVC.adType = ad!.userdata.id == self.userId ? .Profile : .Buy
                                    self.navigationController?.pushViewController(infoVC, animated: true)
                                    
                                }
                            }
                            
                            else{
                                let ad = response.data
                                let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPAdDetailsTableViewController") as! MPAdDetailsTableViewController
                                infoVC.ad = ad
                                infoVC.adType =  ad!.userdata.id == self.userId ? .Profile : .Buy
                                self.navigationController?.pushViewController(infoVC, animated: true)
                                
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
    }
    func goToChatRoom() async {
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
        let chatRef = db.collection(FIRESTORE_CHAT_PATH).document("\(self.chatId)")
        self.listener =   chatRef.addSnapshotListener({ snapshot, err in
            guard let documents = snapshot?.data() else {
                print("No documents")
                return
            }
            let results = snapshot!.data()
            self.chatId = snapshot!.documentID
            print(self.chatId)
            do{
                let listingtem = try ChatDataMessage(results!)
                self.listingItem = listingtem.listingItem
                let menbersId = listingtem.memberIds
                let chatUserId = menbersId.first(where: { $0 != "\(userId)" } )
                self.memberId = chatUserId
                if chatUserId != nil{
                        if let userdata = listingtem.members[chatUserId!] as? NSDictionary{
                            self.memberData = userdata
                        }
                }
                self.setUpUI()
                self.messages = listingtem.messages
                self.msgDictionary = Dictionary(grouping: self.messages) { (msg) -> DateComponents in

                    let date = Calendar.current.dateComponents([.day, .year, .month], from: (msg.sentAt.dateValue()))

                    return date
                }
                let kk = self.msgDictionary.sorted { $0.key < $1.key }
                self.headers = kk.map {return $0.0 }
                
            }catch let error {
                print(error)
               
            }
            DispatchQueue.main.async{ [self] in
                let lastMsg = self.messages.last
                if lastMsg != nil{
                     db.collection(FIRESTORE_CHAT_PATH).document("\(chatId)").updateData([
                      "members.\(userId).lastReadMessageUuid": "\(lastMsg!.uuid)"])
                }
                
                self.table_Chats.reloadData()
                let lastIndex = self.headers.count - 1
                if lastIndex >= 0{
                    let key =   self.headers[lastIndex]
                    let msgs = self.msgDictionary[key]
                    let row =  msgs?.count ?? 0
                    let indexPath = NSIndexPath(row: row - 1, section: lastIndex)
                    self.table_Chats.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                }
            }
            
        })
       /* chatRef.addSnapshotListener { snapshot, err in
            guard let documents = snapshot?.data() else {
                print("No documents")
                return
            }
            let results = snapshot!.data()
            self.chatId = snapshot!.documentID
            print(self.chatId)
            do{
                let listingtem = try ChatDataMessage(results!)
                self.listingItem = listingtem.listingItem
                let menbersId = listingtem.memberIds
                let chatUserId = menbersId.first(where: { $0 != "\(userId)" } )
                self.memberId = chatUserId
                if chatUserId != nil{
                        if let userdata = listingtem.members[chatUserId!] as? NSDictionary{
                            self.memberData = userdata
                        }
                }
                self.setUpUI()
                self.messages = listingtem.messages
                self.msgDictionary = Dictionary(grouping: self.messages) { (msg) -> DateComponents in

                    let date = Calendar.current.dateComponents([.day, .year, .month], from: (msg.sentAt.dateValue()))

                    return date
                }
                let kk = self.msgDictionary.sorted { $0.key < $1.key }
                self.headers = kk.map {return $0.0 }
                
            }catch let error {
                print(error)
               
            }
            DispatchQueue.main.async{ [self] in
                let lastMsg = self.messages.last
                if lastMsg != nil{
                     db.collection(FIRESTORE_CHAT_PATH).document("\(chatId)").updateData([
                      "members.\(userId).lastReadMessageUuid": "\(lastMsg!.uuid)"])
                }
                
                self.table_Chats.reloadData()
                let lastIndex = self.headers.count - 1
                if lastIndex >= 0{
                    let key =   self.headers[lastIndex]
                    let msgs = self.msgDictionary[key]
                    let row =  msgs?.count ?? 0
                    let indexPath = NSIndexPath(row: row - 1, section: lastIndex)
                    self.table_Chats.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                }
            }
            
            
            
        }*/
    }
        
       /*  do {
              let document = try await chatRef.getDocument()
              if document.exists {
                //let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
                  if document.data() != nil{
                      let listingtemData = try ChatDataMessage(document.data()!)
                      self.listingItem = listingtemData.listingItem
                      self.messages = listingtemData.messages
                      let lastMsg = listingtemData.messages?.last
                      if lastMsg != nil{
                          try? await db.collection(FIRESTORE_CHAT_PATH).document("\(chatId)").updateData([
                            "members.\(userId).lastReadMessageUuid": "\(lastMsg!.uuid)"])
                      }
                      let menbersId = listingtemData.memberIds
                      let chatUserId = menbersId.first(where: { $0 != "\(userId)" } )
                      self.memberId = chatUserId
                      if chatUserId != nil{
                              if let userdata = listingtemData.members[chatUserId!] as? NSDictionary{
                                  self.memberData = userdata
                              }
                      }
                      self.msgDictionary = Dictionary(grouping: self.messages) { (msg) -> DateComponents in

                          let date = Calendar.current.dateComponents([.day, .year, .month], from: (msg.sentAt.dateValue()))

                          return date
                      }
                      let kk = msgDictionary.sorted { $0.key < $1.key }
                      self.headers = kk.map {return $0.0 }
                      DispatchQueue.main.async{
                          self.setUpUI()
                          self.table_Chats.reloadData()
                          let lastIndex = self.headers.count - 1
                          if lastIndex >= 0{
                              let key =   self.headers[lastIndex]
                              let msgs = self.msgDictionary[key]
                              let row =  msgs?.count ?? 0
                              let indexPath = NSIndexPath(row: row - 1, section: lastIndex)
                              self.table_Chats.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                          }
                      }
                  }
              } else {
                print("Document does not exist")
              }
            } catch {
              print("Error getting document: \(error)")
            }
            */

       
          
                    
                       
        
        
        
       


    func getChatRoom() async {
        ActivityIndicatorView.show("Loading")
        let query =  db.collection(FIRESTORE_CHAT_PATH).whereField("listingItem.id", isEqualTo:  "\(listingItem.id)").whereField("memberIds", in: ["\(memberId ?? "0")","\(userId)"]).limit(to: 1)
        self.listener = query.addSnapshotListener { [self] querySnapshot, err in
                ActivityIndicatorView.hiding()
                if let err = err {
                    print("Error getting documents: \(err)")
                } else {
                    for document in querySnapshot!.documents {
                       // print("\(document.documentID) => \(document.data())")
                        
                                   let results = document.data()
                        self.chatId = document.documentID
                        print(self.chatId)
                        do{
                           
                            
                            let listingtem = try ChatDataMessage(results)
                            print(listingtem)
                            self.messages = listingtem.messages
                          
                           // self.messages = self.messages.sorted(by: { $0.sentAt.dateValue() < $1.sentAt.dateValue() })
                           
                            self.msgDictionary = Dictionary(grouping: self.messages) { (msg) -> DateComponents in

                                let date = Calendar.current.dateComponents([.day, .year, .month], from: (msg.sentAt.dateValue()))

                                return date
                            }
                           
                            
                            
                            let kk = msgDictionary.sorted { $0.key < $1.key }
                           // print(kk)
                            self.headers = kk.map {return $0.0 }
                           
                            
                            
                           
                        }catch let error {
                            print(error)
                           
                        }

                              
                        
                    }
                    DispatchQueue.main.async{ [self] in
                        let lastMsg = self.messages.last
                        if lastMsg != nil{
                             db.collection(FIRESTORE_CHAT_PATH).document("\(chatId)").updateData([
                              "members.\(userId).lastReadMessageUuid": "\(lastMsg!.uuid)"])
                        }
                        
                        self.table_Chats.reloadData()
                        let lastIndex = self.headers.count - 1
                        if lastIndex >= 0{
                            let key =   self.headers[lastIndex]
                            let msgs = self.msgDictionary[key]
                            let row =  msgs?.count ?? 0
                            let indexPath = NSIndexPath(row: row - 1, section: lastIndex)
                            self.table_Chats.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
                    }
                }
            }
}

  
func getChatRoom_ChatNow() async{
 
    ActivityIndicatorView.show("Loading")
    
    
   
//    let query =  db.collection(FIRESTORE_CHAT_PATH).whereField("listingItem.id", isEqualTo:  "\(self.ad.id)").whereField("memberIds", in:[ "\(self.ad.userdata.id)"])
//        .whereField("memberIds", arrayContains: "\(userId)").limit(to: 1)
        //.whereField("memberIds", arrayContains:  ["\(self.ad.userdata.id)","\(userId)"]).limit(to: 1)
    
    let query =  db.collection(FIRESTORE_CHAT_PATH).whereField("listingItem.id", isEqualTo:  "\(self.ad.id)").whereField("memberIds", arrayContainsAny:["\(userId)"]).whereField("members.\("\(self.ad.userdata.id)").firstName", isEqualTo: "\(self.ad.userdata.first_name)")
        .limit(to: 1)
    do {
        let snapshot = try await query.count.getAggregation(source: .server)
        ActivityIndicatorView.hiding()
        if Int(truncating: snapshot.count) <= 0{
            var imgUrl = ""
            if self.ad.images.count > 0{
                let upload = self.ad.images.first!.upload
                imgUrl = "\(kImageFilePath)/" + upload
            }
            let listingItemData: [String: Any] = [
                "id": "\(self.ad.id)",
                "price": "\(self.ad.price)",
                "sellerUserId": "\(self.ad.userdata.id)",
                "thumbnailUrl": "\(imgUrl)",
                "title": self.ad.title,
              
              ]
            let sellerData: [String: Any] = [
                "firstName": "\(self.ad.userdata.first_name)",
                "lastName": "\(self.ad.userdata.last_name)",
                "lastReadMessageUuid": "",
                "profilePictureUrl": "\(kImageFilePath)\(self.ad.userdata.profile_picture)",
               
              
              ]
            let fname = UserInfoModalBase.currentUser?.data.user.name ?? ""
            let lname = UserInfoModalBase.currentUser?.data.moreInfo.last_name ?? ""
            let profilePic = UserInfoModalBase.currentUser?.data.moreInfo.profile_picture ?? ""
            let path =  "\(kImageFilePath)" + profilePic
            let userData: [String: Any] = [
                "firstName": "\(fname)",
                "lastName": "\(lname)",
                "lastReadMessageUuid": "",
                "profilePictureUrl": "\(path)",
               
              
              ]
            let memberIdsData = ["\(userId)","\(self.ad.userdata.id)"]
            let membersData = ["\(userId)": userData, "\(self.ad.userdata.id)" : sellerData]
            
            let firebaseData = ["listingItem" : listingItemData,
                               "members" : membersData,
                               "memberIds": memberIdsData,
                               "messages": []
            
            
            
            ] as [String : Any]
            
            
            do {
              //
                let ref = db.collection(FIRESTORE_CHAT_PATH).document()
                try await ref.setData(firebaseData)
                self.chatId =  ref.documentID
              print("Document successfully written!  \(self.chatId)")
            } catch {
              print("Error writing document: \(error)")
            }
         
        }
        else{
            self.listener =   query.addSnapshotListener { [self] querySnapshot, err in
                ActivityIndicatorView.hiding()
                if let err = err {
                    print("Error getting documents: \(err)")
                } else {
                    for document in querySnapshot!.documents {
                        let results = document.data()
                        self.chatId = document.documentID
                        print(self.chatId)
                        do{
                           
                            
                            let listingtemData = try ChatDataMessage(results)
                        //    print(listingtem)
                            self.listingItem = listingtemData.listingItem
                            self.messages = listingtemData.messages
                            
                            self.msgDictionary = Dictionary(grouping: self.messages) { (msg) -> DateComponents in

                                let date = Calendar.current.dateComponents([.day, .year, .month], from: (msg.sentAt.dateValue()))

                                return date
                            }
                           // print(self.msgDictionary ?? <#default value#>)
                            let kk = msgDictionary.sorted { $0.key < $1.key }
                          
                            self.headers = kk.map {return $0.0 }
                           
                            
                            
                        }catch let error {
                            print(error)
                           
                        }

                              
                        
                    }
                    DispatchQueue.main.async{
                     //   self.headers = Array(self.msgDictionary.map({ $0.key }))
                        
                        let lastMsg = self.messages.last
                        if lastMsg != nil{
                            self.db.collection(FIRESTORE_CHAT_PATH).document("\(self.chatId)").updateData([
                                "members.\(self.userId).lastReadMessageUuid": "\(lastMsg!.uuid)"])
                        }
                        
                        self.table_Chats.reloadData()
                        let lastIndex = self.headers.count - 1
                        if lastIndex >= 0{
                            let key =   self.headers[lastIndex]
                            let msgs = self.msgDictionary[key]
                            let row =  msgs?.count ?? 0
                            let indexPath = NSIndexPath(row: row - 1, section: lastIndex)
                            self.table_Chats.scrollToRow(at: indexPath as IndexPath, at: .top, animated: false)
                        }
                    }
                }
            }
        }
    } catch {
      print(error)
    }
    


}
    
    func sendDataToFirebase(imgUrlString: String){
        
        let chatRef = db.collection(FIRESTORE_CHAT_PATH).document("\(chatId)")
        let uuid = UUID().uuidString
        let messageData: [String: Any] = [
            "attachedImageUrl": "\(imgUrlString)",
            "message": "\(textView.text!)",
            "senderUserId": "\(userId)",
            "sentAt": Timestamp(date: Date()),
            "uuid": "\(uuid)"
          
          ]
        // Atomically add a new region to the "regions" array field.
        chatRef.updateData([
          "messages": FieldValue.arrayUnion([messageData])
        ])
        db.collection(FIRESTORE_CHAT_PATH).document("\(chatId)").updateData([
            "members.\(userId).lastReadMessageUuid": "\(uuid)"])
        textView.text = ""
        self.sendChatNotification()
    }
    @IBAction func actionBack(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
      
    }
    
    @IBAction func actionSendMesage(_ sender: UIButton){
        view.endEditing(true)
        if imageSelected == true || textView.text!.count > 0{
            if imageSelected == true{
                DispatchQueue.main.async {
                    self.imageSelected = false
                    self.imgHeightConstraint.constant = 0
                    self.btnDelete.isHidden = true
                    self.imgView_Chat.isHidden = true
                    let ht = self.view_FooterComment.bounds.size.height
                    self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - (ht ), width: (kScreenSize.width), height: ht )
                    //self.viewChatImg.frame = CGRect(x: 0, y: self.view_FooterComment.frame.origin.y - 0, width: (kScreenSize.width), height: 0)
                }
                self.uploadChatImage()
            }
            else{
                self.sendDataToFirebase(imgUrlString: "")
            }
        }
    }
    @IBAction func actionAdDetails(_ sender: UIButton){
        self.goToADDetailsScreen()
    }
    @IBAction func actionUpload(_ sender: UIButton){
        DispatchQueue.main.async {
            self.view.endEditing(true)
            self.alertView_upload.delegate = self
            self.alertView_upload.showInView(self.view)
        }
      
    }
    @IBAction func actionClose(_ sender: UIButton){
        DispatchQueue.main.async {
           // chosenImage = nil
            self.imageSelected = false
            self.imgHeightConstraint.constant = 0
            self.btnDelete.isHidden = true
            self.imgView_Chat.isHidden = true
            let ht = self.view_FooterComment.bounds.size.height
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - (ht ), width: (kScreenSize.width), height: ht )
            //self.viewChatImg.frame = CGRect(x: 0, y: self.view_FooterComment.frame.origin.y - 0, width: (kScreenSize.width), height: 0)
        }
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
    func uploadChatImage(){
        ActivityIndicatorView.show("Loading")
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
       
       
        
        
        ApiService.uploadChatImage(facePic: self.chosenImage.jpegData(compressionQuality: 0.5)! as NSData as Data, parameters: ["user_id": "\(userId)","chat_room_id": "\(self.chatId)"], completion: { status, result, error in
            
           
            ActivityIndicatorView.hiding()
           
            if status  && result != nil{
                if let responseBase = (result as? ChatImageUploadModal){
                    if responseBase.response == 1{
                        
                        let imgUrl = "\(responseBase.file_path)/\(responseBase.data.attachment_image)"
                     
                     
                        self.sendDataToFirebase(imgUrlString: imgUrl)

                   
                    }
                    else{
                     //   self.displayErrorAlert(alertStr: "", title: responseBase.message)
                    }
                }
        }
            else if error != nil{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
            else{
              //  self.displayErrorAlert(alertStr: "Something went wrong.Please try again", title: "Oops")
            }
        })
    }
    func sendChatNotification(){
      
        
       
        ApiService.mp_sendChatNotification(service: API.kMP_SendChatNotif, parameters: ["sender_id":"\(self.userId)","recipient_id":"\(self.memberId ?? "0")","chat_room_id":"\(self.chatId)","message":"\(textView.text!)",], completion: { status, result, error in
           
           
          
        })
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension MPChatViewController: UITableViewDelegate, UITableViewDataSource{
     func numberOfSections(in tableView: UITableView) -> Int {
         return self.headers.count
       }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: kScreenSize.width, height: 30))
        view.backgroundColor = .clear
        let label = UILabel(frame: CGRect(x: 0, y: 0, width: 70, height: 30))
        label.backgroundColor = .white
        label.textAlignment = .center
        
        view.addSubview(label)
        label.layer.masksToBounds = true
        label.layer.cornerRadius = 15.0
        label.center = view.center
        label.textColor  = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        label.font = UIFont(name: "Helvetica", size: 12.0)!
        
        let calendar = Calendar.current
        let dateHeader = self.headers[section]
     //   let key = Array(msgDictionary)[section].key
        let date = calendar.date(from: dateHeader)
        if date != nil{
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss +zzzz"
            let dateStr = formatter.string(from: date!)
            formatter.dateFormat = "dd/MM/yy"
            label.text = "\(formatter.string(from: date!))"
        }
        return view
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 30
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let key =   self.headers[section]
        //Array(msgDictionary)[section].key
        let msgs = msgDictionary[key]
        return msgs?.count ?? 0
        //   return messages.count
       }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
           let cell = tableView.dequeueReusableCell(withIdentifier: "ChatCell", for: indexPath) as! ChatCell
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
        cell.chatImageView.isUserInteractionEnabled = true
        cell.chatImageView.addGestureRecognizer(tapGestureRecognizer)
        cell.chatImageView.tag = indexPath.row
        let key = self.headers[indexPath.section]
        let msgs = msgDictionary[key]
        if msgs != nil{
            let msg = msgs![indexPath.row]
            cell.setData(msg)
            
            
        }
           return cell
       }
    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer)
    {
        guard let indexPath = table_Chats.indexPathForRow(at: tapGestureRecognizer.location(in: self.table_Chats))
                
                
                
                 else {
            print("Error: indexPath)")
            return
        }

        print("indexPath.row: \(indexPath.row)")
        
        let key = self.headers[indexPath.section]
        let msgs = msgDictionary[key]
        if msgs != nil{
            let msg = msgs![indexPath.row]
            let imgPath = msg.attachedImageUrl
            self.actionShowPostImage(img: imgPath)
        }
        
    }
    func actionShowPostImage(img: String){
        let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
        let selectedIndex = 0
        var arr = [String]()
        
       
        
       
            arr.append("\(img)/")
        imgPreviewVC.arrayImages = arr//["\(self.filePath!)/" + defects.upload]
        imgPreviewVC.index = selectedIndex//sender.tag
        imgPreviewVC.modalPresentationStyle = .fullScreen
        self.present(imgPreviewVC, animated: false, completion: nil)
        
    }
}
extension MPChatViewController: GrowingTextViewDelegate {
    
    // *** Call layoutIfNeeded on superview for animation when changing height ***
    
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        UIView.animate(withDuration: 0.3, delay: 0.0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.7, options: [.curveLinear], animations: { () -> Void in
            self.view.layoutIfNeeded()
        }, completion: nil)
    }
}
extension  MPChatViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker .dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        let choosenImage = info[.editedImage] as! UIImage
       
        self.imgView_Chat.image = choosenImage
        self.chosenImage = choosenImage
        DispatchQueue.main.async {
            self.imgHeightConstraint.constant = 90
            self.btnDelete.isHidden = false
            self.imgView_Chat.isHidden = false
            self.imageSelected = true
            let ht = self.view_FooterComment.bounds.size.height
            self.view_FooterComment.frame = CGRect(x: 0, y: kScreenSize.height - (ht + 90), width: (kScreenSize.width), height: ht + 90)
          //  self.viewChatImg.frame = CGRect(x: 0, y: self.view_FooterComment.frame.origin.y - 90, width: (kScreenSize.width), height: 90)
        }
        picker.dismiss(animated: true, completion: nil)
       
       
    }
}
extension MPChatViewController: UploadOptionsViewDelegate{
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
extension DateComponents: Comparable {
    public static func < (lhs: DateComponents, rhs: DateComponents) -> Bool {
        let now = Date()
        let calendar = Calendar.current
        return calendar.date(byAdding: lhs, to: now)! < calendar.date(byAdding: rhs, to: now)!
    }
}
 
