//
//  Configs.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 01/08/21.
//

import Foundation
import UIKit

var kAccessToken = ""
let kBiometricEnabled  = "BiometricEnabled"
let APP_ID = "1582950240"

let kAppDelegate = UIApplication.shared.delegate as! AppDelegate
let kScreenSize = UIScreen.main.bounds.size
let kStoryBoardMain = UIStoryboard(name: "Main", bundle: nil)
let kStoryBoardeForms = UIStoryboard(name: "eForms", bundle: nil)
let kStoryBoardSubMenu = UIStoryboard(name: "SubMenu", bundle: nil)
let kUserDetails = "UserDetails"
let isDevelopment = false
let themeColor = UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)
let placeholderColor = UIColor(red: 162/255, green: 162/255, blue: 162/255, alpha: 1.0)
let textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
let IS_IPAD =  UIDevice.current.userInterfaceIdiom == .pad
var kCurrentUnitId = ""
var kCurrentUnit_Id = ""
var kArrayUnits = [UnitData]()
var kCurrentUnit: UnitData!
var kCurrentUnitName = ""






let singapore_path = isDevelopment ?
"https://aerea.panzerplayground.com/api/v8/" :
"https://myaereahome.com/api/v8/"
let malaysia_path = isDevelopment ?
"https://dev.myaereahome.com.my/api/v8/" :
"https://myaereahome.com.my/api/v8/"

let visitorpath_singapore = isDevelopment ?  "https://visitors.panzerplayground.com/api/v8/" : "https://visitor.myaereahome.com/api/v8/"
let visitorpath_malaysia = "https://visitor.myaereahome.com.my/api/v8/"

let imagepath_malaysia =  isDevelopment ? "https://dev.myaereahome.com.my/storage/" :"https://myaereahome.com.my/storage/app/"
let imagepath_singapore = isDevelopment ? "https://aerea.panzerplayground.com/storage/app/" :"https://myaereahome.com/storage/app/"

let visitorimagepath_malaysia =  isDevelopment ? "https://dev.myaereahome.com.my/storage/app" :"https://myaereahome.com/storage/app/"

let visitorimagepath_singapore = isDevelopment ? "http://visitors.panzerplayground.com/storage/app" :"https://myaereahome.com/storage/app/"



var kBaseUrl = countrySelected == .singapore ? singapore_path : malaysia_path

var kBaseUrl_Visitors                = countrySelected == .singapore ? visitorpath_singapore : visitorpath_malaysia

var kImageFilePath          = countrySelected == .singapore ? imagepath_singapore : imagepath_malaysia
var kImageFilePath_Visitors          =  countrySelected == .singapore ? visitorimagepath_singapore : visitorimagepath_malaysia

var firestorePath_singapore = isDevelopment ? "chats_staging" : "chats_live"
var firestorePath_malaysia =  isDevelopment ? "my_chats_staging" : "my_chats_live"

var FIRESTORE_CHAT_PATH = countrySelected == .singapore ? firestorePath_singapore : firestorePath_malaysia

