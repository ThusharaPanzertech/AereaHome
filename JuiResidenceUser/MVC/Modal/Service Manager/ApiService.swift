//
//  ApiService.swift
//  LumiereStaff
//
//  Created by Panzer Tech Pte Ltd on 30/10/19.
//  Copyright © 2019 test.com. All rights reserved.
//

import Foundation
import Alamofire
import OrderedCollections
class ApiService{
    static let sharedInstance = ApiService()
    
    var isTaskRunning = Bool()
    var progressHandler: ((_ isRunning:Bool,_ progress:Progress?,_ error:Error?) -> Void)?
    typealias completionHandler = (_ status:Bool, _ result:AnyObject?,_ error:NSError?)->Void
    typealias progressClosure = (_ status:Progress)->Void
    //MARK:  **********  SIGN IN USER *****
    static func retrieve_User_Info(email:String, completion:@escaping completionHandler)
    {
        
        let requestUrl = "\(kBaseUrl)"+"\(API.kRetrieveInfo)?email=\(email)"
        ServiceManager.sharedInstance.getMethodAlamofire_With_Header(requestUrl, parameters:[:], isToRefresh: false) { status, response, error in
              if status
              {
                  let data = response?.data
                  do{
                      let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                      
                      let loginModal = try VerifyEmailModal(result as! [String : Any])
                      completion(true,loginModal as AnyObject,nil)
                  }catch let error {
                      print(error)
                      completion(false,nil,error as NSError)
                  }
              }
              else
              {
                  completion(status,nil,error)
              }
       }
        
    }
    //MARK:  **********  INSERT BLUETOOTH THINMOO RECORD *****
    static func insert_thinmooRecord(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kInsertThinmooRecord, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ThinmooRecordBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func getPropertyLists(completion:@escaping completionHandler)
    {
        
        let requestUrl = "\(kBaseUrl)"+"\(API.kGetPropertyLists)"
        ServiceManager.sharedInstance.getMethodAlamofire_With_Header(requestUrl, parameters:[:], isToRefresh: false) { status, response, error in
              if status
              {
                  let data = response?.data
                  do{
                      let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                      
                      let loginModal = try PropertyListModal(result as! [String : Any])
                      completion(true,loginModal as AnyObject,nil)
                  }catch let error {
                      print(error)
                      completion(false,nil,error as NSError)
                  }
              }
              else
              {
                  completion(status,nil,error)
              }
       }
        
    }
    static func get_BlocksList(parameters:[String:Any], completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kGetBlocksLists, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let enquiryModal = try PropertyListModal(result as! [String : Any])
                    completion(true,enquiryModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
    }
    static func get_BlockUnitsList(parameters:[String:Any], completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kGetBlockUnitLists, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let enquiryModal = try PropertyListModal(result as! [String : Any])
                    completion(true,enquiryModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
    }
    static func get_CountriesList( completion:@escaping completionHandler)
    {
        
        let requestUrl = "\(kBaseUrl)"+"\(API.kGetCountryLists)"
        ServiceManager.sharedInstance.getMethodAlamofire_With_Header(requestUrl, parameters:[:], isToRefresh: false) { status, response, error in
              if status
              {
                  let data = response?.data
                  do{
                      let result = try JSONSerialization.jsonObject(with: data!, options: []) as?  [String: Any]
                      
                    /*  if let jsonDictionary = try JSONSerialization.jsonObject(with: data!, options: []) as? [String: Any] {

                                // Create an OrderedDictionary from the standard dictionary
                                var orderedDict = OrderedDictionary<String, Any>()
                                var countryDict = OrderedDictionary<String, String>()
                          
                                for (key, value) in jsonDictionary {
                                    orderedDict[key] = value
                                }

                                print("Ordered Dictionary: \(orderedDict)")
                                // Accessing elements by key
                          if let value1 = orderedDict["data"] as? [String: Any] {
                              for (key, value) in value1 {
                                  countryDict[key] = value as! String
                              }
                              print("country Dictionary: \(countryDict)")
                                }
                                // Accessing elements by index (if needed)
                                if orderedDict.elements.indices.contains(0) {
                                    print("First element: \(orderedDict.elements[0].key): \(orderedDict.elements[0].value)")
                                }
                            } else {
                                print("Failed to cast JSON object to [String: Any].")
                            }
                      */
                      
                      let loginModal = try PropertyListModal(result as! [String : Any])
                      completion(true,loginModal as AnyObject,nil)
                  }catch let error {
                      print(error)
                      completion(false,nil,error as NSError)
                  }
              }
              else
              {
                  completion(status,nil,error)
              }
       }
        
    }
    static func get_UserRolesList(isRegistration:Bool, completion:@escaping completionHandler)
    {
        let service = isRegistration ? "\(API.kGetRegUserRolesLists)" : "\(API.kGetuserRolesLists)"
        let requestUrl = "\(kBaseUrl)" + service
        ServiceManager.sharedInstance.getMethodAlamofire_With_Header(requestUrl, parameters:[:], isToRefresh: false) { status, response, error in
              if status
              {
                  let data = response?.data
                  do{
                      let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                      
                      let loginModal = try PropertyListModal(result as! [String : Any])
                      completion(true,loginModal as AnyObject,nil)
                  }catch let error {
                      print(error)
                      completion(false,nil,error as NSError)
                  }
              }
              else
              {
                  completion(status,nil,error)
              }
       }
        
    }
    static func send_Enquiry(parameters:[String:Any], completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kEnquiry, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let enquiryModal = try EnquiryResponseModal(result as! [String : Any])
                    completion(true,enquiryModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
    }
    //MARK:  **********  RESENDS OTP USER *****
    static func resendOtp_User(parameters:[String:Any], completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kResendOtp, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try VerifyEmailModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
    }
    //MARK:  **********  GET OTP USER *****
    static func getOtp_User(parameters:[String:Any], completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kForgetPassword, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try VerifyEmailModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
    }
    //MARK:  **********  GET TERMS AND CONDITIONS *****
    static func getTerms_User_With(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetTerms, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try TermsModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  GET NOTIFICATION SETTINGS *****
    static func getNotificationSettings(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetNotificationSettings, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try NotificationSettingsModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func updateNotificationSettings(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateNotificationSettings, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try NotificationSettingsModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  SET PASSWORD *****
    static func setPassword_User_With(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
   //     let requestUrl = "\(kBaseUrl)"+"\(API.kLogin)?email=\(email)&password=\(password)"
        
        ServiceManager.sharedInstance.postMethod(API.kSetPassword, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try LoginModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  UPDATE PROFILE PICTURE *****
    static func updatePicture_User_With(profilePic: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if profilePic != nil{
        datas.append(profilePic!)
        }
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUpdateProfilePicture, path: "picture", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try LoginModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
       
    }
    //MARK:  **********  UPDATE PASSWORD *****
    static func updatePassword_User_With(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdatePassword, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try LoginModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  UPDATE ADDRESS *****
    static func updateAddress_User_With(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateAddress, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try LoginModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  UPLOAD CHAT IMAGE *****
    static func uploadChatImage(facePic: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if facePic != nil{
        datas.append(facePic!)
        }
        
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUploadChatImage, path: "attachment_image", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let responseModal = try ChatImageUploadModal(result as! [String : Any])
                    completion(true,responseModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
       
    }
    //MARK:  **********  UPDATE FACE PICTURE *****
    static func updateFacePicture_User_With(facePic: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if facePic != nil{
        datas.append(facePic!)
        }
        
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUpdateFacePicture, path: "picture", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let responseModal = try FaceUpdateModal(result as! [String : Any])
                    completion(true,responseModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
       
    }
    
    //MARK:  **********  DELETE FACE PICTURE *****
    static func deleteFacePicture_User_With( parameters:[String:Any],completion:@escaping completionHandler)
    {
       
        
        ServiceManager.sharedInstance.postMethod(API.kDeleteFacePicture, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let responseModal = try FaceUpdateModal(result as! [String : Any])
                    completion(true,responseModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
       
    }
    //MARK:  **********  SIGN IN USER *****
    static func login_User_With(email:String, password: String,completion:@escaping completionHandler)
    {
        
   //     let requestUrl = "\(kBaseUrl)"+"\(API.kLogin)?email=\(email)&password=\(password)"
        
        ServiceManager.sharedInstance.postMethod(API.kLogin, parameter: ["email":email,"password":password]) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try LoginModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    static func verify_otp(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kVerifyOTP, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try OTPValidateModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
   
    //MARK:  **********  GET USER INFO *****
    static func get_User_With(userId: String,completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetUserInfo, parameter: ["user_id":userId]) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try UserInfoModalBase(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  GET  SWITCH ID *****
    static func get_SwitchId(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kSGetwitchId, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let userBase = try GetSwitchIdBase(result as! [String : Any])
                    completion(true,userBase as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  SWITCH UNIT *****
    static func switch_Unit(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kSwitchUnit, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let userBase = try SwitchUnitBase(result as! [String : Any])
                    completion(true,userBase as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_UnitList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kGetUnitList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let userBase = try UnitListBase(result as! [String : Any])
                    completion(true,userBase as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  GET INBOX FOR USER *****
    static func get_Inbox(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetInbox, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InboxModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func update_InboxViewStatus(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateInboxViewStatus, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InboxUpdateBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET DASHBOARD MENU FOR USER *****
    static func get_DashboardInfo(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetDashboardinfo, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DashboardInfoModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET THINMOO INFO FOR USER *****
    static func get_ThinmooInfo(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetUserthinmooinfo, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ThinmooInfoModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET UPCOMING EVENTS FOR USER *****
    static func get_Upcoming(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetUpcomingEvents, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try UpcomingModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET ANNOUNCEMENTS FOR USER *****
    static func get_Announcement(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetAnnouncement, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AnnouncementModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    //MARK:  **********  GET NOTIFICATIONS FOR USER *****
    static func get_NotificationSummary(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetNotification, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try NotificationBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func update_NotificationStatus(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateNotification, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try NotificationUpdateBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  CHECK APPOINTMENT FOR USER *****
    static func check_Appointment(type: Appointment,parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  type == .unitTakeOver ? API.kCheckUnitTakeOver : API.kCheckJointInspection
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AppointmentModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  BOOK APPOINTMENT FOR USER *****
    static func book_Appointment(type: Appointment,parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  type == .unitTakeOver ? API.kBookkUnitTakeOver :
        type == .finalInspection  ? API.kBookFinalInspection :
        API.kBookkJointInspection
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try BookAppointmentModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  CHECK APPOINTMENT TIMESLOTS *****
    static func check_AppointmentTimeSlots(type: Appointment,parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  type == .unitTakeOver ? API.kCheckUnitTakeOverTimeSlots : type == .jointInspection ? API.kCheckJointInspectionTimeSlots :
        type == .finalInspection ? API.kCheckJointInspectionTimeSlots :
        API.kCheckFacilityTimeSlots
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AppointmentTimeSlotModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET DEFECTS LIST FOR USER *****
    static func get_DefectsList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetDefectsList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DefectsListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  CHECK FINAL INSPECTION AVAILABILITY FOR USER *****
    static func check_finalInspectionAvailability(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kCheckFinalInspectionAvailability, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FinalInspectionAvailabilityBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  BOOK FINAL INSPECTION *****
    static func book_finalInspection(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kCheckFinalInspectionAvailability, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FinalInspectionAvailabilityBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET FACILITY LIST FOR USER *****
    static func get_FacilityList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetFacilityList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FacilityListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func cancel_FacilityBooking(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kCancelFacility, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FacilityDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET FEEDBACK LIST FOR USER *****
    static func get_FeedbackList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetFeedbackList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FeedbackListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    
    //MARK:  **********  GET FEEDBACK CATEGORY *****
   static func get_FeedbackCategory(parameters:[String:Any],completion:@escaping completionHandler)
   {
       
       
       ServiceManager.sharedInstance.postMethod(API.kGetFeedbackCategory, parameter: parameters) { status, response, error in
           if status
           {
               let data = response?.data
               do{
                   let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                   
                   let response =  try FeedbackTypeModalBase(result as! [String : Any])
                   completion(true,response as AnyObject,nil)
               }catch let error {
                   print(error)
                   completion(false,nil,error as NSError)
               }
           }
           else
           {
               completion(status,nil,error)
           }
       }
       
       
    
   }
    //MARK:  **********  SUBMIT FEEDBACK FOR USER *****
    static func submit_Feedback(files:[Data]?,parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.kSubmitFeedback
        
        ServiceManager.sharedInstance.postMethodAlamofire_With_Multiple_Data(API.kSubmitFeedback, with: parameters, imagedatas: files) { (status, result, error) in
            if status
            {
                let data = result?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try SubmitFeedbackModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
            
        }
        
    }
        
        /*
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try SubmitFeedbackModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
 
        }
        */
        
     
    
//MARK:  **********  SUBMIT DEFECTS FOR USER *****
static func submit_Defects(files:[[String:Any]]?,parameters:[String:Any],completion:@escaping completionHandler)
{
    
    
    
    ServiceManager.sharedInstance.postMethodAlamofire_With_Multiple_Data1(API.kSubmitDefects, with: parameters, imagedatas: files) { (status, result, error) in
        if status
        {
            let data = result?.data
            do{
                let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                
                let response =  try SubmitDefectModalBase(result as! [String : Any])
                completion(true,response as AnyObject,nil)
            }catch let error {
                print(error)
                completion(false,nil,error as NSError)
            }
        }
        else
        {
            completion(status,nil,error)
        }
        
    }
    
    
    
    
    
 
}
    //MARK:  **********  GET DEFECTS LOCATION FOR USER *****
    static func get_DefectsType(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetDefectsType, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DefectsTypeModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET DEFECTS LIST FOR USER *****
    static func get_DefectsLocation(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetDefectsLocation, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DefectsLocationModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
   
    
    
    //MARK:  **********  GET FACILITIES TYPE FOR USER *****
    static func get_FacilitiesType(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetFacilityType, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FacilityTypeModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_FaceSubmissionType(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetFaceSubmissionType, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceSubmissionOptionsModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    //MARK:  **********  CREATE OPN CUSTOMER *****
    static func create_OPNCustomer(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kCreateOPNCustomer, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try OPNCreateCustomerBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func get_OPNCustomer(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kgetOPNCustomer, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try OPNCustomerBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func attachCard_OPNCustomer(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kAttachCustomerCard, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try OPNAttachCustomerCardBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func setDefaultCard_OPNCustomer(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateCustomerDefaultCard, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try OPNCustomerBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func destroyCard_OPNCustomer(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kDestroyCustomerCard, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try OPNCustomerBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    //MARK:  **********  BOOK Facility FOR USER *****
    static func book_Facility(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kBookFacility, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try BookFacilityModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    
    static func validate_Booking(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kValidateBooking, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ValidateBookingModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    
    //MARK:  **********  DETAILS API *****
    static func get_FacilityDetails(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kFacilityDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FacilityDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_DefectDetails(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kDefectDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DefectDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_FeedbackDetails(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kFeedbackDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FeedbackDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func get_AnnouncementDetails(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kAnnouncementDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AnnouncementDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_UnitTakeOverDetails(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kUnitTakeOvertDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AppointmentDetailBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_InspectionDetails(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod(API.kInspectionDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AppointmentDetailBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_VisitorBookingDetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.kVisitorBookingInfo
        ServiceManager.sharedInstance.postMethod_Visitor(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try VisitorBookingModalBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func update_AnnouncementViewStatus(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateAnnouncementReadStatus, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AnnouncementStatusUpdate(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    
    
    //MARK:  ********** CONDO DOCUMENTS *****
    //MARK:  ***************************************
    static func get_CondoCategory(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kgetCondoCategory, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try CondoCategoryBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    static func get_CondoCategoryFiles(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kgetCondoCategoryFiles, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try CondoCategoryFilesBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    
    //MARK:  ********** FORM UPLOAD  *****
    //MARK:  ***************************************
    static func get_DocumentType(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kgetDocumentType, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try CondoCategoryBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func submit_Files(files:[[String:Any]]?,parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        
        ServiceManager.sharedInstance.postMethodAlamofire_With_MultipleFile_Data(API.kResidentFileUpload, with: parameters, imagedatas: files) { (status, result, error) in
            if status
            {
                let data = result?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try SubmitFileBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
            
        }
        
        
        
        
        
     
    }
    
    static func get_FormsList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetUploadedList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FormsListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_ResidentFileDetail(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kResidentFileUploadDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ResidentFileBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func loginHistoryLogs(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kHistoryLog, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try LoginHistoryLog(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func logoutHistoryLogs(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kLogoutHistoryLogs, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try LoginHistoryLog(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  VISITOR MANAGEMENT *****
   static func get_visitingPurpose(parameters:[String:Any],completion:@escaping completionHandler)
   {
       
       
       ServiceManager.sharedInstance.postMethod_Visitor(API.kVisitingPurpose, parameter: parameters) { status, response, error in
           if status
           {
               let data = response?.data
               do{
                   let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                   
                   let response =  try VisitingPurposeModalBase(result as! [String : Any])
                   completion(true,response as AnyObject,nil)
               }catch let error {
                   print(error)
                   completion(false,nil,error as NSError)
               }
           }
           else
           {
               completion(status,nil,error)
           }
       }
       
       
    
   }
    //MARK:  **********  GET VISITORS LIST FOR USER *****
    static func get_visitorRegSummary(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod_Visitor(API.kVisitorRegSummary, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try VisitorListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  SUBMIT VISITORS LIST FOR USER *****
    static func submit_VisitorsList( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod_Visitor(API.kVisitorRegisitration, parameter: parameters) { (status, result, error) in
            if status
            {
                let data = result?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try SubmitVisitorBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
            
        }
        
     
    }
//    static func submit_VisitorsList(qrFiles:[[String:Any]]?, parameters:[String:Any],completion:@escaping completionHandler)
//    {
//
//        ServiceManager.sharedInstance.postMethodAlamofire_With_MultipleQR_Data(API.kVisitorRegisitration, with: parameters, imagedatas: qrFiles) { (status, result, error) in
//            if status
//            {
//                let data = result?.data
//                do{
//                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
//
//                    let response =  try SubmitVisitorBase(result as! [String : Any])
//                    completion(true,response as AnyObject,nil)
//                }catch let error {
//                    print(error)
//                    completion(false,nil,error as NSError)
//                }
//            }
//            else
//            {
//                completion(status,nil,error)
//            }
//
//        }
//
//
//    }
    
    
    //MARK:  **********  VALIDATE VISITOR COUNT *****
    static func validate_VisitorCount(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod_Visitor(API.kValidateVisitorCount, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try VisitorCountModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  SEND VISITOR INVITE *****
    static func send_VisitorInvite(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod_Visitor(API.kVisitorInvite, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try VisitorInviteModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    //MARK:  **********  CANCEL VISITOR INVITE *****
    static func cancel_VisitorInvite(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod_Visitor(API.kCancelVisitorInvite, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try CancelVisitorInviteModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func updateDefect_Signature_With(signature: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if signature != nil{
        datas.append(signature!)
        }
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUpdateDefectSignature, path: "signature", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let responseModal = try SignatureUpdateModal(result as! [String : Any])
                    completion(true,responseModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func updateDefect_InspectionSignature_With(signature: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if signature != nil{
        datas.append(signature!)
        }
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUpdateDefectInspectionSignature, path: "signature", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let responseModal = try SignatureUpdateModal(result as! [String : Any])
                    completion(true,responseModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    static func updateDefect_HandoverSignature_With(signature: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if signature != nil{
        datas.append(signature!)
        }
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUpdateHandoverInspectionSignature, path: "signature", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let responseModal = try SignatureUpdateModal(result as! [String : Any])
                    completion(true,responseModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    
    //MARK:  ********** EFORMS *****
    //MARK:  ***************************************
    static func get_eformlist(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.keFormList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try eFormListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_eformDetail(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.keFormDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try eFormDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_eformFileTypes(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.keFormFileTypeList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try eFormFileTypeListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func submit_MoveInOut(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.keFormMoveIO, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MoveInOutBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    static func submit_Renovation(parameters:[String:Any],datas: [Data],fileData: [[String:Any]]?,completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethodAlamofire_With_MultipleFile_DataAndImages(API.keFormRenovation, with: parameters, imagedata: datas, imagedatas: fileData, completion:
                                                                                          
                                                                                            {status, response, error in
        
        
//        postMethod_UploadSignature(API.keFormRenovation,  parameter: parameters, imagedata: datas) { status, response, error in
       
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try RenovationBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        })
    }
    static func submit_DoorAccess(parameters:[String:Any],datas: [Data],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod_UploadSignature(API.keFormDoorAccess,  parameter: parameters, imagedata: datas) { status, response, error in
       
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DoorAccessBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func submit_VehicleIU(parameters:[String:Any],imagedatas: [Data], datas: [[String:Any]],completion:@escaping completionHandler)
    {

        ServiceManager.sharedInstance.postMethodAlamofire_With_MultipleFile_DataAndImages(API.keFormVehicleIU, with: parameters, imagedata: imagedatas, imagedatas: datas, completion:
                                                                                            { status, response, error in
       
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DoorAccessBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        })
    }
    static func submit_MailingAddress(parameters:[String:Any],datas: [Data],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod_UploadSignature(API.keFormMailingAddress,  parameter: parameters, imagedata: datas) { status, response, error in
       
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MailingAddressBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func submit_Particulars(parameters:[String:Any],datas: [Data],completion:@escaping completionHandler)
    {
        
        ServiceManager.sharedInstance.postMethod_UploadSignature(API.keFormPatriculars,  parameter: parameters, imagedata: datas) { status, response, error in
       
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ParticularsBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    static func get_EFormSummary(isToSearch: Bool, parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormSubmittedList
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try EFormSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func search_EFormSummary( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormSubmittedListSearch
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try EFormSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_MoveIODetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormMoveIODetail
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try MoveInOutSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_RenovationDetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormRenovationDetail
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try RenovationSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_DoorAccessDetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormDoorAccessDetail
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try DoorAccessSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_VehicleRegDetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormVehicleIUDetail
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try VehicleRegSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_UpdateAddressDetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormMailingAddressDetail
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try UpdateAddressSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_UpdateParticularsDetail( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormPatricularsDetail
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try UpdateParticularsSummaryBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    static func get_RenovationHackingEndDate (parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service =  API.keFormRenovationEndDate
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    var response : AnyObject!
                    
                        response =  try RenovationHackingBase(result as! [String : Any]) as AnyObject
                    
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    //MARK:  **********  GET AUTHORIZED DEVICE LISTS FOR USER *****
    static func get_AllUserDevices(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service = API.kUserAllDevices
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                   
                    let response =  try AllDeviceListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                   
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_AuthorizedDevices(isBluetooth: Bool, parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        let service = isBluetooth ? API.kGetThinmooDeviceLists : API.kGetThinmooDeviceLists_Remote
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    if isBluetooth{
                    let response =  try DeviceListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                    }
                    else{
                        let response =  try RemoteDeviceListModalBase(result as! [String : Any])
                        completion(true,response as AnyObject,nil)
                        
                    }
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  INSERT CALL UNIT THINMOO RECORD *****
    static func insert_callUnitThinmooRecord(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kInsertCallUnitThinmooRecord, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ThinmooRecordBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  ********** GET THINMOO ACCESS TOKEN *****
    static func getThinmooAccessToken(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kGetThinmooToken, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ThinmooTokenBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  ********** GET THINMOO ACCESS TOKEN *****
    static func openRemoteDoor(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kRemoteDoorOpen, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try RemoteDoorOpenBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    //MARK:  **********  GET INVOICE LIST FOR USER *****
    static func get_InvoiceList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetInvoiceList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InvoiceListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
       static func filter_Invoices(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kFilterInvoiceList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InvoiceSearchModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
     
        }
        
        
     
    }
    //MARK:  **********  CHECK INVOICE TYPE FOR USER *****
    static func check_InvoiceType(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kCheckInvoiceType, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InvoiceTypeModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func pay_Invoice(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kPayInvoice, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InvoiceTypeModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  GET INVOICE DETAIL FOR USER *****
    static func get_InvoiceDetail(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetInvoiceDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try InvoiceDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  UPLOAD PAYMENT SCREENSHOT *****
    static func uploadPaymentScreenshot(profilePic: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if profilePic != nil{
        datas.append(profilePic!)
        }
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kUploadPaymentScreenshot, path: "screenshot", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try UploadScreenshotModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
       
    }
    
    //MARK:  **********  ADD TO FAVOURITES *****
    static func addToFavourites(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kAddFavourite, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try EnquiryResponseModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //MARK:  **********  REMOVE FROM FAVOURITES*****
    static func removeFromFavourites(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kRemoveFavourite, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try EnquiryResponseModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    //MARK:  **********  GET BOOKING LIST FOR USER *****
    static func get_BookingList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetBookingList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try BookingListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
   
    
    
    //MARK:  **********  CHATTERBOX APIS *****
    static func get_TermsStatus(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetTermsStatus, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try TermsStatusBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func get_TermsText(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetTermsText, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try TermsTextBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func accept_Terms(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kAcceptTerms, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AcceptTermsBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func get_ChatterboxCategories(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetChatterboxCategories, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ChatterboxCategoryModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func get_Chatterboxlists(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetChatterboxList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ChatterboxListModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func get_ChatterboxDetail(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetChatterboxDetail, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ChatterboxDetailModalBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    //thus
    static func create_ChatterboxPost(attachment: Data?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        var datas = [Data]()
        if attachment != nil{
        datas.append(attachment!)
        }
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kCreateChatterboxPost, path: "upload_1", parameter: parameters, imagedata: datas) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let loginModal = try FaceUpdateModal(result as! [String : Any])
                    completion(true,loginModal as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
       
    }
    static func delete_ChatterboxPost(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kDeleteChatterboxPost, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func delete_ChatterboxComment(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kDeleteChatterboxComment, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    static func submit_ChatterboxComment(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kSubmitChatterboxComment, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ChatterboxCommentBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func block_ChatterboxUser(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kBlockChatterboxUser, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func unblock_ChatterboxUser(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUnBlockChatterboxUser, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func unblock_MarketPlaceUser(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kMP_UnBlockUser, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_BlockedList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetBlockedList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ChatterboxBlockedListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func get_MarketPlaceBlockedList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kMP_GetBlockedList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MarketPlaceBlockedListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func submit_ChatterboxReport(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kSubmitChatterboxReport, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func report_ChatterboxComment(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kReportChatterboxComment, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    
    
    
    
    //MARK:  **********  MARKETPLACE APIS *****
    //MARK:  **********  Send Chat Notification *****
    static func mp_sendChatNotification(service:String, parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try VerifyEmailModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Ads Types *****
    static func mp_getAdTypes_Condition(service:String, parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AdsTypeBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
  
    //MARK:  ********** Submit Ads *****
    static func mp_SubmitAd(files:[[String:Any]]?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethodAlamofire_With_Multiple_Data1(API.kMP_SubmitAds, with: parameters, imagedatas: files) { (status, result, error) in
            if status
            {
                let data = result?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AdSubmitBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
            
        }
}
  
    static func mp_UpdateAd( parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kMP_UpdateAd, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try AdSubmitBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}

    
       static func mp_AdDetail( parameters:[String:Any],completion:@escaping completionHandler)
       {
           
           
           ServiceManager.sharedInstance.postMethod(API.kMP_AdDetail, parameter: parameters) { status, response, error in
               if status
               {
                   let data = response?.data
                   do{
                       let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                       
                       let response =  try AdDetailBase(result as! [String : Any])
                       completion(true,response as AnyObject,nil)
                   }catch let error {
                       print(error)
                       completion(false,nil,error as NSError)
                   }
               }
               else
               {
                   completion(status,nil,error)
               }
           }
   }
   
    //MARK:  **********  Get My Ads List *****
    static func get_MyAdsList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_MyAds, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MyAdsListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    
    //MARK:  **********  Get / Search Ads List *****
    static func get_AdsList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kMP_SearchAds, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MyAdsListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Get My Liked Ads List *****
    static func get_MyLikedAdsList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_LikedAds, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MyAdsListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Get Interest Group Ads List *****
    static func get_InterestGroupAdsList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_GroupAds, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MyAdsListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    
    //MARK:  **********  Delete Market Place Ad *****
    static func delete_MyAd(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_DeleteAds, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Delete Market Place Ad Image *****
    static func delete_MyAdImage(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_DeleteAdImage, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Add Market Place Ad Image *****
    static func add_MyAdImage(imagedata:[Data]?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kMP_AddAdImage, path: "upload", parameter: parameters, imagedata: imagedata) { status, response, error in
            
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Update Market Place Ad Image *****
    static func update_MyAdImage(imagedata:[Data]?, parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod_UploadData1(API.kMP_UpdateAdImage, path: "upload", parameter: parameters, imagedata: imagedata) { status, response, error in
            if status
            {
       
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Report Market Place Ad *****
    static func report_Ad(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_ReportAd, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    //MARK:  **********  Block Market Place Ad User *****
    static func block_AdUser(parameters:[String:Any],completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethod(API.kMP_BlockAdsUser, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    
    //MARK:  **********  Like/Unlike Ad User *****
    static func toggle_AdLikeStatus(isToLike: Bool,parameters:[String:Any],completion:@escaping completionHandler)
    {
        let service = isToLike ? API.kMP_LikeAd : API.kMP_UnlikeAd
        
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    
    //MARK:  **********  Sold/Unsold Ad  *****
    static func toggle_AdSoldStatus(isSold: Bool,parameters:[String:Any],completion:@escaping completionHandler)
    {
        let service = isSold ? API.kMP_MarkasSold : API.kMP_MarkasUnSold
        
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    
    //MARK:  **********  Register/Unregister Ad Interest *****
    static func toggle_AdRegistereStatus(isToRegister: Bool,parameters:[String:Any],completion:@escaping completionHandler)
    {
        let service = isToRegister ? API.kMP_RegisterInterest : API.kMP_UnregisterInterest
        
        ServiceManager.sharedInstance.postMethod(service, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
}
    
    //MARK:  **********  Address Book *****
    static func get_AddressBookList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetContactList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ContactListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func search_AddressBookList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kSearchContactList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try ContactListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func add_Contact(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kAddContact, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func update_Contact(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kUpdateContact, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func delete_Contact(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kDeleteContact, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try FaceUpdateModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    static func getDecryptedString(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kDecrypt, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DecryptedModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    static func chargeFacility(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kDecrypt, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try DecryptedModal(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
        
        
     
    }
    
    //MARK:  ********** MAGAZINE LIST *****
    //MARK:  ***************************************
    static func get_MagazineList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetMagazineList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try MagazineListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    
    //MARK:  ***************************************
    static func get_UserGuideList(parameters:[String:Any],completion:@escaping completionHandler)
    {
        
        
        ServiceManager.sharedInstance.postMethod(API.kGetUserGuideList, parameter: parameters) { status, response, error in
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try UserGuideListBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        }
    }
    
    static func submit_UserRegister(parameters:[String:Any],datas: [Data],fileData: [[String:Any]]?,completion:@escaping completionHandler)
    {
        ServiceManager.sharedInstance.postMethodAlamofire_With_MultipleFile_DataAndImages_register(API.kUserRegister, with: parameters, imagedata: datas, imagedatas: fileData, completion:
                                                                                          
                                                                                            {status, response, error in
        
        
//        postMethod_UploadSignature(API.keFormRenovation,  parameter: parameters, imagedata: datas) { status, response, error in
       
            if status
            {
                let data = response?.data
                do{
                    let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
                    
                    let response =  try RenovationBase(result as! [String : Any])
                    completion(true,response as AnyObject,nil)
                }catch let error {
                    print(error)
                    completion(false,nil,error as NSError)
                }
            }
            else
            {
                completion(status,nil,error)
            }
        })
    }
    
}

/*   ServiceManager.sharedInstance.getMethodAlamofire_With_Header(requestUrl, parameters:[:], isToRefresh: false) { status, response, error in
       if status
       {
           let data = response?.data
           do{
               let result = try JSONSerialization.jsonObject(with: data!, options: []) as? NSDictionary
               
               let loginModal = try LoginModal(result as! [String : Any])
               completion(true,loginModal as AnyObject,nil)
           }catch let error {
               print(error)
               completion(false,nil,error as NSError)
           }
       }
       else
       {
           completion(status,nil,error)
       }
}*/

