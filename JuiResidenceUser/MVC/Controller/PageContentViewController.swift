//
//  PageContentViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 24/11/22.
//

import UIKit

class PageContentViewController: UIViewController {
  
    var pageIndex: Int!
    var imageFile: String!
    var isToBlurBackground = false
    @IBOutlet weak var imageViewCoupon: UIImageView!
    @IBOutlet weak var imageViewBlur: UIImageView!
    @IBOutlet weak var bgView: UIView!
    var arrImages = [String]()
    var sliders = [SliderData]()
    var isToredirect = false
    var showDetail = false
    var parentVc: UIViewController!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.imageViewCoupon.contentMode = .scaleAspectFit
        self.setUpUI()
        if isToBlurBackground == true{
            let blurEffect = UIBlurEffect(style: UIBlurEffect.Style.dark)
            let blurEffectView = UIVisualEffectView(effect: blurEffect)
            blurEffectView.frame = view.bounds
            blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            bgView.addSubview(blurEffectView)
        }
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    @IBAction func actionShowPostImage(_ sender: UIButton){
        if showDetail == true{
            let imgPreviewVC = kStoryBoardMain.instantiateViewController(withIdentifier: "PhotoViewController") as! PhotoViewController
            let selectedIndex = self.pageIndex
            imgPreviewVC.arrayImages = arrImages//["\(self.filePath!)/" + defects.upload]
            imgPreviewVC.index = selectedIndex//sender.tag
            imgPreviewVC.modalPresentationStyle = .fullScreen
            self.present(imgPreviewVC, animated: false, completion: nil)
        }
        else if isToredirect == true{
            if self.sliders.count > 0{
                let data = self.sliders[self.pageIndex]
                if data.banner_url != ""{
                    let webVC = kStoryBoardMain.instantiateViewController(withIdentifier: "WebViewController") as! WebViewController
                    webVC.urlString = data.banner_url//"\(kImageFilePath)/" + doc.file
                    self.parentVc.navigationController?.pushViewController(webVC, animated: true)
      
                }
                else if data.banner_url_type == 2{
                    if data.module == "announcement"{
                        self.getAnnouncementDetails(id: "\(data.ref_id)")
                    }
                    else  if data.module == "key collection"{
                        self.getUnitTakeOverDetails(id: "\(data.ref_id)")
                    }
                    else  if data.module == "resident management"{
                        let detailTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "InvoiceDetailTableViewController") as! InvoiceDetailTableViewController
                        detailTVC.showPayment = false
                        detailTVC.invoiceId = Int(data.ref_id)
                        self.parentVc.navigationController?.pushViewController(detailTVC, animated: true)
                    }
                    else  if data.module == "defects"{
                        self.getDefectDetails(id: "\(data.ref_id)")
                    }
                    else  if data.module == "facility"{
                        self.getFacilityDetails(id:  "\(data.ref_id)")
                    }
                    else  if data.module == "feedback"{
                        self.getFeedbackDetails(id: "\(data.ref_id)")
                    }
                    else  if data.module == "vistor management"{
                        self.getVisitorDetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "eform_move_in_out"{
                        self.getMoveIODetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "eform_update_particulars"{
                        self.getParticularsDetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "eform_vehicle_iu"{
                        self.getVehicleRegDetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "eform_renovation"{
                        self.getRenovationDetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "eform_dooraccess_card"{
                        self.getDoorAccessDetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "eform_change_mailing_address"{
                        self.getUpdateAddressDetail(id:  Int(data.ref_id))
                    }
                    else  if data.module == "faceid"{
                        self.actionFaceRecognition(UIButton())
                    }
                    else  if data.module == "resichat"{
                        self.actionResiChat(id:  "\(data.ref_id)")
                    }
                    else  if data.module == "firbasechat"{
                        //   parent.getChatRoom(id:  notif.ref_id)
                        self.actionMarketPlaceChat(id:  "\(data.ref_id)")
                    }
                    else  if data.module == "marketplace"{
                        self.actionMarketPlaceDetail(id:  "\(data.ref_id)")
                    }
                    else if data.module == "resichat_warning"{
                        //self.showWarningToUser(type: notif)
                    }
                    else if data.module == "magazine"{
                        let magazineTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MagazineSummaryTableViewController") as! MagazineSummaryTableViewController
                        self.parentVc.navigationController?.pushViewController(magazineTVC, animated: true)
                    
                    }
                }
            }
        }
        
    }
    func actionMarketPlaceDetail(id:String){
        ActivityIndicatorView.show("Loading")
        
        let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0

        ApiService.mp_AdDetail(  parameters: ["user_id": userId, "id": id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                 if let response = (result as? AdDetailBase){
                   
                    
                     if response.response == 1 {
                         let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
                            
                        let ad = response.data
                         let infoVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPAdDetailsTableViewController") as! MPAdDetailsTableViewController
                         infoVC.ad = ad
                     infoVC.adType =  ad!.userdata.id == userId ? .Profile : .Buy
                         self.parentVc.navigationController?.pushViewController(infoVC, animated: true)
                             
                        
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
    func showWarningToUser(type: NotificationDataModal){
     //   self.warningAlert.showWarningInView(self.view_Background, title: "ResiChat Warning", message: type.message, buttonTitle: "Ok, I understand")
       
    }
    @IBAction func actionFaceRecognition(_ sender: UIButton){
        let faceRecognitionTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ViewFacesTableViewController") as! ViewFacesTableViewController
        self.parentVc.navigationController?.pushViewController(faceRecognitionTVC, animated: true)
      
    }
    @IBAction func actionMarketPlaceChat(id: String){
        let chatTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "MPChatViewController") as! MPChatViewController
        chatTVC.isFromChatNow = false
        chatTVC.chatId = id
        self.parentVc.navigationController?.pushViewController(chatTVC, animated: true)
   }
    @IBAction func actionResiChat(id: String){
       let invoiceSummaryTVC = kStoryBoardSubMenu.instantiateViewController(identifier: "ChatSummaryTableViewController") as! ChatSummaryTableViewController
        invoiceSummaryTVC.isToShowDetail = true
        invoiceSummaryTVC.ref_id = id
        self.parentVc.navigationController?.pushViewController(invoiceSummaryTVC, animated: true)
   }
    //MARK: Set Up UI
    func setUpUI(){
        if let url1 = URL(string: "\(kImageFilePath)/" + self.imageFile) {
           // self.imgView_Profile.af_setImage(withURL: url1)
            self.imageViewCoupon.af_setImage(
                withURL: url1,
                placeholderImage: UIImage(named: "loader"),
                filter: nil,
                imageTransition: .crossDissolve(0.2)) { img in
                    if !(img is UIImage) && self.imageFile != ""{
                       
                        self.downloadImage(from: url1)
                    }
                }
            
           
            
           
        }
        else{
            self.imageViewCoupon.image = UIImage(named: self.imageFile)
        }
        //self.imageViewCoupon.image = UIImage(named: self.imageFile)
        
        if isToBlurBackground == true{
            if let url1 = URL(string: "\(kImageFilePath)/" + self.imageFile) {
               // self.imgView_Profile.af_setImage(withURL: url1)
                self.imageViewBlur.af_setImage(
                    withURL: url1,
                    placeholderImage: UIImage(named: "loader"),
                    filter: nil,
                    imageTransition: .crossDissolve(0.2)) { img in
                        if !(img is UIImage) && self.imageFile != ""{
                           
                            self.downloadImage(from: url1)
                        }
                    }
                
               
                
               
            }
            else{
                self.imageViewCoupon.image = UIImage(named: self.imageFile)
            }
        }
       
    }
    func getData(from url: URL, completion: @escaping (Data?, URLResponse?, Error?) -> ()) {
        URLSession.shared.dataTask(with: url, completionHandler: completion).resume()
    }
    func downloadImage(from url: URL) {
      // print("Download Started")
       getData(from: url) { data, response, error in
           guard let data = data, error == nil else { return }
           print(response?.suggestedFilename ?? url.lastPathComponent)
          // print("Download Finished")
           // always update the UI from the main thread
           DispatchQueue.main.async() { [weak self] in
               self?.imageViewCoupon!.image = UIImage(data: data)
               self?.imageViewCoupon!.image = UIImage(data: data)
               
               
               if self?.isToBlurBackground == true{
                   self?.imageViewBlur!.image = UIImage(data: data)
               }
           }
       }
   }

    
    func getFacilityDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_FacilityDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FacilityDetailModalBase){
                    let facility = response.data.bookings
                    let facilityVC = kStoryBoardMain.instantiateViewController(identifier: "FacilityDetailsTableViewController") as! FacilityDetailsTableViewController
                    facilityVC.facility = facility
                    facilityVC.array_FacilityTypes = [response.data.types]
                    self.parentVc.navigationController?.pushViewController(facilityVC, animated: true)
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
    func getFeedbackDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_FeedbackDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? FeedbackDetailModalBase){
                    let feedback = response.data.bookings
                    let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "FeedbackDetailsTableViewController") as! FeedbackDetailsTableViewController
                    submittedDefectsVC.feedback = feedback
                    submittedDefectsVC.filePath = kImageFilePath
                    self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)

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
    func getUnitTakeOverDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_UnitTakeOverDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AppointmentDetailBase){
                    let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentDetailsTableViewController") as! AppointmentDetailsTableViewController
                    appointmentTVC.appointment = .unitTakeOver
                    appointmentTVC.appointmentData = response.data.booking
                    appointmentTVC.notes =  response.data.booking.property.takeover_notes
                    self.parentVc.navigationController?.pushViewController(appointmentTVC, animated: true)
               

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
    func getInspectionDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_InspectionDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? AppointmentDetailBase){
                    let appointmentTVC = kStoryBoardMain.instantiateViewController(identifier: "AppointmentDetailsTableViewController") as! AppointmentDetailsTableViewController
                    appointmentTVC.appointment = .jointInspection
                    appointmentTVC.appointmentData = response.data.booking
                    appointmentTVC.notes = response.data.booking.property.inspection_notes
                    self.parentVc.navigationController?.pushViewController(appointmentTVC, animated: true)
               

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
    func getDefectDetails(id: String){
        ActivityIndicatorView.show("Loading")
        ApiService.get_DefectDetails(parameters: ["booking_id": id ]) { status, result, error in
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let response = (result as? DefectDetailModalBase){
                    var defect = response.bookings
                    var subArray =  [SubmittedDefects] ()
                   for obj in response.lists{
                    subArray.append(obj.submissions)
                    }
                   defect?.submissions = subArray
                    let submittedDefectsVC = kStoryBoardMain.instantiateViewController(identifier: "SubmittedTableViewController") as! SubmittedTableViewController
                    submittedDefectsVC.defect = defect
                    submittedDefectsVC.filePath = kImageFilePath
                    submittedDefectsVC.lists = response.lists
                    self.parentVc.navigationController?.pushViewController(submittedDefectsVC, animated: true)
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
    func getAnnouncementDetails(id: String){
         ActivityIndicatorView.show("Loading")
         let userId =  UserInfoModalBase.currentUser?.data.user.id
         ApiService.get_AnnouncementDetails(parameters: ["user_id":userId ?? "0", "id": id ]) { status, result, error in
             ActivityIndicatorView.hiding()
             if status  && result != nil{
                 if let response = (result as? AnnouncementDetailModalBase){
                     if response.data != nil{
                         let announcement = response.data.details
                         let announcementDetailsVC = kStoryBoardMain.instantiateViewController(identifier: "AnnouncementDetailsTableViewController") as! AnnouncementDetailsTableViewController
                         announcementDetailsVC.announcement = announcement
                         self.parentVc.navigationController?.pushViewController(announcementDetailsVC, animated: true)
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
    func getVisitorDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_VisitorBookingDetail(parameters: ["user_id":userId, "book_id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let visitorBase = (result as? VisitorBookingModalBase){
                    let visitorData = visitorBase.booking
            
            
                        
                    let visitorsDetailsTVC = kStoryBoardMain.instantiateViewController(identifier: "VisitorsDetailsTableViewController") as! VisitorsDetailsTableViewController
                    visitorsDetailsTVC.visitorsData = visitorData
                    visitorsDetailsTVC.array_VisitingPurpose = visitorBase.purpose_lists
                    visitorsDetailsTVC.isToShowSuccess = false
                    visitorsDetailsTVC.filePath = visitorBase.file_path
                    visitorsDetailsTVC.property = visitorBase.property
                    self.parentVc.navigationController?.pushViewController(visitorsDetailsTVC, animated: true)
                       
                        
                   
                    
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
    //MARK: EFORMS
    func getMoveIODetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_MoveIODetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? MoveInOutSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                   
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "MoveIODetailsTableViewController") as! MoveIODetailsTableViewController
                        moveIODetailsTVC.moveInOutData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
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
    
    func getRenovationDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_RenovationDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? RenovationSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                   
                        let renovationDetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "RenovationDetailsTableViewController") as! RenovationDetailsTableViewController
                        renovationDetailsTVC.renovationData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(renovationDetailsTVC, animated: true)
                       
                    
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
    
    func getDoorAccessDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_DoorAccessDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? DoorAccessSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                   
                           
                        let doorAccessDetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "DoorAccessDetailsTableViewController") as! DoorAccessDetailsTableViewController
                        doorAccessDetailsTVC.doorAccessData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(doorAccessDetailsTVC, animated: true)
                       
                    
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
    func getVehicleRegDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_VehicleRegDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? VehicleRegSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                 
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "VehicleRegDetailsTableViewController") as! VehicleRegDetailsTableViewController
                        moveIODetailsTVC.vehicleRegData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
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
    func getParticularsDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_UpdateParticularsDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? UpdateParticularsSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
            
                    
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateParticularsDetailsTableViewController") as! UpdateParticularsDetailsTableViewController
                        moveIODetailsTVC.updateParticularsData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                   
                    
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
    

    func getUpdateAddressDetail(id: Int){
        ActivityIndicatorView.show("Loading")
        let userId =  UserInfoModalBase.currentUser?.data.user.id ?? 0
        ApiService.get_UpdateAddressDetail(parameters: ["user_id":userId, "id" : id], completion: { status, result, error in
           
            ActivityIndicatorView.hiding()
            if status  && result != nil{
                if let moveInOutDataBase = (result as? UpdateAddressSummaryBase){
                    let moveInOutData = moveInOutDataBase.data
                 
                   
                        
                        let moveIODetailsTVC = kStoryBoardeForms.instantiateViewController(identifier: "UpdateAddressTableViewController") as! UpdateAddressTableViewController
                        moveIODetailsTVC.updateAddressData = moveInOutData
                    self.parentVc.navigationController?.pushViewController(moveIODetailsTVC, animated: true)
                       
                        
                    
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