struct API {
    static let kRetrieveInfo            = "retrieveInfoApi"
    static let kLogin                   = "verifyLoginApi"
    static let kUserRegister = "userRegistration"
    static let kGetPropertyLists                  = "getPropertiesArray"
    static let kGetBlocksLists                  = "propertyBlockArray"
    static let kGetBlockUnitLists                  = "blockUnitArray"
    static let kGetCountryLists                  = "getCountriesArray"
    static let kGetuserRolesLists                  = "userRolesArray"
    static let kGetRegUserRolesLists                  = "regRolesArray"
    static let kSwitchUnit = "switchunit"
    static let kSGetwitchId = "getSwitchId"
    static let kGetUnitList = "getunitlist"
    static let kForgetPassword = "forgotPassword"
    static let kResendOtp = "resendOtpApi"
    static let kGetTerms            = "getTermAndCondion"
    static let kGetNotificationSettings            = "getPushNotificationSettings"
    static let kUpdateNotificationSettings            = "UpdatePushNotificationSettings"
    static let kSetPassword             = "setPasswordApi"
    static let kUpdatePassword          = "updatePassword"
    static let kUpdateProfilePicture          = "updatePicture"
    static let kUploadChatImage        = "chatAttachmentAPI"
    static let kUpdateFacePicture          = "FacialRegPicAdd"
    static let kDeleteFacePicture          = "FacialRegPicDelete"
    static let kUpdateDefectSignature          = "updatesingnature"
    static let kUpdateDefectInspectionSignature          = "inspectionsingnature"
    static let kUpdateHandoverInspectionSignature          = "handoversingnature"
    static let kUpdateAddress          = "updateProfile"
    static let kVerifyOTP               = "verifyOtpApi"
    static let kGetAppstoreVersionInfo             = "getiosversion"
    static let kGetUserInfo             = "getUserinfo"
    static let kGetAnnouncement         = "getAnnouncement"
    static let kGetNotification         = "notifications"
    static let kUpdateNotification        = "update_notification"
    static let kGetUpcomingEvents         = "upcomingEvents"
    static let kGetDashboardinfo         = "dashboardmenu"
    static let kGetUserthinmooinfo         = "getUserthinmooinfo"
    static let kGetInbox                 = "inboxMessage"
    static let kUpdateInboxViewStatus        = "update_inbox"
    static let kCheckUnitTakeOver       = "checkUnitTakeover"
    static let kCheckJointInspection    = "checkJointInspection"
    static let kBookkUnitTakeOver       = "bookunittakeover"
    static let kBookkJointInspection    = "bookjointinspection"
    static let kBookFinalInspection    = "bookfinalinspection"
    static let kCheckUnitTakeOverTimeSlots       = "gettakeovertimeslots"
    static let kCheckFacilityTimeSlots       = "getfacilitytimeslots"
    static let kCheckJointInspectionTimeSlots    = "getinspectiontimeslots"
    static let kGetDefectsList          = "getDefectslist"
    static let kCheckFinalInspectionAvailability = "checkfinalinspection"
    static let kGetDefectsType          = "getDefectstype"
    static let kSubmitDefects          = "submitdefects"
    static let kGetDefectsLocation      = "getDefectslocation"
    static let kGetFeedbackCategory     = "getFeedbackoption"
    static let kSubmitFeedback          = "submitfeedbacks"
    static let kGetFeedbackList          = "getfeedbacklist"
    static let kGetFacilityList          = "getfacilitybooking"
    static let kGetFacilityType          = "getfacilitiestype"
    static let kGetFaceSubmissionType          = "FacialRegPicOption"
    static let kAddFaceSubmission         = "FacialRegPicAdd"
    static let kBookFacility          = "bookfacility"
    static let kCreateOPNCustomer          = "opn_account_creation"
    static let kgetOPNCustomer          = "opn_retrive_customer_info"
    static let kAttachCustomerCard          = "opn_attach_card_customer"
    
    static let kUpdateCustomerDefaultCard          = "opn_update_default_card"
    static let kDestroyCustomerCard          = "opn_destroy_card"
    
    static let kValidateBooking          = "faciltybookingvalidation"
    static let kFacilityDetail          = "facilitydetail"
    static let kCancelFacility          = "cancelfacilitybooking"
    static let kFeedbackDetail          = "feedbackdetail"
    static let kAnnouncementDetail          = "announcementdetail"
    static let kDefectDetail          = "defectdetail"
    static let kUnitTakeOvertDetail          = "takeoverapptdetails"
    static let kInspectionDetail          = "inspectionapptdetails"
    static let kUpdateAnnouncementReadStatus          = "announcementstatusupdated"
    static let kEnquiry                 = "enquiry"
    static let kgetCondoCategory         = "getdocumentcategories"
    static let kgetCondoCategoryFiles                 = "getcategoryfiles"
    static let kgetDocumentType         = "getDocumentType"
    static let kResidentFileUpload        = "residentFileUpload"
    static let kResidentFileUploadDetail        = "residentFileUploadDetail"
    static let kGetUploadedList       = "getUploadedlist"
    static let kHistoryLog       = "loginHistoryLogs"
    static let kLogoutHistoryLogs       = "logoutHistoryLogs"
    static let kVisitingPurpose       = "visitingPurpose"
    static let kVisitorRegSummary       = "visitorRegSummary"
    static let kVisitorBookingInfo       = "visitorBookingInfo"
    static let kVisitorRegisitration       = "visitorRegisitration"
    static let kCancelVisitorInvite       = "visitorBookingCancel"
    static let kVisitorInvite       = "visitorSendInvite"
    static let kValidateVisitorCount       = "visitorRegValidation"
    
    static let keFormSubmittedList = "eformsubmittedlists"
    static let keFormSubmittedListSearch = "eformsubmittedsearchlists"
    static let keFormList = "eformslists"
    static let keFormDetail = "eformsettingdetail"
    static let keFormFileTypeList = "eformRegVehicleFileCat"
    static let keFormMoveIO = "eformMovingIO"
    static let keFormRenovation = "eformRenovation"
   
    static let keFormRenovationEndDate = "HackingworkEnddate"
    static let keFormDoorAccess = "eformDooraccess"
    static let keFormVehicleIU = "eformRegVehicleIU"
    static let keFormMailingAddress = "eformChangeAddress"
    static let keFormPatriculars = "eformUpdateParticulars"
    
    static let keFormMoveIODetail = "eformMovingIOInfo"
    static let keFormRenovationDetail = "eformRenovationInfo"
    static let keFormDoorAccessDetail = "eformDooraccessInfo"
    static let keFormVehicleIUDetail = "eformRegVehicleIUInfo"
    static let keFormMailingAddressDetail = "eformAddressInfo"
    static let keFormPatricularsDetail = "eformParticularsInfo"
    
    static let kGetThinmooDeviceLists                 = "UserBluetoothDevices"
    static let kGetThinmooDeviceLists_Remote                 = "UserRemoteDevices"
    static let kInsertThinmooRecord                 = "InsertBluetoothOpenRecord"
    static let kInsertCallUnitThinmooRecord                 = "InsertCallUnitRecord"
    static let kGetThinmooToken       = "getaccesstoken"
    static let kRemoteDoorOpen       = "RemoteDoorOpen"
    
    static let kUserAllDevices       = "UserAllDevices"
    
    static let kGetInvoiceList          = "invoices"
    static let kFilterInvoiceList          = "filter_invoice"
    static let kCheckInvoiceType          = "getqrcode"
    static let kGetInvoiceDetail          = "viewinvoice"
    static let kUploadPaymentScreenshot   = "payment_screenshot"
    static let kPayInvoice              = "kPayInvoice"
    
    static let kAddFavourite          = "add_favmenu"
    static let kRemoveFavourite          = "delete_favmenu"
    static let kGetBookingList          = "bookinglists"
    
    //Chatterbox
    static let kGetTermsStatus             = "chatterbox_tnc_status"
    static let kGetTermsText             = "chatterbox_tnc"
    static let kAcceptTerms             = "chatterbox_accept_tnc"
    static let kGetChatterboxList             = "chatterboxlist"
    static let kGetChatterboxCategories             = "chatterbox_category"
    static let kGetChatterboxDetail         = "chatterboxdetail"
    static let kDeleteChatterboxPost         = "chatterboxdelete"
    
    static let kSubmitChatterboxComment         = "chatterboxcomment"
    static let kSubmitChatterboxReport         = "chatterboxreport"
    static let kReportChatterboxComment         = "chatterboxcommentreport"
    static let kDeleteChatterboxComment       = "chattercommentdelete"
    static let kCreateChatterboxPost         = "chatterboxsubmit"
    static let kBlockChatterboxUser         = "chatterblockuser"
    static let kUnBlockChatterboxUser         = "chatterunblockuser"
    static let kGetBlockedList         = "chatteruserlists"
    
    //Market Place
    static let kMP_GetAdTypes             = "MpAdsTypes"
    static let kMP_SendChatNotif             = "chatReplyNotification"
    static let kMP_GetAdCondition            = "MpAdsConditions"
    static let kMP_SubmitAds             = "MpAdsSubmit"
    static let kMP_UpdateAd             = "MpAdsUpdate"
    static let kMP_AdDetail             = "MpAdsItemDetail"
    static let kMP_SearchAds         = "MpAdsList"
    static let kMP_LikedAds         = "MpAdsLikeList"
    static let kMP_MyAds         = "MpAdsMyList"
    static let kMP_GroupAds         = "MpGroupList"
    static let kMP_DeleteAds         =  "MpAdsDelete"
    static let kMP_ReportAd         = "MpAdsReport"
    static let kMP_RevertAdReport         = "MpAdsReportRevert"
    static let kMP_BlockAdsUser         =  "MpAdsBlockUser"
    static let kMP_UnblockAdsUser         =  "MpAdsUnblockUser"
    static let kMP_LikeAd         =  "MpAdsLike"
    static let kMP_UnlikeAd         =  "MpAdsUnLike"
    static let kMP_MarkasSold         =  "MpAdsMarkAsSold"
    static let kMP_MarkasUnSold         =  "MpAdsMarkAsUnsold"
    static let kMP_DeleteAdImage         = "MpAdsDeleteImage"
    static let kMP_AddAdImage         = "MpAdsAddImage"
    static let kMP_UpdateAdImage         = "MpAdsUpdateImage"
    static let kMP_RegisterInterest         = "MpGroupRegister"
    static let kMP_UnregisterInterest         = "MpGroupUnregister"
    static let kMP_GetBlockedList         = "MpAdsBlockedUserLists"
    static let kMP_UnBlockUser         = "MpAdsUnblockUser"
    
    //Address Book
    static let kGetContactList         = "ContactLists"
    static let kSearchContactList         = "SearchContact"
    static let kAddContact        = "AddContact"
    static let kUpdateContact         = "EditContact"
    static let kDeleteContact      = "DeleteContact"
    static let kDecrypt    = "decryptstring"
    
    //Magazines
    static let kGetMagazineList      = "MagazineLists"
    
    //User Tutorial
    static let kGetUserGuideList      = "UserGuideLists"
}

enum Appointment{
    case unitTakeOver
    case jointInspection
    case facility
    case finalInspection
}

enum CountrySelected{
    case malaysia
    case singapore
}

var countrySelected : CountrySelected!
let kThinmooAppId = "ThinmooAppId"
let kPropertyId = "PropertypId"
let kThinmooDeviceSn = "ThinmooDeviceSerialNo"
let kThinmooDeviceName = "ThinmooDeviceName"
let kThinmooDeviceMacAddress = "ThinmooDeviceMac"
let kThinmooDeviceEKey = "ThinmooAppEKey"
let kThinmooDeviceModelValue = "ThinmooDeviceModelValue"
let KMarketPlace_TermsShown = "MPTermsAccept"
let KShortcutInfoShown = "ShortcutInfoShown"
let kCountrySelected = "CountrySelected"



let kAnnouncement = "Announcement"
let kUnitTakeOver = "Key Collection"
let kJointInspection = "Defect Inspection"
let kDefect = "Defects"
let kFacilities = "Facilities Booking"
let kFeedback = "Feedback"
let kFacilityType = "Facility Type"
let kCondoDocuments = "Condo Documents"
let kUserManagement = "User Management"
let kSite = "Site Configurations"
let kModule = "Module Configuration"
let kRole = "Role Management"
let kUnit = "Unit Management"
let kMenu = "Menu Management"
let kFeedbackOptions = "Feedback Options"
let kProperty = "Property Management"
let kResidentsFileUpload = "Resident's File Upload"
let kCondoDocument = "Condo Document"
let kFileUpload = "File Upload"
let kFAQ  = "Frequently Asked Questions"
let kPayment  = "Invoices"
let kMarketPlace  = "Market Place"
let kSettings  = "Settings"
let kLogout  = "Logout"

let kVisitorManagement  = "Visitor Management"
let kEFormSubmissions  = "Submitted E-Forms"//"Eform Submissions"
let kBluetooth  = "Bluetooth Door Open"
let kDoorOpen  = "Door Open"
let kFacialRecognition  = "Facial Recognition"
let kContactUs = "Contact Us"
let kProfile = "Profile"
let kFAQ_Type = "FAQType"
let kFAQ_Content = "FAQContent"
let kFAQ_Question = "Question"
let kFAQ_Answer = "Answer"
var OMISE_PUBLIC_KEY = "pkey_test_5tu0ppmlg1eux07cc2a"
let OMISE_SECRET_KEY = "skey_test_5tjerj87it41si83ps4"


let USER_INFO = "savedUserInfo"
let UNIT_INFO = "savedUnitInfo"

let ALLDEVICES_INFO = "savedAllDevicesInfo"
let ALLDEVICES_EXPIRY = "alldevicesExpiry"



let arr_FAQ = [kProfile :
                [[kFAQ_Question:"How do I create an account?",kFAQ_Answer:"Accounts are created by the Managing Agent of the property. Once your account has been created, you will then be informed by the Managing Agent."],
                [kFAQ_Question:"I’ve received an invitation from my property’s managing agent to download Aerea Home App. How do I login?",kFAQ_Answer:"Once you have launched the app and accepted the terms & conditions, enter your registered email address to receive the OTP for verification. Once OTP has been verified, you will be asked to set your login password, which will be used for subsequent logins."],
                [kFAQ_Question:"I’ve lost my password, how do I reset it?",kFAQ_Answer:"You can reset your password by tapping on “Forget Password” on the login page. You will be asked to enter your registered email to receive an OTP for verification. Once verified, you will then be able to set a new password."],
                [kFAQ_Question:"Can I change my password after setting it for the first time?",kFAQ_Answer:"Yes, you can change your password under Settings."],
                [kFAQ_Question:"Can I change my mailing address?",kFAQ_Answer:"Yes, you can change your mailing address under Settings."]],
                
                kUnitTakeOver : [[kFAQ_Question:"How many appointments can I book?",kFAQ_Answer:"You are allowed to book only 1 appointment."],
                [kFAQ_Question:"How do I reschedule / cancel an appointment?",kFAQ_Answer:"Kindly contact the managing agent via the contact provided with the invitation letter to download and install Aerea Home Mobile App. You can book a new appointment only after the managing agent has cancelled your appointment from their system."]],
    kDefect : [[kFAQ_Question:"How many defects list can I submit?",kFAQ_Answer:"We understand that not all defects are identified on a single visit, thus there are currently no restrictions on how many defects list a unit can submit."],
    [kFAQ_Question:"How do I view my submitted defect list?",kFAQ_Answer:"Once you have submitted a defect list, you will receive a notification in your INBOX. Clicking on that notification will bring you to the submitted defect list.\nYou may also click on the Defects List icon  on your dashboard which will bring you to the summary page where all the previously submitted defects list will be shown there."],
    [kFAQ_Question: "How do I differentiate the defects lists that I have submitted?",kFAQ_Answer:"Each submitted defects list comes with a Ticket No and the date that the list was submitted for easy reference."],
    [kFAQ_Question:"Can I amend a list that was previously submitted?",kFAQ_Answer:"Unfortunately, you can’t. We recommend that you submit a new list so that the defects can be tracked more efficiently."],
    [kFAQ_Question:"I have submitted a defects list by mistake. How do I delete it?",kFAQ_Answer:"Kindly contact the managing agent to do so."]],
    
    kJointInspection : [[kFAQ_Question:"How many appointments can I book?",kFAQ_Answer:"You are allowed to book only 1 appointment."],
    [kFAQ_Question:"How do I reschedule / cancel an appointment?",kFAQ_Answer:"Kindly contact the managing agent to do so. You can book a new appointment only after the managing agent has cancelled your appointment from their system."]],

    kFeedback : [[kFAQ_Question:"How do I submit a feedback?",kFAQ_Answer:"You can do so by tapping on the Feedback icon  on your dashboard and follow the steps below to submit your feedback.\nStep 1: Tap on “+ NEW FEEDBACK” button\nStep 2: Choose the feedback category\nStep 3: Upload a photo (if any)\nStep 4: Enter the subject and your feedback.\nStep 5: Tap on Submit to send your feedback."]],
    
    kFacilities : [[kFAQ_Question:"How do I book a facility?",kFAQ_Answer:"You can do so by tapping on the Facilities Booking icon on your dashboard and follow the steps below to book a facility.\nStep 1: Tap on “+ NEW BOOKING” button\nStep 2: Choose the facility that you want to book\nStep 3: Select a date for your booking.\nStep 4: Choose from the available timeslot (The timeslot will be White if it’s available and Grey if it’s taken.\nStep 5: Tap on Submit to send your booking"],[kFAQ_Question:"How do I reschedule / cancel my booking?",kFAQ_Answer:"Kindly contact the managing agent to reschedule / cancel your booking. Do note that to rescheduling of booking is subject to the availability of the facility."]],
    
    kCondoDocument: [[kFAQ_Question:"Where are my downloaded files?",kFAQ_Answer:"For IOS, you will be asked to choose the location to download the file to.\n"
]],
    kFileUpload : [[kFAQ_Question:"How do I upload file(s)?",kFAQ_Answer:"You can do so by tapping on the File upload icon in the expanded bottom menu and follow the steps below to upload file(s).\nStep 1: Tap on “+ NEW UPLOAD” button\nStep 2: Choose the category of the file that you are uploading\nStep 3: Choose the file that you want to upload\nStep 4: Tap on “ADD FILE” if you have another file to upload.\nStep 5: Enter any notes or messages to be sent with the files (Optional)*\nStep 6: Tap on Submit to send your files."
],[kFAQ_Question:"I have uploaded some application forms. How do I view the status of my applications?",kFAQ_Answer:"You may view the status from the summary page by tapping on the File upload icon in the expanded bottom menu. In the summary page, status of all the files uploaded are shown there. There will be a red circle on the right side of the table if your condo management has updated the status or remarks. Tap on the “eye” icon to view the remarks"]],
 
    
    

    
] as [String : Any]
extension String {
    var trimmingTrailingSpaces: String {
        if let range = rangeOfCharacter(from: .whitespacesAndNewlines, options: [.anchored, .backwards]) {
            return String(self[..<range.lowerBound]).trimmingTrailingSpaces == nil ? self : String(self[..<range.lowerBound]).trimmingTrailingSpaces
            
        }
        return self
    }
}
extension UIViewController{
    func getData(data: String) -> String{
        return data == "" ? "-" : data
    }
}
