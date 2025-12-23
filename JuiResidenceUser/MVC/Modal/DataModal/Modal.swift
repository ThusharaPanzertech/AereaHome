//
//  Modal.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 03/08/21.
//

import Foundation
import Tailor
import OrderedCollections

struct VerifyEmailModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    var auth_token = ""
    init(_ map: [String : Any]) throws {
        auth_token <- map.property("auth_token")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct RegDataModal: SafeMappable {
    var id = 0
    var company_name = ""
    var country_name = ""
    var name = ""
    var building = ""
    var unit = ""
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        company_name <- map.property("company_name")
        country_name <- map.property("country_name")
        name <- map.property("name")
        building <- map.property("building")
        unit <- map.property("unit")
    }
}
struct PropertyListModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    var data = [RegDataModal]()
   
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        data <- map.relations("data")
       
        
        
  }
}
struct EnquiryResponseModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    
    init(_ map: [String : Any]) throws {
        
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct LoginModal: SafeMappable {
    var message:String = ""
    var auth_token = ""
    var response: Int = 0
    var user_id: Int = 0
    var user: Int = 0
    
    init(_ map: [String : Any]) throws {
        user <- map.property("user")
        auth_token <- map.property("auth_token")
        user_id <- map.property("user_id")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct OTPValidateModal: SafeMappable {
    var message:String = ""
    var access_token = ""
    var response: Int = 0
   
    
    init(_ map: [String : Any]) throws {
        access_token <- map.property("access_token")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct TermsModal: SafeMappable {
    var message:String = ""
    var response = 0
    var file_path: String = ""
    var data: Terms!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        file_path <- map.property("file_path")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct Terms: SafeMappable {
    var id = 0
    var status = 0
    var file: String = ""
    
    init(_ map: [String : Any]) throws {
        file <- map.property("file")
        id <- map.property("id")
        status <- map.property("status")
    }
}
struct NotificationSettingsModal: SafeMappable {
    var message:String = ""
    var response = 0
    var data: NotificationSettings!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct NotificationSettings: SafeMappable {
    var id = 0
    var user_id = 0
    var user_info_id = 0
    var unit_no = 0
    var announcement = 0
    var key_collection = 0
    var defect = 0
    var feedback = 0
    var facility = 0
    var resident_management = 0
    var visitor_management = 0
    var face_id_upload = 0
    var resident_file_upload = 0
    var eforms = 0
    var resichat = 0
    var marketplace = 0
   
    
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        id <- map.property("id")
        user_info_id <- map.property("user_info_id")
        unit_no <- map.property("unit_no")
        announcement <- map.property("announcement")
        key_collection <- map.property("key_collection")
        defect <- map.property("defect")
        feedback <- map.property("feedback")
        facility <- map.property("facility")
        resident_management <- map.property("resident_management")
        visitor_management <- map.property("visitor_management")
        face_id_upload <- map.property("face_id_upload")
        resident_file_upload <- map.property("resident_file_upload")
        eforms <- map.property("eforms")
        resichat <- map.property("resichat")
        marketplace <- map.property("marketplace")
    }
}
struct FaceUpdateModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    var result: Int = 0
    
    init(_ map: [String : Any]) throws {
        result <- map.property("result")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct DecryptedModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    var result: String = ""
    
    init(_ map: [String : Any]) throws {
        result <- map.property("result")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct ChatImageUploadModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    var data: ChatImageUploadData!
    var file_path = ""
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        file_path <- map.property("file_path")
        response <- map.property("response")
    }
}
struct ChatImageUploadData: SafeMappable {
    var user_id:String = ""
    var chat_room_id = ""
    var attachment_image = ""
    
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        chat_room_id <- map.property("chat_room_id")
        attachment_image <- map.property("attachment_image")
    }
}
struct SignatureUpdateModal: SafeMappable {
    var message:String = ""
    var response: Int = 0
    var result: Int = 0
    
    init(_ map: [String : Any]) throws {
        result <- map.property("result")
        message <- map.property("message")
        response <- map.property("response")
    }
}

//MARK: ************ INBOX **********
struct InboxModalBase: SafeMappable {
    var data:InboxModal!
   
    var message:String = ""
    var response:Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct InboxModal: SafeMappable {
    
    var inboxMessage:[InboxMessage] = []
    var inboxType:NSDictionary!
    
    init(_ map: [String : Any]) throws {
        inboxMessage <- map.relations("messages")
        inboxType <- map.property("types")
  }
}
struct InboxMessage: SafeMappable {
    
    var id:Int = 0
    var account_id:Int = 0
    var user_id:Int = 0
    var ref_id:Int = 0
    var type:Int = 0
    var view_status:Int = 0
    
    var title:String = ""
    var message:String = ""
    var created_at:String = ""
    var updated_at:String = ""
    var deleted = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        ref_id <- map.property("ref_id")
        type <- map.property("type")
        title <- map.property("title")
        message <- map.property("message")
        view_status <- map.property("view_status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        deleted <- map.property("deleted")
  }
}
struct AnnouncementStatusUpdate: SafeMappable {
    var message:String = ""
    var response:Bool!
    
    
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
//MARK: ****************** ANNOUNCEMENT DETAIL ***************
struct AnnouncementDetailModalBase: SafeMappable {
    var data:AnnouncementDetailModal!
    var message:String = ""
    var response:Int!
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct AnnouncementDetailModal: SafeMappable {
    var details:ViewStatusList!
    
    
    init(_ map: [String : Any]) throws {
        details <- map.relation("details")
        
    }
}
//MARK: ************** UPCOMING EVENTS ********
struct UpcomingModalBase: SafeMappable {
    var data:UpcomingModal!
   
    var message:String = ""
    var response:Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct UpcomingModal: SafeMappable {
    
    var events:[UpcomingEvents] = []
    var types:NSDictionary!
    
    init(_ map: [String : Any]) throws {
        events <- map.relations("events")
        types <- map.property("types")
  }
}
struct UpcomingEvents: SafeMappable {
    
    var id:Int = 0
    var account_id:Int = 0
    var user_id:Int = 0
    var ref_id:Int = 0
    var type:Int = 0
    
    
    var title:String = ""
    var message:String = ""
    var booking_date:String = ""
    var booking_time:String = ""
    var status:Int = 0
    
    
    var created_at:String = ""
    var updated_at:String = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        ref_id <- map.property("ref_id")
        type <- map.property("type")
        title <- map.property("title")
        message <- map.property("message")
        booking_time <- map.property("booking_time")
        booking_date <- map.property("booking_date")
        status <- map.property("status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
  }
}
//MARK: ************** NOTIFICATION ********
struct NotificationBase: SafeMappable {
   // var announcements:[AnnouncementModal] = []
  //  var lists:[ViewStatusList] = []
    var data:[NotificationDataModal] = []
    var msg:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct NotificationDataModal: SafeMappable {
 
  
    var type:String = ""
    var date:String = ""
    var title:String = ""
    var message:String = ""
    var status:Int!
    var ref_id : String = ""
    var refIdStr : String = ""
    var refIdInt = 0
    var id:Int!
    var deleted = 0
    init(_ map: [String : Any]) throws {
       

        id <- map.property("id")
        refIdStr <- map.property("ref_id")
        refIdInt <- map.property("ref_id")
        ref_id = refIdStr == "" ? "\(refIdInt)" : refIdStr
        status <- map.property("status")
        type <- map.property("type")
        message <- map.property("message")
        title <- map.property("title")
        date <- map.property("date")
        status <- map.property("status")
        deleted  <- map.property("deleted")
    }
}
struct NotificationUpdateBase: SafeMappable {
  
    var data:NotificationUpdateModal!
    var msg:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relation("data")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct NotificationUpdateModal: SafeMappable {
 
  
   
    var title:String = ""
    var message:String = ""
    var status:Int!
    var ref_id:Int!
    var user_id:Int!
    var account_id:Int!
    var id:Int!
    
    init(_ map: [String : Any]) throws {
       

        id <- map.property("id")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        ref_id <- map.property("ref_id")
        status <- map.property("status")
       
        message <- map.property("message")
        title <- map.property("title")
       
        status <- map.property("status")
        
    }
}
struct InboxUpdateBase: SafeMappable {
  
    var data:InboxUpdateModal!
    var msg:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relation("data")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct InboxUpdateModal: SafeMappable {
 
  
   
    var title:String = ""
    var message:String = ""
    var status:Int!
    var type:Int!
    var view_status:Int!
    var event_status:Int!
    
    var ref_id:Int!
    var user_id:Int!
    var account_id:Int!
    var id:Int!
    
    init(_ map: [String : Any]) throws {
       

        id <- map.property("id")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        ref_id <- map.property("ref_id")
        status <- map.property("status")
       
        message <- map.property("message")
        title <- map.property("title")
       
        status <- map.property("status")
        
        type <- map.property("type")
        view_status <- map.property("view_status")
        event_status <- map.property("event_status")
        
    }
}
//MARK: ************** ANNOUNCEMENT ********
struct AnnouncementModalBase: SafeMappable {
   // var announcements:[AnnouncementModal] = []
  //  var lists:[ViewStatusList] = []
    var record:[AnnouncementRecordModal] = []
    var file_path:String = ""
    var message:String = ""
    var response:Bool!
    
    init(_ map: [String : Any]) throws {
       
        record <- map.relations("record")
        file_path <- map.property("file_path")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct ViewStatusList: SafeMappable {
    var id:Int = 0
    var a_id:Int = 0
    var status:Int = 0
    var user_id:Int = 0
    var view_status:Int = 0
   
    var announcement:AnnouncementModal!
    var created_at:String = ""
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        a_id <- map.property("a_id")
        status <- map.property("status")
        user_id <- map.property("user_id")
        view_status <- map.property("view_status")
        announcement <- map.relation("announcement")
        created_at <- map.property("created_at")
    }
}

struct AnnouncementRecordModal: SafeMappable {
    var list:ViewStatusList!
    
    
    
    init(_ map: [String : Any]) throws {
        list <- map.relation("list")
  }
}
struct AnnouncementModal: SafeMappable {
    var id:Int = 0
    var title:String = ""
    var document:String = ""
    var notes:String = ""
    var upload:String = ""
    var roles:String = ""
    var created_at:String = ""
    var updated_at:String = ""
    
    var upload_2 = ""
    var upload_3 = ""
    var upload_4 = ""
    var upload_5 = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        title <- map.property("title")
        document <- map.property("document")
        notes <- map.property("notes")
        upload <- map.property("upload")
        upload_2 <- map.property("upload_2")
        upload_3 <- map.property("upload_3")
        upload_4 <- map.property("upload_4")
        upload_5 <- map.property("upload_5")
        roles <- map.property("roles")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
  }
}
//MARK: ****************** FACILITY DETAIL ***************
struct FacilityDetailModalBase: SafeMappable {
    var data:FacilityDetailModal!
    var message:String = ""
    var response:Int!
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct FacilityDetailModal: SafeMappable {
    var bookings:FacilityListModal!
    var types:FacilityTypeModal!
    var card_info: OmiseCardInfo!
    
    init(_ map: [String : Any]) throws {
        bookings <- map.relation("booking")
        types <- map.relation("type")
        card_info <- map.relation("card_info")
        
    }
}
//MARK: ****************** FACILITY LIST ***************
struct FacilityListModalBase: SafeMappable {
    var data:FacilityModal!
    var message:String = ""
    var response:Bool!
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct FacilityModal: SafeMappable {
    var bookings:[FacilityListModal] = []
    var types:NSDictionary!
    
    
    init(_ map: [String : Any]) throws {
        bookings <- map.relations("bookings")
        types <- map.property("types")
        
    }
}

struct FacilityListModal: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var type_id:Int = 0
    var user_id:Int = 0
    var unit_no:Int = 0
    var view_status:Int = 0
    var status:Int = 0
    var booking_date:String = ""
    var booking_time:String = ""
    var reason:String = ""
    var card_brand = ""
    var card_last_digits  = 0
    
    var payment_status = 0
    var refund_status = 0
    var deposit_payment_status = 0
    var opn_charge_id = ""
    var opn_card_id = ""
    var booking_fee = ""
    var deposit_fee = ""
    var refund_amount = ""
    var capture_amount = ""
 var payment_required = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        deposit_payment_status <- map.property("deposit_payment_status")
        card_brand  <- map.property("card_brand")
        card_last_digits <- map.property("card_last_digits")
        account_id <- map.property("account_id")
        type_id <- map.property("type_id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        status <- map.property("status")
        booking_date <- map.property("booking_date")
        booking_time <- map.property("booking_time")
        view_status <- map.property("view_status")
        reason <- map.property("reason")
        
        
          opn_charge_id <- map.property("opn_charge_id")
          opn_card_id <- map.property("opn_card_id")
          booking_fee <- map.property("booking_fee")
          deposit_fee <- map.property("deposit_fee")
          refund_amount <- map.property("refund_amount")
          capture_amount <- map.property("capture_amount")
          
          refund_status <- map.property("refund_status")
          payment_status <- map.property("payment_status")
        payment_required <- map.property("payment_required")
  }
}
//MARK: ****************** FEEDBACK DETAIL ***************
struct FeedbackDetailModalBase: SafeMappable {
    var data:FeedbackDetailModal!
    var message:String = ""
    var response:Bool!
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct FeedbackDetailModal: SafeMappable {
    var bookings:FeedbackListModal!
    
    
    init(_ map: [String : Any]) throws {
        bookings <- map.relation("booking")
        
    }
}
//MARK: ****************** FEEDBACK LIST ***************
struct FeedbackListModalBase: SafeMappable {
    var data:[FeedbackListModal] = []
    var file_path: String = ""
    var status: String = ""
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        file_path <- map.property("file_path")
        status <- map.property("status")
        
    }
}
struct FeedbackListModal: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var ticket:String = ""
    var fb_option:Int = 0
    var upload_1:String = ""
    var upload_2:String = ""
    var notes:String = ""
    var subject:String = ""
    var user_id:Int = 0
    var status:Int = 0
    var view_status:Int = 0
    var remarks:String = ""
    var created_at:String = ""
    var updated_at:String = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        ticket <- map.property("ticket")
        fb_option <- map.property("fb_option")
        upload_1 <- map.property("upload_1")
        subject  <- map.property("subject")
        upload_2 <- map.property("upload_2")
        notes <- map.property("notes")
        view_status <- map.property("view_status")
        user_id <- map.property("user_id")
        status <- map.property("status")
        remarks <- map.property("remarks")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
  }
}
struct FeedbackTypeModalBase: SafeMappable {
    var data = [FeedbackType]()
    var message:String = ""
    var response:Bool!
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct FeedbackType: SafeMappable {
    var id:Int = 0
    var feedback_option:String = ""
    var status:Int = 0
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        status <- map.property("status")
        feedback_option <- map.property("feedback_option")
    }
}
struct SubmitDefectModalBase: SafeMappable {
    var data:SubmitDefect!
    var message: String = ""
    var response: Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("result")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct SubmitDefect: SafeMappable {
    var user_id: String = ""
    var id: Int!
    
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        id <- map.property("id")
        
    }
}
struct SubmitFeedbackModalBase: SafeMappable {
    var data:SubmitFeedbackModal!
    var message: String = ""
    var response: Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("result")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}

struct SubmitFeedbackModal: SafeMappable {
    
    var user_id:Int = 0
    var fb_option:String = ""
    var notes:String = ""
    var account_id:Int = 0
    var ticket:String = ""
    var updated_at:String = ""
    var id:Int = 0
    var created_at:String = ""
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        fb_option <- map.property("fb_option")
        notes <- map.property("notes")
        account_id <- map.property("account_id")
        ticket <- map.property("ticket")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
    }
}
struct DefectsTypeModalBase: SafeMappable {
    var data = [DefectsType]()
    var message:String = ""
    var response:Bool!
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct DefectsType: SafeMappable {
    var id:Int = 0
    var defect_type:String = ""
    var status:Int = 0
    var location_id = 0
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        defect_type <- map.property("defect_type")
        status <- map.property("status")
        location_id <- map.property("location_id")
    }
}
struct DefectsLocationModalBase: SafeMappable {
    var data = [DefectsLocation]()
    var message:String = ""
    var response:Bool!
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct DefectsLocation: SafeMappable {
    var id:Int = 0
    var defect_location:String = ""
    var status:Int = 0
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        defect_location <- map.property("defect_location")
        status <- map.property("status")
    }
}
//MARK: ****************** APPOINTMENT DETAIL ***************
struct AppointmentDetailBase: SafeMappable {
    var data:AppointmentDetail!
    var message:String = ""
    var response:Bool!
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct AppointmentDetail: SafeMappable {
    var booking:AppointmentModal!
    var notes:String = ""
    
    init(_ map: [String : Any]) throws {
        booking <- map.relation("booking")
        notes <- map.property("notes")
        
    }
}
//MARK: ****************** APPOINTMENT ***************
struct AppointmentModalBase: SafeMappable {
    var data:AppointmentModal!
    var status: String = ""
    var notes:String = ""
   
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        status <- map.property("status")
        notes <- map.property("notes")
      
    }
}
struct PropModal: SafeMappable {
    var takeover_notes = ""
    var inspection_notes = ""
    init(_ map: [String : Any]) throws {
        takeover_notes <- map.property("takeover_notes")
        inspection_notes <- map.property("inspection_notes")
    }
}
struct AppointmentModal: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var user_id:Int = 0
    var unit_no:Int = 0
    var appt_date:String = ""
    var appt_time:String = ""
    var nricid_1:String = ""
    var nricid_2:String = ""
    var status:Int = 0
    var notification_status:Int = 0
    var reason:String = ""
    var notes:String = ""
    var created_at:String = ""
    var updated_at:String = ""
    var property: PropModal!
    var def_id:Int = 0
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        def_id <- map.property("def_id")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        appt_date <- map.property("appt_date")
        appt_time <- map.property("appt_time")
        nricid_1 <- map.property("nricid_1")
        nricid_2 <- map.property("nricid_2")
        status <- map.property("status")
        notification_status <- map.property("notification_status")
        reason <- map.property("reason")
        notes <- map.property("notes")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        property <- map.relation("perperty_info")
    }
}
struct BookAppointmentModalBase: SafeMappable {
    var data:BookAppointmentModal!
    var message: String = ""
    var response: Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct BookAppointmentModal: SafeMappable {
    
    var user_id:Int = 0
    var appt_date:String = ""
    var appt_time:String = ""
    var nricid_1:String = ""
    var nricid_2:String = ""
    var unit_no:Int = 0
    var created_at:String = ""
    var updated_at:String = ""
    var id:Int = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        appt_date <- map.property("appt_date")
        appt_time <- map.property("appt_time")
        nricid_1 <- map.property("nricid_1")
        nricid_2 <- map.property("nricid_2")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
    }
}
struct AppointmentTimeSlotModalBase: SafeMappable {
    var data = [AppointmentTimeSlotsModal]()
    var message: String = ""
    var response: Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct AppointmentTimeSlotsModal: SafeMappable {
    
    var time:String = ""
    var count:Int!
    var temp_count:Int!
    
    init(_ map: [String : Any]) throws {
        time <- map.property("time")
        count <- map.property("count")
        temp_count <- map.property("temp_count")
        
    }
}
//MARK: ****************** DEFECT DETAIL ***************
struct DefectDetailModalBase: SafeMappable {
    //var data:DefectDetailModal!
    var bookings:DefectsListModal?
    var lists = [SubmittedDefectsList]()
    var final_inspection_require_status = 0
    var message:String = ""
    var response:Bool?
    
    
    init(_ map: [String : Any]) throws {
       // data <- map.relation("data")
        final_inspection_require_status <- map.property("final_inspection_require_status")
        bookings <- map.relation("booking")
        lists <- map.relations("lists")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct SubmittedDefectsList: SafeMappable {
    var submissions :   SubmittedDefects!
    var location: DefectsLocation!
    var type: DefectsType!
    var change_logs = [DefectChangeLogs]()
    init(_ map: [String : Any]) throws {
        submissions <- map.relation("submissions")
        location <- map.relation("location")
        type <- map.relation("type")
        change_logs <- map.relations("change_logs")
      //  submissions <- map.relation("submissions")
        
    }
}
struct DefectDetailModal: SafeMappable {
    var bookings:DefectsListModal!
    var submissions :   SubmittedDefects!
    var inspection: AppointmentModal?
    init(_ map: [String : Any]) throws {
        bookings <- map.relation("booking")
        submissions <- map.relation("submissions")
        inspection <- map.relation("inspection")
    }
}

struct FinalInspectionAvailabilityBase: SafeMappable {
    var status: String = ""
    var response:Int = 0
    init(_ map: [String : Any]) throws {
        status <- map.property("status")
        response <- map.property("response")
    }
}
//MARK: ****************** DEFECT LIST ***************
struct DefectsListModalBase: SafeMappable {
    var data:[DefectsListModal] = []
    var defecttypes:[DefectsType] = []
    var defectlocation:[DefectsLocation] = []
    var file_path: String = ""
    var status: String = ""
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        file_path <- map.property("file_path")
        status <- map.property("status")
        defecttypes <- map.relations("type")
        defectlocation <- map.relations("location")
        
    }
}
struct DefectsListModal: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var ref_id = ""
    var ticket:String = ""
    var notes:String = ""
    var user_id:Int = 0
    var status:Int = 0
    var view_status:Int = 0
    var remarks:String = ""
    var created_at:String = ""
    var updated_at:String = ""
    var signature:String = ""
    var inspection_owner_signature:String = ""
    var inspection_team_signature:String = ""
    var handover_owner_signature:String = ""
    var handover_team_signature:String = ""
    var completion_date:String = ""
    var inspection_status:Int = 0
    var handover_status:Int = 0
    
    
    var signature_user = ""
    var signature_timestamp = ""
    var inspection_owner_user = ""
    var inspection_owner_timestamp = ""
    var inspection_team_user = ""
    var inspection_team_timestamp = ""
    var handover_owner_user = ""
    var handover_owner_timestamp = ""
    var handover_team_user = ""
    var handover_team_timestamp = ""
    
    var pdf_link = ""
    var ref_pdf_link = ""
    var final_inspection_require_status = 0
    var submissions:   [SubmittedDefects] = []
    var inspection: AppointmentModal?
    var final_inspection: AppointmentModal?
    var location: DefectsLocation?
    var type: DefectsType?
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        
        pdf_link <- map.property("ref_pdf_link")
        ref_pdf_link <- map.property("ref_pdf_link")
        signature_user <- map.property("signature_user")
        signature_timestamp <- map.property("signature_timestamp")
        inspection_owner_user <- map.property("inspection_owner_user")
        inspection_owner_timestamp <- map.property("inspection_owner_timestamp")
        inspection_team_user <- map.property("inspection_team_user")
        inspection_team_timestamp <- map.property("inspection_team_timestamp")
        handover_owner_user <- map.property("handover_owner_user")
        handover_owner_timestamp <- map.property("handover_owner_timestamp")
        handover_team_user <- map.property("handover_team_user")
        handover_team_timestamp <- map.property("handover_team_timestamp")
        
        ref_id <- map.property("ref_id")
        account_id <- map.property("account_id")
        ticket <- map.property("ticket")
        view_status <- map.property("view_status")
        notes <- map.property("notes")
        user_id <- map.property("user_id")
        status <- map.property("status")
        signature <- map.property("signature")
        completion_date <- map.property("completion_date")
        inspection_owner_signature <- map.property("inspection_owner_signature")
        inspection_team_signature <- map.property("inspection_team_signature")
        handover_owner_signature <- map.property("handover_owner_signature")
        handover_team_signature <- map.property("handover_team_signature")
        remarks <- map.property("remarks")
        inspection_status <- map.property("inspection_status")
        handover_status <- map.property("handover_status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        final_inspection_require_status <- map.property("final_inspection_require_status")
        submissions <- map.relations("submissions")
        inspection <- map.relation("inspection")
        final_inspection <- map.relation("final_inspection")
        location <- map.relation("location")
        type <- map.relation("type")
  }
}
struct SubmittedDefects: SafeMappable {
    var id:Int = 0
    var def_id:Int = 0
    var defect_location:Int = 0
    var defect_type:Int = 0
    var upload:String = ""
    var notes:String = ""
    var user_id:Int = 0
    var status = 0
    var remarks:String = ""
    var created_at:String = ""
    var updated_at:String = ""
    var owner_status = 0
    var rectified_image = ""
    var handover_message = ""
    var defect_status = 0
    
    var owner_first_agree_status = 0
    var owner_first_remark = ""
    var owner_final_remarks = ""
    var logs = [DefectGetLogs]()
    var getlocation : DefectsLocation?
    var gettype : DefectsType?
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        def_id <- map.property("id")
        defect_location <- map.property("defect_location")
        defect_type <- map.property("defect_type")
        upload <- map.property("upload")
        notes <- map.property("notes")
        user_id <- map.property("user_id")
        status <- map.property("status")
        remarks <- map.property("remarks")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        handover_message <- map.property("handover_message")
        owner_status <- map.property("owner_status")
        defect_status <- map.property("defect_status")
        rectified_image <- map.property("rectified_image")
        logs <- map.relations("getlogs")
        
        getlocation <- map.relation("getlocation")
        gettype <- map.relation("gettype")
        
        owner_first_agree_status <- map.property("owner_first_agree_status")
        owner_first_remark <- map.property("owner_first_remark")
        owner_final_remarks <- map.property("owner_final_remarks")
  }
    
}
struct DefectGetLogs: SafeMappable {
    var id = 0
    var def_id = 0
    var sub_id = 0
    var created_at:String = ""
    var updated_at:String = ""
    var old_defect_location: DefectsLocation?
    var old_defect_type: DefectsType?
    var new_defect_location: DefectsLocation?
    var new_defect_type: DefectsType?
    var modified_by: UserModal?
    var remarks: String?
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        def_id <- map.property("def_id")
        sub_id <- map.property("sub_id")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        old_defect_location <- map.relation("getoldlocation")
        old_defect_type <- map.relation("getoldtype")
        new_defect_location <- map.relation("getnewlocation")
        new_defect_type <- map.relation("getnewtype")
        modified_by <- map.relation("modified_by")
        remarks <- map.property("remarks")
        
    }
}
struct DefectChangeLogs: SafeMappable {
    var id = 0
   
    var old_defect_location: DefectsLocation?
    var old_defect_type: DefectsType?
    var new_defect_location: DefectsLocation?
    var new_defect_type: DefectsType?
    var modified_by: UserModal?
    var remarks: String?
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
       
        old_defect_location <- map.relation("old_defect_location")
        old_defect_type <- map.relation("old_defect_type")
        new_defect_location <- map.relation("new_defect_location")
        new_defect_type <- map.relation("new_defect_type")
        modified_by <- map.relation("modified_by")
        remarks <- map.property("remarks")
        
    }
}
struct FacilityTypeModalBase: SafeMappable {
    var data:[FacilityTypeModal] = []
    var options: NSDictionary!
    var message:String = ""
    var response:Bool!
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        options <- map.property("option")
    }
}
struct FacilityTypeModal: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var facility_type:String = ""
    var timing:String = ""
    var facility_image = ""
    var notes:String = ""
    var next_booking_allowed = 0
    var allowed_booking_for = 0
    var next_booking_allowed_days = 0
    var calendar_availability_start = 0
    var booking_fee = ""
    var booking_deposit = ""
    var payment_required = 0
    var cut_of_days = 0
    var cut_of_amount_percentage = 0
    var blockout_days = ""
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        blockout_days <- map.property("blockout_days")
        account_id <- map.property("account_id")
        facility_type <- map.property("facility_type")
        timing <- map.property("timing")
        facility_image <- map.property("facility_image")
        notes <- map.property("notes")
        next_booking_allowed  <- map.property("next_booking_allowed")
        allowed_booking_for     <- map.property("allowed_booking_for")
        next_booking_allowed_days <- map.property("next_booking_allowed_days")
        calendar_availability_start <- map.property("calendar_availability_start")
        booking_deposit <- map.property("booking_deposit")
        booking_fee <- map.property("booking_fee")
        payment_required <- map.property("payment_required")
        cut_of_days <- map.property("cut_of_days")
        cut_of_amount_percentage <- map.property("cut_of_amount_percentage")
    }
}
struct BookFacilityModalBase: SafeMappable {
    var data:BookFacilityModal!
    var opn_data:OPNData!
    var message: String = ""
    var response: Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        opn_data <- map.relation("opn_data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct OPNData: SafeMappable {

    var status = ""
    var id: String = ""
    var authorize_uri = ""
    var authorized = false
    var capturable = false
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        status <- map.property("status")
        authorized <- map.property("authorized")
        capturable <- map.property("capturable")
        authorize_uri <- map.property("authorize_uri")
        
    }
}
struct OPNCreateCustomerBase: SafeMappable {
    var data:OPNCustomerData!
    var message: String = ""
    var response: Int!
    var file_path: String = ""
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")

        response <- map.property("response")
        message <- map.property("message")
        file_path <- map.property("file_path")
        
    }
}
struct OPNCustomerData: SafeMappable {
    var userinfo:UserInfo!
    
    
    init(_ map: [String : Any]) throws {
        userinfo <- map.relation("userinfo")

       
        
    }
}
struct OPNCustomerBase: SafeMappable {
    var data:OPNCustomerInfo!
    var message: String = ""
    var response: Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")

        response <- map.property("response")
        message <- map.property("message")
        
    }
}
struct OPNAttachCustomerCardBase: SafeMappable {
    var data:OPNCustomerInfo!
    var message: String = ""
    var response: Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")

        response <- map.property("response")
        message <- map.property("message")
        
    }
}

struct OPNCustomerInfo: SafeMappable {
    var object: String = ""
    var id = ""
    var livemode = false
    var location = ""
    var deleted = false
    var metadata: NSDictionary!
    var message: String = ""
    
    var cards: OPNCard!
   
    var default_card = ""
   var description = ""
    var email = ""
    
    init(_ map: [String : Any]) throws {
        object <- map.property("object")
        id <- map.property("id")
        livemode <- map.property("livemode")
        location <- map.property("location")
        deleted <- map.property("deleted")
        metadata <- map.property("metadata")
        cards <- map.relation("cards")
       
        default_card <- map.property("default_card")
        description <- map.property("description")
        email <- map.property("email")
        
        
    }
}
struct OPNCard: SafeMappable {
    var data:[OmiseCardInfo] = []
    var object: String = ""
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")

        object <- map.property("object")
       
        
        
    }
}
struct ValidateBookingModal: SafeMappable {
    var data:Int!
    var message: String = ""
    var response: Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.property("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct BookFacilityModal: SafeMappable {
    
    var user_id:Int = 0
    var booking_date:String = ""
    var booking_time:String = ""
    var type_id:String = ""
    var account_id:Int = 0
    var unit_no:Int = 0
    
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        booking_date <- map.property("booking_date")
        booking_time <- map.property("booking_time")
        type_id <- map.property("type_id")
        account_id <- map.property("account_id")
        unit_no <- map.property("unit_no")
       
    }
}


//MARK: ************ CONDO DOC **********
struct CondoCategoryBase: SafeMappable {
    var data = [CondoCategoryModal]()
   
    var message:String = ""
    var response:Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct CondoCategoryModal: SafeMappable {
    
    var docs_category = ""
    var id = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        docs_category <- map.property("docs_category")
  }
}

struct CondoCategoryFilesBase: SafeMappable {
    var data = [CondoCategoryFileModal]()
    var message:String = ""
    var response:Bool!
    var file_path = ""
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        file_path <- map.property("file_path")
        
    }
}
struct CondoCategoryFileModal: SafeMappable {
    var docs_file_name = ""
    var docs_file = ""
    var id = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        docs_file <- map.property("docs_file")
        docs_file_name <- map.property("docs_file_name")
  }
}
struct SubmitFileBase: SafeMappable {
    var result:Bool!
    var message: String = ""
    var response: Bool!
    
    init(_ map: [String : Any]) throws {
        result <- map.property("result")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct FormsListModalBase: SafeMappable {
    var data:[FormsListModal] = []
    var message:String = ""
    var file_path:String = ""
    
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("Message")
        file_path <- map.property("file_path")
        
    }
}
struct FormsListModal: SafeMappable {
    var id = 0
    var cat_id = 0
    var notes = ""
    var status = 0
    var files = [CondoCategoryFileModal]()
    var category:CondoCategoryModal!
    var created_at = ""
    var remarks = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        cat_id <- map.property("cat_id")
        notes <- map.property("notes")
        status <- map.property("status")
        remarks <- map.property("remarks")
        created_at <- map.property("created_at")
        files <- map.relations("files")
        category <- map.relation("category")
        
    }
}
struct ResidentFileBase: SafeMappable {
    var result:FormsListModal!
    var message:String = ""
    var file_path:String = ""
    var response = 0
    
    init(_ map: [String : Any]) throws {
        result <- map.relation("data")
        message <- map.property("message")
        file_path <- map.property("file_path")
        response <- map.property("response")
        
    }
}
/*
struct ResidentFile: SafeMappable {
    var id = 0
    var unit = ""
    var uploaded_by = ""
    var uploaded_date = ""
    var category = ""
    
    
    var cat_id = 0
    var notes = ""
    var status = 0
    var files = [CondoCategoryFileModal]()
    var category:CondoCategoryModal!
    var created_at = ""
    var remarks = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        cat_id <- map.property("cat_id")
        notes <- map.property("notes")
        status <- map.property("status")
        remarks <- map.property("remarks")
        created_at <- map.property("created_at")
        files <- map.relations("files")
        category <- map.relation("category")
        
    }
}
 */
struct LoginHistoryLog: SafeMappable {
    var message:String = ""
    var response:Bool!
    var data: LogDataModal!
    
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        data <- map.relation("data")
        
    }
}

struct LogDataModal: SafeMappable {
    var user_id = ""
    var login_from = ""
    var device_info = ""
    
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        login_from <- map.property("login_from")
        device_info <- map.property("device_info")
        
    }
}
//MARK: ****************** VISITOR MANAGEMENT ***************
//MARK: VISITING PURPOSE
struct VisitingPurposeModalBase: SafeMappable {
    var data = [VisitingPurpose]()
    var message:String = ""
    var response:Bool!
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct VisitingPurpose: SafeMappable {
    var id:Int = 0
    var limit_set:Int = 0
    var visiting_purpose:String = ""
    var status:Int = 0
    var id_required = 0
    var end_date_required = 0
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        limit_set <- map.property("limit_set")
        id_required  <- map.property("id_required")
        status <- map.property("status")
        end_date_required <- map.property("end_date_required")
        visiting_purpose <- map.property("visiting_purpose")
    }
}
//MARK: VISITOR SUMMARY LIST
struct VisitorListModalBase: SafeMappable {
    var booking = [VisitorsModal]()
    var purpose_lists = [VisitingPurpose]()
    var file_path:String = ""
    var status:String = ""
   
    
    init(_ map: [String : Any]) throws {
        booking <- map.relations("booking")
        purpose_lists <- map.relations("purpose_lists")
        file_path <- map.property("file_path")
        status <- map.property("status")
       
    }
}
struct VisitorBookingModalBase: SafeMappable {
    var booking:VisitorsModal!
    var purpose_lists = [VisitingPurpose]()
    var file_path:String = ""
    var status:String = ""
    var property: PropertyModal!
    
    init(_ map: [String : Any]) throws {
        booking <- map.relation("booking")
        purpose_lists <- map.relations("purpose_lists")
        file_path <- map.property("file_path")
        status <- map.property("status")
        property <- map.relation("property")
    }
}
struct VisitorsModal: SafeMappable {
    var visitors:[Visitors] = []
    var id = 0
    var qr_scan_type = 0
    var booking_type = 0
    var qr_scan_limit = 0
    var scan_count = 0
    var user_id = 0
    var status = 0
    var ticket = ""
    var visiting_date = ""
    var visiting_start_time = ""
    var visiting_end_time = ""
    var visiting_purpose = 0
    var remarks = ""
    var qrCodeFile = ""
    var ticket_status = ""
    init(_ map: [String : Any]) throws {
        visitors <- map.relations("visitors")
        id <- map.property("id")
        qr_scan_type <- map.property("qr_scan_type")
        booking_type <- map.property("booking_type")
        qr_scan_limit <- map.property("qr_scan_limit")
        scan_count <- map.property("scan_count")
        visiting_start_time <- map.property("visiting_start_time")
        visiting_end_time <- map.property("visiting_end_time")
        
        
        user_id <- map.property("user_id")
        ticket <- map.property("ticket")
        visiting_date <- map.property("visiting_date")
        visiting_purpose <- map.property("visiting_purpose")
        remarks <- map.property("remarks")
        status <- map.property("status")
        qrCodeFile <- map.property("qrcode_file")
        ticket_status <- map.property("ticket_status")
    }
}

struct Visitors: SafeMappable {
    var id:Int = 0
    var book_id:Int = 0
    var visit_count = 0
    var visit_status = 0
    
    var name:String = ""
    var mobile:String = ""
    var vehicle_no:String = ""
    var id_number:String = ""
    var email:String = ""
    var qrcode_file:String = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        book_id <- map.property("book_id")
        visit_count <- map.property("visit_count")
        visit_status <- map.property("visit_status")
       
        name <- map.property("name")
        mobile <- map.property("mobile")
        vehicle_no <- map.property("vehicle_no")
        id_number <- map.property("id_number")
        email <- map.property("email")
        qrcode_file <- map.property("qrcode_file")
  }
}
struct SubmitVisitorBase: SafeMappable {
    var result:Bool!
    var message: String = ""
    var response: Int!
    
    init(_ map: [String : Any]) throws {
        result <- map.property("result")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct CancelVisitorInviteModalBase: SafeMappable {
    var message: String = ""
    var response: Int!
    
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct VisitorInviteModalBase: SafeMappable {
    var message: String = ""
    var response: Int!
    var result: Bool!
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        result <- map.property("result")
        
    }
}
struct VisitorCountModalBase: SafeMappable {
    var message: String = ""
    var response: Int!
    var slot_available: Int!
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        slot_available <- map.property("slot_available")
        
    }
}

//MARK: ************ EFORMS DOC **********
struct MoveInOutBase: SafeMappable {
    var data:MoveInOut!
    var message: String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct MoveInOut: SafeMappable {
    var id = 0
    var user_id = 0
    var unit_no = 0
    var resident_name = ""
    var contact_no = ""
    var email = ""
    var mover_comp = ""
    var in_charge_name = ""
    var comp_address = ""
    var comp_contact_no = ""
    var moving_start = ""
    var moving_end = ""
    var moving_date = ""
    var ticket = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        resident_name <- map.property("resident_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        mover_comp <- map.property("mover_comp")
        in_charge_name <- map.property("in_charge_name")
        comp_address <- map.property("comp_address")
        comp_contact_no <- map.property("comp_contact_no")
        moving_start <- map.property("moving_start")
        moving_end <- map.property("moving_end")
        moving_date <- map.property("moving_date")
        ticket <- map.property("ticket")
  }
}


struct RenovationBase: SafeMappable {
    var data:Renovation!
   
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct Renovation: SafeMappable {
    var id = 0
    var user_id = 0
    var unit_no = 0
    var reno_date = ""
    var resident_name = ""
    var contact_no = ""
    var email = ""
    var reno_comp = ""
    var in_charge_name = ""
    var comp_address = ""
    var comp_contact_no = ""
    var reno_start = ""
    var hacking_work_start = ""
    var reno_end = ""
    var hacking_work_end = ""
    var owner_name = ""
    var nominee_name = ""
    var date_of_sign = ""
    var nominee_contact_no = ""
   
    var owner_signature = ""
    var nominee_signature = ""
    var ticket = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        reno_date <- map.property("reno_date")
        resident_name <- map.property("resident_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        reno_comp <- map.property("reno_comp")
        in_charge_name <- map.property("in_charge_name")
        comp_address <- map.property("comp_address")
        comp_contact_no <- map.property("comp_contact_no")
        reno_start <- map.property("reno_start")
        reno_end <- map.property("reno_end")
        
        hacking_work_start <- map.property("hacking_work_start")
        hacking_work_end <- map.property("hacking_work_end")
        
        
        owner_name <- map.property("owner_name")
        nominee_name <- map.property("nominee_name")
        date_of_sign <- map.property("owner_name")
        nominee_contact_no <- map.property("nominee_contact_no")
        
        ticket <- map.property("ticket")
        owner_name <- map.property("owner_name")
        
        nominee_signature <- map.property("nominee_signature")
        owner_signature <- map.property("owner_signature")
  }
}

struct eFormDetailModalBase: SafeMappable {
    var data:eForm!
    var payment_info:eFormPaymentInfo!
    var response:Int = 0
    var message:String = ""
   
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        payment_info <- map.relation("payment_info")
        response <- map.property("response")
        message <- map.property("message")
       
    }
}
struct eFormListModalBase: SafeMappable {
    var data = [eFormList]()
    var response:Int = 0
    var message:String = ""
   
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        response <- map.property("response")
        message <- map.property("message")
       
    }
}
struct eFormList: SafeMappable {
    var form:eForm!
   
   
    
    init(_ map: [String : Any]) throws {
        form <- map.relation("list")
        
       
    }
}
struct eForm: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var eform_type:Int = 0
    var status:Int = 0
    var general_info:String = ""
    var padding_lift_fee: String = ""
    var refund_amount:String = ""
    var payable_to:String = ""
    var official_notes:String = ""
    var payment_mode_cheque:Int = 0
    var payment_mode_bank:Int = 0
    var payment_mode_cash:Int = 0
    var gettype:eFormType!
    
    
    
    var hacking_work_permitted_days:Int = 0
    var hacking_work_not_permitted_saturday:Int = 0
    var hacking_work_not_permitted_sunday:Int = 0
    var hacking_work_not_permitted_holiday:Int = 0
    
    var hacking_work_start_time:String = ""
    var hacking_work_end_time:String = ""
    
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        eform_type <- map.property("eform_type")
        status <- map.property("status")
        general_info <- map.property("general_info")
        refund_amount <- map.property("refund_amount")
        payable_to <- map.property("payable_to")
        official_notes <- map.property("official_notes")
        payment_mode_cheque <- map.property("payment_mode_cheque")
        payment_mode_bank <- map.property("payment_mode_bank")
        payment_mode_cash <- map.property("payment_mode_cash")
        gettype <- map.relation("gettype")
        padding_lift_fee  <- map.property("padding_lift_fee")
        hacking_work_permitted_days <- map.property("hacking_work_permitted_days")
        hacking_work_not_permitted_saturday <- map.property("hacking_work_not_permitted_saturday")
        hacking_work_not_permitted_sunday <- map.property("hacking_work_not_permitted_sunday")
        hacking_work_not_permitted_holiday <- map.property("hacking_work_not_permitted_holiday")
        
        hacking_work_start_time <- map.property("hacking_work_start_time")
        hacking_work_end_time <- map.property("hacking_work_end_time")
       
    }
}

struct eFormPaymentInfo: SafeMappable {
    var id:Int = 0
    var cheque_payable_to:String = ""
    var cash_payment_info:String = ""
    var account_holder_name:String = ""
    var account_number:String = ""
    var account_type:String = ""
    var bank_name:String = ""
    var bank_address:String = ""
    var swift_code:String = ""
   
    var created_at:String = ""
    var updated_at:String = ""
      
   
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        cheque_payable_to <- map.property("cheque_payable_to")
        cash_payment_info <- map.property("cash_payment_info")
        account_holder_name <- map.property("account_holder_name")
        account_number <- map.property("account_number")
        account_type <- map.property("account_type")
        bank_name <- map.property("bank_name")
        bank_address <- map.property("bank_address")
        swift_code <- map.property("swift_code")
       
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
   
        
       
    }
}


struct eFormFileTypeListModalBase: SafeMappable {
    var data = [eFormFileType]()
    var response:Int = 0
    var message:String = ""
   
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        response <- map.property("response")
        message <- map.property("message")
       
    }
}
struct eFormFileType: SafeMappable {
    var id:Int = 0
    var category:String = ""
    var account_id:Int = 0
    var status:Int = 0
   
   
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        category <- map.property("category")
        status <- map.property("status")
        
       
    }
}



struct eFormType: SafeMappable {
    var id:Int = 0
    var type:Int = 0
    var group_id:Int = 0
    var status:Int = 0
    var name:String = ""
   
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        type <- map.property("type")
        group_id <- map.property("group_id")
        status <- map.property("status")
        id <- map.property("id")
        id <- map.property("id")
        name <- map.property("name")
       
    }
}


struct DoorAccessBase: SafeMappable {
    var data:DoorAccess!
   
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct DoorAccess: SafeMappable {
    var id = 0
    var user_id = 0
    var unit_no = 0
    var declared_by = ""
    var owner_name = ""
    var contact_no = ""
    var email = ""
    var passport_no = ""
    var in_charge_name = ""
    var nominee_contact_no = ""
    var nominee_email = ""
    var no_of_schlage_required = ""
    var tenancy_start = ""
    var request_date = ""
    var tenancy_end = ""
    var nominee_name = ""
    var date_of_sign = ""
    var no_of_card_required = ""
   
    var owner_signature = ""
    var nominee_signature = ""
    var ticket = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        declared_by <- map.property("declared_by")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        passport_no <- map.property("passport_no")
        in_charge_name <- map.property("in_charge_name")
        nominee_contact_no <- map.property("nominee_contact_no")
        nominee_email <- map.property("nominee_email")
        request_date <- map.property("request_date")
        
        tenancy_start <- map.property("tenancy_start")
        tenancy_end <- map.property("tenancy_end")
        
        
        no_of_schlage_required <- map.property("no_of_schlage_required")
        date_of_sign <- map.property("owner_name")
        no_of_card_required <- map.property("no_of_card_required")
        
        ticket <- map.property("ticket")
        
        nominee_signature <- map.property("nominee_signature")
        owner_signature <- map.property("owner_signature")
  }
}
struct MailingAddressBase: SafeMappable {
    var data:MailingAddress!
   
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct MailingAddress: SafeMappable {
    var id = 0
    var user_id = 0
    var unit_no = 0
    var declared_by = ""
    var owner_name = ""
    var contact_no = ""
    var email = ""
    var address = ""
    var in_charge_name = ""
   
    var date_of_sign = ""
    var request_date = ""
    
    var owner_signature = ""
    var nominee_signature = ""
    var ticket = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        declared_by <- map.property("declared_by")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        address <- map.property("address")
        in_charge_name <- map.property("in_charge_name")
         date_of_sign <- map.property("owner_name")
        
        ticket <- map.property("ticket")
        request_date <- map.property("request_date")
        
        nominee_signature <- map.property("nominee_signature")
        owner_signature <- map.property("owner_signature")
  }
}
struct ParticularsBase: SafeMappable {
    var data:Particulars!
   
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct Particulars: SafeMappable {
    var id = 0
    var user_id = 0
    var unit_no = 0
    var address = ""
    var email = ""
    var tenancy_start = ""
    var tenancy_end = ""
    var ticket = ""
    var owner_name = ""
    var date_of_sign = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        address <- map.property("address")
        owner_name <- map.property("owner_name")
        email <- map.property("email")
        date_of_sign <- map.property("date_of_sign")
        tenancy_start <- map.property("tenancy_start")
        tenancy_end <- map.property("tenancy_end")
        ticket <- map.property("ticket")
  }
}


//MARK: ************** EFORM SUBMISSIONS LIST ********
struct Unit: SafeMappable {
    var id:Int = 0
    var account_id:Int = 0
    var unit:String = ""
    var size:String = ""
    var share_amount:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        unit <- map.property("unit")
        size <- map.property("size")
        share_amount <- map.property("share_amount")
        
    }
}
struct MoveInOutSummaryBase: SafeMappable {
    var data:MoveInOutData!
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        response <- map.property("response")
        
    }
}
struct MoveInOutData: SafeMappable {
    var submission:MoveInOutSubmission!
    var sub_con = [MoveInOutContractor]()
  //  var submitted_by:MoveInOutSubmittedBy!
    var inspection:MoveInOutInspection!
    var defects = [MoveInOutDefects]()
    var payment:MoveInOutPayment!
  //  var unit: Unit!
   
  
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("moving_info")
        sub_con <- map.relations("sub_con_info")
    //    submitted_by <- map.relation("submitted_by")
      //  unit <- map.relation("unit")
        payment <- map.relation("payment")
        inspection <- map.relation("inspection")
        defects  <- map.relations("defects")
       
        
  }
}
struct MoveInOutSubmission: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var moving_date:String = ""
    var resident_name:String = ""
    var remarks:String = ""
    var contact_no:String = ""
    var email:String = ""
    var mover_comp:String = ""
    var in_charge_name:String = ""
    var comp_address:String = ""
    var comp_contact_no:String = ""
    var moving_start:String = ""
    var moving_end:String = ""
    var sub_con = [MoveInOutContractor]()
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        moving_date <- map.property("moving_date")
        resident_name <- map.property("resident_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        remarks <- map.property("remarks")
        mover_comp <- map.property("mover_comp")
        in_charge_name <- map.property("in_charge_name")
        comp_address <- map.property("comp_address")
        comp_contact_no <- map.property("comp_contact_no")
        moving_start <- map.property("moving_start")
        moving_end <- map.property("moving_end")
        sub_con <- map.relations("sub_con")
        
     
       
        
  }
}
struct MoveInOutContractor: SafeMappable {
    var id:Int = 0
    var mov_id = 0
    var status:Int = 0
    var workman:String = ""
    var nric:String = ""
    var permit_expiry:String = ""
    var id_type:Int = 0
    
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        id_type <- map.property("id_type")
        mov_id <- map.property("mov_id")
        status <- map.property("status")
        workman <- map.property("workman")
        nric <- map.property("id_number")
        permit_expiry <- map.property("permit_expiry")
     
       
        
  }
}
struct MoveInOutSubmittedBy: SafeMappable {
    var id:Int = 0
    var role_id = 0
    var account_id = 0
    var unit_no:Int = 0
    var name:String = ""
    var email:String = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        role_id <- map.property("role_id")
        account_id <- map.property("account_id")
        unit_no <- map.property("unit_no")
        name <- map.property("name")
        email <- map.property("email")
     
       
        
  }
}
struct MoveInOutPayment: SafeMappable {
    var id:Int = 0
    var mov_id:Int = 0
    var reg_id:Int = 0
    var status = 0
   
    var manager_id:Int = 0
   
    var bt_received_date:String = ""
    var bt_amount_received:String = ""
    var cash_amount_received:String = ""
    var cash_received_date:String = ""
    var date_of_signature:String = ""
    
    
    var payment_option:Int = 0
    var cheque_amount:String = ""
    var payable_to:String = ""
    var cheque_no:String = ""
    var cheque_bank:String = ""
    var cheque_received_date:String = ""
    
    var receipt_no:String = ""
    var acknowledged_by:String = ""
    var manager_received:String = ""
    var signature:String = ""
    var remarks:String = ""
  
    var lift_payment_option:Int = 0
    var lift_cheque_amount:String = ""
    var lift_cheque_received_date:String = ""
    var lift_cheque_bank:String = ""
    var lift_cheque_no:String = ""
    var lift_bt_received_date:String = ""
    var lift_bt_amount_received:String = ""
    var lift_cash_amount_received:String = ""
    var lift_cash_received_date:String = ""
    var lift_receipt_no:String = ""
    var lift_date_of_signature:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reg_id <- map.property("reg_id")
        mov_id <- map.property("mov_id")
        status <- map.property("status")
        manager_id <- map.property("manager_id")
        payment_option <- map.property("payment_option")
        cheque_amount <- map.property("cheque_amount")
        payable_to <- map.property("payable_to")
        cheque_no <- map.property("cheque_no")
        cheque_bank <- map.property("cheque_bank")
        cheque_received_date  <- map.property("cheque_received_date")
        
        receipt_no <- map.property("receipt_no")
        acknowledged_by <- map.property("acknowledged_by")
        manager_received <- map.property("manager_received")
        signature <- map.property("signature")
        remarks <- map.property("remarks")
        
        bt_received_date <- map.property("bt_received_date")
        bt_amount_received <- map.property("bt_amount_received")
        cash_amount_received <- map.property("cash_amount_received")
        cash_received_date <- map.property("cash_received_date")
        date_of_signature <- map.property("date_of_signature")
       
        lift_payment_option <- map.property("lift_payment_option")
        lift_cheque_amount <- map.property("lift_cheque_amount")
        lift_cheque_received_date <- map.property("lift_cheque_received_date")
        lift_cheque_bank <- map.property("lift_cheque_bank")
        lift_cheque_no <- map.property("lift_cheque_no")
        lift_bt_received_date <- map.property("lift_bt_received_date")
        lift_bt_amount_received <- map.property("lift_bt_amount_received")
        lift_cash_amount_received <- map.property("lift_cash_amount_received")
        lift_cash_received_date <- map.property("lift_cash_received_date")
        lift_receipt_no <- map.property("lift_receipt_no")
        lift_date_of_signature  <- map.property("lift_date_of_signature")
        lift_cheque_received_date  <- map.property("lift_cheque_received_date")
        
  }
}

struct MoveInOutDefects: SafeMappable {
    var id:Int = 0
    var mov_id:Int = 0
    
    var account_id = 0
   
    var notes:String = ""
    var image_base64:String = ""
    var view_status = 0
 
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        mov_id <- map.property("mov_id")
        account_id <- map.property("account_id")
        notes <- map.property("notes")
        image_base64 <- map.property("image_base64")
        view_status <- map.property("view_status")
       
        
  }
}
struct MoveInOutInspection: SafeMappable {
    var id:Int = 0
    var mov_id:Int = 0
    var reno_id:Int = 0
    var status = 0
    var manager_id:Int = 0
    
    var manager_received:String = ""
    var manager_signature:String = ""
    var date_of_signature:String = ""
    var date_of_completion:String = ""
    var inspected_by:String = ""
    var unit_in_order_or_not:Int = 0
    var amount_received_by:String = ""
    var amount_deducted:String = ""
    var refunded_amount:String = ""
    var resident_nric:String = ""
    var resident_signature:String = ""
    var resident_signature_date:String = ""
    var acknowledged_by:String = ""
    var amount_claimable:String = ""
    var actual_amount_received:String = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        mov_id <- map.property("mov_id")
        reno_id <- map.property("reno_id")
        manager_id <- map.property("manager_id")
        status <- map.property("status")
        manager_received <- map.property("manager_received")
        manager_signature <- map.property("manager_signature")
        date_of_signature <- map.property("date_of_signature")
        date_of_completion <- map.property("date_of_completion")
        inspected_by <- map.property("inspected_by")
        unit_in_order_or_not <- map.property("unit_in_order_or_not")
        amount_received_by <- map.property("amount_received_by")
        amount_deducted <- map.property("amount_deducted")
        refunded_amount <- map.property("refunded_amount")
        resident_nric <- map.property("resident_nric")
        resident_signature <- map.property("resident_signature")
        resident_signature_date <- map.property("resident_signature_date")
        acknowledged_by <- map.property("acknowledged_by")
        amount_claimable <- map.property("amount_claimable")
        actual_amount_received <- map.property("actual_amount_received")
       
       
        
  }
}
//RENOVATION
struct RenovationSummaryBase: SafeMappable {
    var data:RenovationData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct RenovationData: SafeMappable {
    var submission:RenovationSubmission!
    var sub_con = [RenovationContractor]()
    var details = [RenovationDetails]()
  //  var submitted_by:RenovationSubmittedBy!
    var payment:RenovationPayment!
    var inspection:MoveInOutInspection!
    var defects = [MoveInOutDefects]()
  //  var unit: Unit!
   
  
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("moving_info")
        sub_con <- map.relations("sub_con_info")
        details <- map.relations("renovation_detail")
       // submitted_by <- map.relation("submitted_by")
        payment <- map.relation("payment")
        inspection <- map.relation("inspection")
      //  unit <- map.relation("unit")
      
        defects <- map.relations("defects")
        
  }
}
struct RenovationPayment: SafeMappable {
    var id:Int = 0
    var reno_id:Int = 0
    var reg_id:Int = 0
    var status = 0
   
    var manager_id:Int = 0
   
    var bt_received_date:String = ""
    var bt_amount_received:String = ""
    var cash_amount_received:String = ""
    var cash_received_date:String = ""
    var date_of_signature:String = ""
    
    
    var payment_option:Int = 0
    var cheque_amount:String = ""
    var payable_to:String = ""
    var cheque_no:String = ""
    var cheque_bank:String = ""
    var cheque_received_date : String = ""
    
    var receipt_no:String = ""
    var acknowledged_by:String = ""
    var manager_received:String = ""
    var signature:String = ""
    var remarks:String = ""
  
    var lift_payment_option:Int = 0
    var lift_cheque_amount:String = ""
    var lift_cheque_received_date:String = ""
    var lift_cheque_bank:String = ""
    var lift_cheque_no:String = ""
    var lift_bt_received_date:String = ""
    var lift_bt_amount_received:String = ""
    var lift_cash_amount_received:String = ""
    var lift_cash_received_date:String = ""
    var lift_receipt_no:String = ""
    var lift_date_of_signature:String = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reg_id <- map.property("reg_id")
        reno_id <- map.property("reno_id")
        status <- map.property("status")
        manager_id <- map.property("manager_id")
        payment_option <- map.property("payment_option")
        cheque_amount <- map.property("cheque_amount")
        payable_to <- map.property("payable_to")
        cheque_no <- map.property("cheque_no")
        cheque_bank <- map.property("cheque_bank")
        cheque_received_date  <- map.property("cheque_received_date")
        
        receipt_no <- map.property("receipt_no")
        acknowledged_by <- map.property("acknowledged_by")
        manager_received <- map.property("manager_received")
        signature <- map.property("signature")
        remarks <- map.property("remarks")
        
        bt_received_date <- map.property("bt_received_date")
        bt_amount_received <- map.property("bt_amount_received")
        cash_amount_received <- map.property("cash_amount_received")
        cash_received_date <- map.property("cash_received_date")
        date_of_signature <- map.property("date_of_signature")
       
        lift_payment_option <- map.property("lift_payment_option")
        lift_cheque_amount <- map.property("lift_cheque_amount")
        lift_cheque_received_date <- map.property("lift_cheque_received_date")
        lift_cheque_bank <- map.property("lift_cheque_bank")
        lift_cheque_no <- map.property("lift_cheque_no")
        lift_bt_received_date <- map.property("lift_bt_received_date")
        lift_bt_amount_received <- map.property("lift_bt_amount_received")
        lift_cash_amount_received <- map.property("lift_cash_amount_received")
        lift_cash_received_date <- map.property("lift_cash_received_date")
        lift_receipt_no <- map.property("lift_receipt_no")
        lift_date_of_signature  <- map.property("lift_date_of_signature")
        
  }
}
struct RenovationDetails: SafeMappable {
    var id:Int = 0
    var reno_id = 0
    var detail = ""
    var status:Int = 0
   
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reno_id <- map.property("reno_id")
        detail <- map.property("detail")
        status <- map.property("status")
      
       
        
  }
}
struct RenovationSubmission: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var reno_date:String = ""
    var resident_name:String = ""
    var contact_no:String = ""
    var email:String = ""
    var reno_comp:String = ""
    var in_charge_name:String = ""
    var comp_address:String = ""
    var comp_contact_no:String = ""
    var reno_start:String = ""
    var reno_end:String = ""
    var hacking_work_start:String = ""
    var hacking_work_end:String = ""
    var owner_name:String = ""
    var owner_signature:String = ""
    var nominee_name:String = ""
    var nominee_signature:String = ""
    var date_of_sign:String = ""
    var nominee_contact_no:String = ""
    var remarks:String = ""
    var letter_of_authorization : String = ""
    var sub_con = [MoveInOutContractor]()
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        reno_date <- map.property("reno_date")
        resident_name <- map.property("resident_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        reno_comp <- map.property("reno_comp")
        in_charge_name <- map.property("in_charge_name")
        comp_address <- map.property("comp_address")
        comp_contact_no <- map.property("comp_contact_no")
        reno_start <- map.property("reno_start")
        reno_end <- map.property("reno_end")
        hacking_work_start <- map.property("hacking_work_start")
        hacking_work_end <- map.property("hacking_work_end")
        owner_name <- map.property("owner_name")
        owner_signature <- map.property("owner_signature")
        
        nominee_name <- map.property("nominee_name")
        nominee_signature <- map.property("nominee_signature")
        date_of_sign <- map.property("date_of_sign")
        nominee_contact_no <- map.property("nominee_contact_no")
        letter_of_authorization <- map.property("letter_of_authorization")
        remarks <- map.property("remarks")
        sub_con <- map.relations("sub_con")
        
     
       
        
  }
}
struct RenovationContractor: SafeMappable {
    var id:Int = 0
    var id_type:Int = 0
    var reno_id = 0
    var status:Int = 0
    var workman:String = ""
    var nric:String = ""
    var permit_expiry:String = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        id_type <- map.property("id_type")
        reno_id <- map.property("reno_id")
        status <- map.property("status")
        workman <- map.property("workman")
        nric <- map.property("id_number")
        permit_expiry <- map.property("permit_expiry")
     
       
        
  }
}
struct RenovationSubmittedBy: SafeMappable {
    var id:Int = 0
    var role_id = 0
    var account_id = 0
    var unit_no:Int = 0
    var name:String = ""
    var email:String = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        role_id <- map.property("role_id")
        account_id <- map.property("account_id")
        unit_no <- map.property("unit_no")
        name <- map.property("name")
        email <- map.property("email")
  }
}

//Door Access

struct DoorAccessSummaryBase: SafeMappable {
    var data:DoorAccessData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct DoorAccessData: SafeMappable {
    var submission:DoorAccessSubmission!
   // var submitted_by:DoorAccessSubmittedBy!
  //  var unit: Unit!
    var payment:MoveInOutPayment!
    var acknowledgement : DoorAccessAcknowledgement!
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("dooraccess_card_info")
      //  submitted_by <- map.relation("submitted_by")
     //   unit <- map.relation("unit")
        payment  <- map.relation("payment")
        acknowledgement  <- map.relation("acknowledgement")
        
  }
}
struct DoorAccessSubmission: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var request_date:String = ""
    var owner_name:String = ""
    var contact_no:String = ""
    var email:String = ""
    var declared_by:String = ""
    var mover_comp:String = ""
    var in_charge_name:String = ""
    var passport_no:String = ""
    var nominee_contact_no:String = ""
    var nominee_email:String = ""
    var no_of_card_required = 0
    var no_of_schlage_required = 0
    var comp_address:String = ""
    var comp_contact_no:String = ""
    var tenancy_start:String = ""
    var tenancy_end:String = ""
    var owner_signature:String = ""
    var date_of_sign:String = ""
    var remarks:String = ""
    
  var nominee_signature = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        request_date <- map.property("request_date")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        declared_by <- map.property("declared_by")
        mover_comp <- map.property("mover_comp")
        in_charge_name <- map.property("in_charge_name")
        passport_no <- map.property("passport_no")
        nominee_contact_no <- map.property("nominee_contact_no")
        nominee_email <- map.property("nominee_email")
        no_of_card_required <- map.property("no_of_card_required")
        no_of_schlage_required <- map.property("no_of_schlage_required")
        comp_address <- map.property("comp_address")
        comp_contact_no <- map.property("comp_contact_no")
        tenancy_start <- map.property("tenancy_start")
        tenancy_end <- map.property("tenancy_end")
        owner_signature <- map.property("owner_signature")
        date_of_sign <- map.property("date_of_sign")
        remarks <- map.property("remarks")
        nominee_signature  <- map.property("nominee_signature")
        
     
       
        
  }
}

struct DoorAccessAcknowledgement: SafeMappable {
    var id:Int = 0
    var reg_id = 0
    var manager_id = 0
    var number_of_access_card:String = ""
    var serial_number_of_card:String = ""
    var acknowledged_by:String = ""
    var manager_issued:String = ""
    var signature:String = ""
    var date_of_signature:String = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reg_id <- map.property("reg_id")
        manager_id <- map.property("manager_id")
        number_of_access_card <- map.property("number_of_access_card")
        serial_number_of_card <- map.property("serial_number_of_card")
        acknowledged_by <- map.property("acknowledged_by")
        manager_issued <- map.property("manager_issued")
        signature <- map.property("signature")
        date_of_signature <- map.property("date_of_signature")
  }
}
struct DoorAccessSubmittedBy: SafeMappable {
    var id:Int = 0
    var role_id = 0
    var account_id = 0
    var unit_no:Int = 0
    var name:String = ""
    var email:String = ""
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        role_id <- map.property("role_id")
        account_id <- map.property("account_id")
        unit_no <- map.property("unit_no")
        name <- map.property("name")
        email <- map.property("email")
  }
}


//Vehicle Register

struct VehicleRegSummaryBase: SafeMappable {
    var data:VehicleRegData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct VehicleRegData: SafeMappable {
    var submission:VehicleRegSubmission!
    var submitted_by:DoorAccessSubmittedBy!
    var documents = [VehicleRegDocuments]()
    var unit: Unit!
   
  
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("submission")
        documents <- map.relations("docs")
        submitted_by <- map.relation("submitted_by")
        unit <- map.relation("unit")
      
       
        
  }
}
struct VehicleRegSubmission: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var request_date:String = ""
    var owner_name:String = ""
    var contact_no:String = ""
    var email:String = ""
    var declared_by:String = ""
    var owner_of_vehicle:String = ""
    var licence_no:String = ""
    var iu_number:String = ""
    var in_charge_name:String = ""
    var passport_no:String = ""
    var nominee_contact_no:String = ""
    var nominee_email:String = ""
    var owner_of_nominee_vehicle = ""
    var nominee_vehicle_licence_no = ""
    var nominee_vehicle_iu_number = ""
    
    var nominee_signature:String = ""
    var comp_contact_no:String = ""
    var tenancy_start:String = ""
    var tenancy_end:String = ""
    var owner_signature:String = ""
    var date_of_sign:String = ""
    var remarks:String = ""
    
    var documents = [VehicleRegDocuments]()
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        request_date <- map.property("request_date")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        declared_by <- map.property("declared_by")
        owner_of_vehicle <- map.property("owner_of_vehicle")
        licence_no <- map.property("licence_no")
        iu_number <- map.property("iu_number")
        in_charge_name <- map.property("in_charge_name")
        passport_no <- map.property("passport_no")
        nominee_contact_no <- map.property("nominee_contact_no")
        nominee_email <- map.property("nominee_email")
        owner_of_nominee_vehicle <- map.property("owner_of_nominee_vehicle")
        nominee_vehicle_licence_no <- map.property("nominee_vehicle_licence_no")
        nominee_vehicle_iu_number <- map.property("nominee_vehicle_iu_number")
        nominee_signature <- map.property("nominee_signature")
        comp_contact_no <- map.property("comp_contact_no")
        tenancy_start <- map.property("tenancy_start")
        tenancy_end <- map.property("tenancy_end")
        owner_signature <- map.property("owner_signature")
        date_of_sign <- map.property("date_of_sign")
        remarks <- map.property("remarks")
        documents <- map.relations("documents")

        
     
       
        
  }
}

struct VehicleRegDocuments: SafeMappable {
    var id:Int = 0
    var reg_id = 0
    var cat = 0
    var status:Int = 0
    var file:String = ""
    var file_original:String = ""
    var remarks:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reg_id <- map.property("reg_id")
        cat <- map.property("cat")
        status <- map.property("status")
        file <- map.property("file")
        file_original <- map.property("file_original")
        remarks <- map.property("remarks")
  }
}

struct UpdateAddressSummaryBase: SafeMappable {
    var data:UpdateAddressData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct UpdateAddressData: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var request_date:String = ""
    var owner_name:String = ""
    var contact_no:String = ""
    var email:String = ""
    var address:String = ""
    var declared_by:String = ""
    var owner_signature:String = ""
    var in_charge_name:String = ""
    var nominee_signature:String = ""
    var date_of_sign:String = ""
    
    var user: CardInfo!
    
    var remarks:String = ""
    
 
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        request_date <- map.property("request_date")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        address <- map.property("address")
        declared_by <- map.property("declared_by")
        owner_signature <- map.property("owner_signature")
        in_charge_name <- map.property("in_charge_name")
        nominee_signature <- map.property("nominee_signature")
        date_of_sign <- map.property("date_of_sign")
        
       
        user <- map.relation("user")
        
        remarks <- map.property("remarks")

        
     
       
        
  }
}
struct UpdateAddress: SafeMappable {
    var submission:UpdateAddressSubmission!
   
    var unit: Unit!
   
  
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("submission")
        
        unit <- map.relation("unit")
      
       
        
  }
}
struct UserInfo: SafeMappable , Codable{
    var id:Int!
    var user_id:Int!
    var profile_picture:String!
    var last_name:String!
    var phone:String!
    var unit_no:Int!
    var mailing_address:String!
    var company_name: String!
    var opn_id = ""
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        id <- map.property("id")
        profile_picture <- map.property("profile_picture")
       
        last_name <- map.property("last_name")
        phone <- map.property("phone")
        unit_no <- map.property("unit_no")
        mailing_address <- map.property("mailing_address")
        company_name <- map.property("company_name")
        opn_id <- map.property("opn_id")
    }
}
struct CardInfo: SafeMappable {
   
    
    var id:Int!
    var account_id:Int!
    var role_id:Int!
    var unit_no = 0
    var account_enabled:Int!
    
    var name:String!
    var email:String!
    var created_at:String = ""
    var updated_at:String = ""
    var userInfo: UserInfo?
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        role_id <- map.property("role_id")
        unit_no <- map.property("unit_no")
        account_enabled <- map.property("account_enabled")
        name <- map.property("name")
        email <- map.property("email")
        userInfo <- map.relation("userinfo")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
    }
}
struct UpdateAddressSubmission: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var request_date:String = ""
    var owner_name:String = ""
    var contact_no:String = ""
    var email:String = ""
    var address:String = ""
    var declared_by:String = ""
    var owner_signature:String = ""
    var in_charge_name:String = ""
    var nominee_signature:String = ""
    var date_of_sign:String = ""
    
    var user: CardInfo!
    
    var remarks:String = ""
    
 
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        request_date <- map.property("request_date")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        address <- map.property("address")
        declared_by <- map.property("declared_by")
        owner_signature <- map.property("owner_signature")
        in_charge_name <- map.property("in_charge_name")
        nominee_signature <- map.property("nominee_signature")
        date_of_sign <- map.property("date_of_sign")
        
       
        user <- map.relation("user")
        
        remarks <- map.property("remarks")

        
     
       
        
  }
}

//UpdateParticulars

struct UpdateParticularsSummaryBase: SafeMappable {
    var data:UpdateParticularsSubmission!
    var owners =  [UpdateParticularsOwner]()
    var tenants = [UpdateParticularsTenant]()
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        owners <- map.relations("owners")
        tenants <- map.relations("tenants")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct UpdateParticulars: SafeMappable {
    var submission:UpdateParticularsSubmission!
    var owners = [UpdateParticularsOwner]()
    var tenants = [UpdateParticularsTenant]()
    var unit: Unit!
  
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("submission")
        owners <- map.relations("owners")
        tenants <- map.relations("tenants")
        
        unit <- map.relation("unit")
      
       
        
  }
}
struct UpdateParticularsSubmission: SafeMappable {
    var id:Int = 0
    var unit_no = 0
    var account_id = 0
    var user_id:Int = 0
    var status = 0
    var view_status = 0
    var ticket:String = ""
    var request_date:String = ""
    var owner_name:String = ""
    var contact_no:String = ""
    var email:String = ""
    var address:String = ""
    var declared_by:String = ""
    var owner_signature:String = ""
    var in_charge_name:String = ""
    var nominee_signature:String = ""
    var date_of_sign:String = ""
    var tenancy_start:String = ""
    var tenancy_end:String = ""
    
    var owners = [UpdateParticularsOwner]()
    var tenants = [UpdateParticularsTenant]()
    var remarks:String = ""
    var user: CardInfo!
 
  
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        unit_no <- map.property("unit_no")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        status <- map.property("status")
        view_status <- map.property("view_status")
        ticket <- map.property("ticket")
        request_date <- map.property("request_date")
        owner_name <- map.property("owner_name")
        contact_no <- map.property("contact_no")
        email <- map.property("email")
        address <- map.property("address")
        declared_by <- map.property("declared_by")
        owner_signature <- map.property("owner_signature")
        in_charge_name <- map.property("in_charge_name")
        nominee_signature <- map.property("nominee_signature")
        date_of_sign <- map.property("date_of_sign")
        tenancy_start <- map.property("tenancy_start")
        tenancy_end <- map.property("tenancy_end")
       
        owners <- map.relations("owners")
        tenants <- map.relations("tenants")
        remarks <- map.property("remarks")

        user <- map.relation("user")
     
       
        
  }
}
struct UpdateParticularsOwner: SafeMappable {
    var id:Int = 0
    var reg_id = 0
    var status:Int = 0
    var owner_name:String = ""
    var owner_nric:String = ""
    var owner_contact_no:String = ""
    var owner_vehicle_no:String = ""
    var owner_photo:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reg_id <- map.property("reg_id")
        status <- map.property("status")
        owner_name <- map.property("owner_name")
        owner_nric <- map.property("owner_nric")
        owner_contact_no <- map.property("owner_contact_no")
        owner_vehicle_no <- map.property("owner_vehicle_no")
        owner_photo <- map.property("owner_photo")
  }
}
struct UpdateParticularsTenant: SafeMappable {
    var id:Int = 0
    var reg_id = 0
    var status:Int = 0
    var tenant_name:String = ""
    var tenant_nric:String = ""
    var tenant_contact_no:String = ""
    var tenant_vehicle_no:String = ""
    var tenant_photo:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        reg_id <- map.property("reg_id")
        status <- map.property("status")
        tenant_name <- map.property("tenant_name")
        tenant_nric <- map.property("tenant_nric")
        tenant_contact_no <- map.property("tenant_contact_no")
        tenant_vehicle_no <- map.property("tenant_vehicle_no")
        tenant_photo <- map.property("tenant_photo")
  }
}


struct MoveIOInspectionBase: SafeMappable {
    var data:MoveInOutSubmission!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct RenovationInspectionBase: SafeMappable {
    var data:RenovationSubmission!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relation("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct RenovationHackingBase: SafeMappable {
    var date:Any!
    var message:String = ""
  
    
    init(_ map: [String : Any]) throws {
        
        date <- map.property("date")
        
        message <- map.property("msg")
        
    }
}
//MARK: ************** RESIDENT FILE SUMMARY ********
struct ResidentFileSummaryBase: SafeMappable {
    var data = [ResidentFileModal]()
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}

struct ResidentFileModal: SafeMappable {
    var submission:ResidentFileSubmissionInfo!
    var cat:ResidentFileCategory?
   
    
    
    
    init(_ map: [String : Any]) throws {
        submission <- map.relation("submission")
        cat <- map.relation("cat")
       
        
  }
}
struct ResidentFileSubmissionInfo: SafeMappable {
    var id:Int = 0
    var account_id: Int = 0
    var cat_id:Int = 0
    var user_id:Int = 0
    var notes: String = ""
    var remarks: String = ""
    var created_at:String = ""
    var status:Int = 0
    var  category: ResidentFileCategory!
    
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        cat_id <- map.property("cat_id")
        user_id <- map.property("user_id")
        notes <- map.property("notes")
        remarks <- map.property("remarks")
        created_at <- map.property("created_at")
        status <- map.property("status")
        category <- map.relation("category")
       
        
  }
}
struct ResidentFileCategory: SafeMappable {
    var id:Int = 0
    var account_id: Int = 0
    var status:Int = 0
    
   
    var docs_category: String = ""
   
   
    
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        status <- map.property("status")
        
        docs_category <- map.property("docs_category")
      
       
        
  }
}
struct EFormSummaryBase: SafeMappable {
    var data = [EFormSummary]()
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        
        data <- map.relations("data")
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct EFormSummary: SafeMappable {
    var id:Int = 0
    var form_type:Int = 0
    var ticket:String = ""
    var status:Int!
    var tenancy_start:String = ""
    var tenancy_end:String = ""
    var reno_start:String = ""
    var reno_end:String = ""
    var response:Int!
    var message:String = ""
    var created_at:String = ""
    var moving_start:String = ""
    var moving_end:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        form_type <- map.property("form_type")
        ticket <- map.property("ticket")
        status <- map.property("status")
        tenancy_start <- map.property("tenancy_start")
        tenancy_end <- map.property("tenancy_end")
        reno_start <- map.property("reno_start")
        reno_end <- map.property("reno_end")
        created_at <- map.property("created_at")
        moving_start <- map.property("moving_start")
        moving_end <- map.property("moving_end")
        response <- map.property("response")
       
        
  }
}


struct FaceSubmissionOptionsModalBase: SafeMappable {
    var data = [FaceSubmissionOption]()
    var message:String = ""
    var response:Bool!
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
    }
}
struct FaceSubmissionOption: SafeMappable {
    var id:Int = 0
    var option:String = ""
    var status:Int = 0
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        option <- map.property("option")
        status <- map.property("status")
    }
}
struct DashboardInfoModalBase: SafeMappable {
    var data = [DashboardInfo]()
    var favourites = [DashboardInfo]()
    var message:String = ""
    var response:Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        favourites <- map.relations("fav_menu")
        message <- map.property("message")
        
        response <- map.property("response")
        
    }
}
struct DashboardInfo: SafeMappable, Codable {
    var name:String = ""
    var id = 0
    var permission = 0
    
    init(_ map: [String : Any]) throws {
        name <- map.property("name")
        id <- map.property("id")
        permission <- map.property("permission")
    }
}
struct HelpInfo: SafeMappable, Codable {
    var ad_title:String = ""
    var ad_image:String = ""
    var website:String = ""
    var description = ""
    var display_order = 0
    var id = 0
    var status = 0
    var assigned_property = 0
    init(_ map: [String : Any]) throws {
        ad_title <- map.property("ad_title")
        ad_image <- map.property("ad_image")
        website <- map.property("website")
        description <- map.property("description")
        display_order <- map.property("display_order")
        id <- map.property("id")
        status <- map.property("status")
        assigned_property <- map.property("assigned_property")
    }
}
struct EConceirgeInfo: SafeMappable, Codable {
    var banner_title:String = ""
    var banner_image:String = ""
    var description:String = ""
    var display_order = 0
    var id = 0
    var status = 0
    var assigned_property = 0
    init(_ map: [String : Any]) throws {
        banner_title <- map.property("banner_title")
        banner_image <- map.property("banner_image")
        description <- map.property("description")
        display_order <- map.property("display_order")
        id <- map.property("id")
        status <- map.property("status")
        assigned_property <- map.property("assigned_property")
    }
}


struct ThinmooInfoModalBase: SafeMappable {
    var data:ThinmooInfo!
   
    var message:String = ""
    var response:Bool!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct ThinmooInfo: SafeMappable {
    var household_device_info:DeviceInfo!
    init(_ map: [String : Any]) throws {
        household_device_info <- map.relation("household_device_info")
    }
}
struct DeviceInfo: SafeMappable {
    var code:Int = 0
    var msg = ""
    var data = [DeviceData]()
    init(_ map: [String : Any]) throws {
        code <- map.property("code")
        msg <- map.property("msg")
        data <- map.relations("data")
    }
}
struct DeviceData: SafeMappable , Codable{
    var deviceId:Int = 0
    var devSn = ""
    var devName = ""
    var deviceModelValue = 0
    var appEkey = ""
    var miniEkey = ""
    var devMac = ""
    var communityId = 0
    init(_ map: [String : Any]) throws {
        deviceId <- map.property("deviceId")
        devSn <- map.property("devSn")
        devName <- map.property("devName")
        deviceModelValue <- map.property("deviceModelValue")
        appEkey <- map.property("appEkey")
        miniEkey <- map.property("miniEkey")
        devMac <- map.property("devMac")
        
        communityId <- map.property("communityId")
    }
}

struct ThinmooRecordBase: SafeMappable {
    var result:Int!
    var message:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
        result <- map.property("result")
        message <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct RemoteDeviceListModalBase: SafeMappable, Codable {
    var data = [DeviceData]()
   // var time:String = ""
    var message:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("msg")
      //  time <- map.property("time")
        code <- map.property("code")
        
    }
}
struct AllDeviceListBase: SafeMappable , Codable{
    var bluetooth_data:[DeviceListModal]  = [DeviceListModal]()
    var remote_data:[DeviceData]  = [DeviceData]()
    var msg:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
        bluetooth_data <- map.relations("bluetooth_data")
        remote_data <- map.relations("remote_data")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct DeviceListModalBase: SafeMappable , Codable{
    var data:[DeviceListModal]  = [DeviceListModal]()
   // var time:String = ""
    var message:String = ""
    var code:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        message <- map.property("msg")
      //  time <- map.property("time")
        code <- map.property("code")
        
    }
}
struct DeviceListModal: SafeMappable , Codable{
    
    var thinmoo: DeviceData!
    var moreinfo: DeviceMoreInfo!
    
    init(_ map: [String : Any]) throws {
        thinmoo <- map.relation("thinmoo")
        moreinfo <- map.relation("moreinfo")
    }
}
struct DeviceMoreInfo: SafeMappable , Codable{
    
   
    
   var  proximity_setting = 0
    
    
    var devSn:String = ""
    var devName:String = ""
    var locations:String = ""
    var status = 0
    
    
    init(_ map: [String : Any]) throws {
        proximity_setting <- map.property("proximity_setting")
       
       
        devSn <- map.property("device_serial_no")
        devName <- map.property("device_name")
        locations <- map.property("locations")
        status <- map.property("status")

    }
}

struct ThinmooTokenBase: SafeMappable {
    var message:String = ""
    var response:Bool!
    var token = ""
    
    init(_ map: [String : Any]) throws {
        message <- map.property("message")
        response <- map.property("response")
        token <- map.property("token")
        
    }
}

struct RemoteDoorOpenBase: SafeMappable {
    var message:String = ""
    var time = ""
    var code = 0
    
    init(_ map: [String : Any]) throws {
        message <- map.property("msg")
        time <- map.property("time")
        code <- map.property("code")
        
    }
}
//MARK: ****************** INVOICE LIST ***************
struct InvoiceListModalBase: SafeMappable {
    var due = [InvoiceModal]()
    var payment_history = [InvoiceModal]()
    var invoice_history = [InvoiceModal]()
    var msg:String = ""
    var code:Int!
    
    
    init(_ map: [String : Any]) throws {
        due <- map.relations("due")
        payment_history <- map.relations("payment_history")
        invoice_history <- map.relations("invoice_history")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct InvoiceSearchModalBase: SafeMappable {
    var records = [InvoiceModal]()
   
    var msg:String = ""
    var code:Int!
    
    
    init(_ map: [String : Any]) throws {
        records <- map.relations("records")
        
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}

struct InvoiceModal: SafeMappable {
    var id = 0
    var invoice_id = 0
    var invoice_no:String = ""
    var invoice_date:String = ""
    var due_date:String = ""
    var batch_no:String = ""
    var invoice_amount:String = ""
    var pdf_file:String = ""
    var payment_status:String = ""
    var status:String = ""
    var received_amount = ""
    var balance_amount = ""
    
    var payment_mode = ""
    var payment_received_date = ""
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        invoice_id <- map.property("invoice_id")
        payment_received_date <- map.property("payment_received_date")
        
        payment_mode <- map.property("payment_mode")
        invoice_no <- map.property("invoice_no")
        invoice_date <- map.property("invoice_date")
        due_date <- map.property("due_date")
        batch_no <- map.property("batch_no")
        invoice_amount <- map.property("invoice_amount")
        pdf_file <- map.property("pdf_file")
        payment_status <- map.property("payment_status")
        status <- map.property("status")
        received_amount <- map.property("amount_received")
        balance_amount <- map.property("balance_amount")
        
    }
}
struct InvoiceDetailModalBase: SafeMappable {
    var result:InvoiceDetailModal!
    var msg:String = ""
    var code:Int!
    
    
    init(_ map: [String : Any]) throws {
        
        result <- map.relation("result")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct InvoiceDetailModal: SafeMappable {
   
    var invoice_no:String = ""
    var invoice_date:String = ""
    var due_date:String = ""
    var batch_no:String = ""
    var invoice_amount:String = ""
    var pdf_file:String = ""
    var details:InvoiceDetailsBase!
    var balance_lable:String = ""
    var balance_amount = 0
    
    init(_ map: [String : Any]) throws {
        invoice_no <- map.property("invoice_no")
        invoice_date <- map.property("invoice_date")
        due_date <- map.property("due_date")
        batch_no <- map.property("batch_no")
        invoice_amount <- map.property("invoice_amount")
        pdf_file <- map.property("pdf_file")
       
        details <- map.relation("details")
        balance_lable <- map.property("balance_lable")
        balance_amount <- map.property("balance_amount")
        
    }
}
struct InvoiceDetailsBase: SafeMappable {
   
    var previous_lists = [InvoiceDetails]()
    var previous_payments = [InvoiceDetails]()
    var current_lists = [InvoiceDetails]()
    var current_payments = [InvoiceDetails]()
    
   
    
    
    init(_ map: [String : Any]) throws {
        previous_lists <- map.relations("previous_lists")
        previous_payments <- map.relations("previous_payments")
        current_lists <- map.relations("current_lists")
        current_payments <- map.relations("current_payments")
      
        
    }
}
struct InvoiceDetails: SafeMappable {
   var id = 0
    var type:String = ""
    var reference_no:String = ""
    var desciption:String = ""
    var amount:String = ""
    var paid = 0
    var balance:String = ""
    var total_amount:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        type <- map.property("type")
        reference_no <- map.property("reference_no")
        desciption <- map.property("desciption")
        amount <- map.property("amount")
        total_amount <- map.property("total_amount")
        paid <- map.property("paid")
        balance <- map.property("balance")
        
    }
}
//MARK: ****************** INVOICE TYPE ***************
struct InvoiceTypeModalBase: SafeMappable {
    var qrtype: Int!
    var file_path:String = ""
    var settings: InvoiceSettings!
    var msg:String = ""
    var code:Int!
    
    
    init(_ map: [String : Any]) throws {
        qrtype <- map.property("qrtype")
        file_path <- map.property("file_path")
        settings <- map.relation("settings")
        msg <- map.property("msg")
        code <- map.property("code")
        
    }
}
struct InvoiceSettings: SafeMappable {
   
    var id:Int = 0
    var account_id:Int = 0
    var share_amount:Int = 0
    var tax:Int = 0
    var due_period_value:Int = 0
    var due_period_type:Int = 0
    var status:Int = 0
    var management_fund_share:String = ""
    var sinking_fund_share:String = ""
    var int_percentage:String = ""
    var tax_percentage:String = ""
    var qrcode_file:String = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        share_amount <- map.property("share_amount")
        tax <- map.property("tax")
        due_period_value <- map.property("due_period_value")
        due_period_type <- map.property("due_period_type")
        status <- map.property("status")
        
        management_fund_share <- map.property("management_fund_share")
        sinking_fund_share <- map.property("sinking_fund_share")
        int_percentage <- map.property("int_percentage")
        tax_percentage <- map.property("tax_percentage")
        qrcode_file <- map.property("qrcode_file")
        
    }
}
struct UploadScreenshotModal: SafeMappable {
    var msg:String = ""
    var code: Int = 0
    
    init(_ map: [String : Any]) throws {
        
        msg <- map.property("msg")
        code <- map.property("code")
    }
}
//MARK: ****************** BOOKING LIST ***************
struct BookingListModalBase: SafeMappable {
    var facility:[BookingModal] = []
    var joininspection:[BookingModal] = []
    var keyhandover:[BookingModal] = []
    var msg: String = ""
    var code = 0
    
    
    init(_ map: [String : Any]) throws {
        facility <- map.relations("facility")
        joininspection <- map.relations("joininspection")
        keyhandover <- map.relations("keyhandover")
        msg <- map.property("msg")
        code <- map.property("code")
    }
}
struct BookingModal: SafeMappable {
    var id:Int = 0
    var type:String = ""
    var date:String = ""
    var time:String = ""
    var ticket:String = ""
    var dateObj = Date()
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        type <- map.property("type")
        date <- map.property("date")
        time <- map.property("time")
        ticket <- map.property("ticket")
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yy"
            let date1 = formatter.date(from: date)
        dateObj = date1 ?? Date()
      
  }
}
//MARK: ************** CHATTERBOX ********

struct ChatterboxCategoryModalBase: SafeMappable {
    var data:[ChatterboxCategory] = []
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}

struct AcceptTermsBase: SafeMappable {
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct TermsTextBase: SafeMappable {
    var data:TermsText!
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct TermsText: SafeMappable {
    var id = 0
    var terms_and_condition = ""
    
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        terms_and_condition <- map.property("terms_and_condition")
        
    }
}
struct TermsStatusBase: SafeMappable {
    var data:TermsStatus!
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct TermsStatus: SafeMappable {
    var id = 0
    var account_id = 0
    var user_id = 0
    var unit_no = 0
    var status = 0
    var created_at = ""
    var updated_at = ""
    
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        account_id <- map.property("account_id")
        user_id <- map.property("user_id")
        unit_no <- map.property("unit_no")
        status <- map.property("status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        
    }
}
struct ChatterboxCategory: SafeMappable {
   
    var id = 0
    var name = ""
    var account_id = 0
    var status = 0
    var created_at = ""
    var updated_at = ""
    
    
    init(_ map: [String : Any]) throws {
       
       
        id <- map.property("id")
        name <- map.property("name")
        account_id <- map.property("account_id")
        status <- map.property("status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        
    }
}
struct ChatterboxListModalBase: SafeMappable {
    var data:[ChatterboxData] = []
    var file_path = ""
    var response = 0
    var status = ""
    
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        file_path <- map.property("file_path")
        status <- map.property("status")
        response <- map.property("response")
        
    }
}
struct ChatterboxData: SafeMappable {
  
    var info:ChatterboxInfo!
    var category_info: ChatterboxCategoryInfo!
    var userdata: ChatterboxUserInfo!
    var comments:[ChatterboxComment] = []
    var reports:[ChatterboxReport] = []
    
    init(_ map: [String : Any]) throws {
       
        info <- map.relation("info")
        category_info <- map.relation("category_info")
        userdata <- map.relation("userdata")
        comments <- map.relations("comments")
        reports <- map.relations("reports")
        
    }
}

struct ChatterboxInfo: SafeMappable {
   
    var id = 0
    var ticket = ""
    var category = 0
    var upload_1 = ""
    var subject = ""
    var notes = ""
    var unit_no = 0
    var user_id = 0
    var status = 0
    var created_at = ""
    var updated_at = ""
    
    
    init(_ map: [String : Any]) throws {
       
       
        id <- map.property("id")
        ticket <- map.property("ticket")
        category <- map.property("category")
        upload_1 <- map.property("upload_1")
        subject <- map.property("subject")
        notes <- map.property("notes")
        unit_no <- map.property("unit_no")
        user_id <- map.property("user_id")
        status <- map.property("status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        
    }
}

struct ChatterboxCategoryInfo: SafeMappable {
   
    var id = 0
    var name = ""
    var status = 0
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        name <- map.property("name")
        status <- map.property("status")
        
    }
}

struct ChatterboxUserInfo: SafeMappable {
  
    var id = 0
    var first_name = ""
    var last_name = ""
    var profile_picture = ""
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        first_name <- map.property("first_name")
        last_name <- map.property("last_name")
        profile_picture <- map.property("profile_picture")
        
    }
}
struct ChatterboxComment: SafeMappable {
   
    var id = 0
    var comment = ""
    var user_id = 0
    var first_name = ""
    var last_name = ""
    var profile_picture = ""
    var created_at = ""
    var updated_at = ""
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        comment <- map.property("comment")
        user_id <- map.property("user_id")
        first_name <- map.property("first_name")
        last_name <- map.property("last_name")
        profile_picture <- map.property("profile_picture")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
    }
}
struct ChatterboxReport: SafeMappable {
   
    var id = 0
    var remark = ""
    var user_id = 0
    var first_name = ""
    var last_name = ""
    var profile_picture = ""
    var created_at = ""
    var updated_at = ""
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        remark <- map.property("remar")
        user_id <- map.property("user_id")
        first_name <- map.property("first_name")
        last_name <- map.property("last_name")
        profile_picture <- map.property("profile_picture")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
    }
}
struct ChatterboxDetailModalBase: SafeMappable {
    var data:ChatterboxData!
    var file_path = ""
    var response = 0
    var status = ""
    
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relation("data")
        file_path <- map.property("file_path")
        status <- map.property("status")
        response <- map.property("response")
        
    }
}
struct ChatterboxCommentBase: SafeMappable {
   
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        
        message <- map.property("message")
        response <- map.property("response")
        
    }
}

struct ChatterboxBlockedListBase: SafeMappable {
   
    var response = 0
    var message = ""
    var data: [ChatterboxBlockedData] = []
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct ChatterboxBlockedData: SafeMappable {
   
    var user_id = 0
    var first_name = ""
    var last_name = ""
    var profile_picture = ""
    var block_status = 0
    var blocked_date = ""
    
    init(_ map: [String : Any]) throws {
       
        
        user_id <- map.property("user_id")
        first_name <- map.property("first_name")
        last_name <- map.property("last_name")
        profile_picture <- map.property("profile_picture")
        block_status <- map.property("block_status")
        blocked_date <- map.property("blocked_date")
        
    }
}


struct OmiseCardsBase: SafeMappable {
    var data:[OmiseCardInfo] = []
   
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
       
    }
}

struct OmiseCardInfo: SafeMappable {
    var id = ""
    var bank = ""
    var brand = ""
    var country = ""
    var expiration_month = ""
    var expiration_year = ""
    var financing = ""
    var last_digits = ""
    var livemode = 0
    var name = ""
    var object = ""
    var security_code_check = 0
    
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        bank <- map.property("bank")
        brand <- map.property("brand")
        country <- map.property("country")
        expiration_month <- map.property("expiration_month")
        expiration_year <- map.property("expiration_year")
        financing <- map.property("financing")
        
        last_digits <- map.property("last_digits")
        livemode <- map.property("livemode")
        name <- map.property("name")
        object <- map.property("object")
        security_code_check <- map.property("security_code_check")
        
    }
}
//MARK: Market Place
struct AdsTypeBase: SafeMappable {
    var data:[AdsType] = []
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct AdsType: SafeMappable, Codable {
    var id = 0
    var account_id = 0
    var type = ""
   
    var status = 0
    var created_at = ""
    var updated_at = ""
    
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        account_id <- map.property("account_id")
        type <- map.property("type")
        
        status <- map.property("status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        
    }
}

struct AdSubmitBase: SafeMappable {
    var result:AdData!
    var response = 0
    var message = ""
    
    
    init(_ map: [String : Any]) throws {
       
        result <- map.relation("result")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct AdData: SafeMappable {
    var user_id = ""
    var item_condition = ""
    var title = ""
    var notes = ""
    var price = ""
    var account_id = 0
    var unit_no = 0
    var ticket = ""
    var id = 0
    var created_at = ""
    var updated_at = ""
    
    
    init(_ map: [String : Any]) throws {
       
        user_id <- map.property("user_id")
        item_condition <- map.property("item_condition")
        title <- map.property("title")
        notes <- map.property("notes")
        price <- map.property("price")
        account_id <- map.property("account_id")
        unit_no <- map.property("unit_no")
        ticket <- map.property("ticket")
        
        
        id <- map.property("id")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        
    }
}

struct AdDetailBase: SafeMappable {
    var data:AdDetail!
    var response = 0
    var status = ""
    var file_path = ""
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relation("data")
        status <- map.property("status")
        file_path <- map.property("file_path")
        response <- map.property("response")
        
    }
}
struct AdDetail: SafeMappable , Codable{
    var id = 0
    var title = ""
    var notes = ""
    var price = ""
    var ticket = ""
    var ref_no = ""
    var condition_info: AdsType!
    var images = [AdImage]()
    var userdata : AdUserData!
    var propetyinfo : PropData!
    var like_status = 0
    var status = 0
    var likes_count = 0
    var members_count : Int!
    var created_at = ""
    var registered_status = 0
    var registered_count = 0
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        title <- map.property("title")
        notes <- map.property("notes")
        price <- map.property("price")
        ticket <- map.property("ticket")
        ref_no <- map.property("ref_no")
        members_count <- map.property("members_count")
        condition_info <- map.relation("condition_info")
        images <- map.relations("images")
        userdata <- map.relation("userdata")
        propetyinfo <- map.relation("propetyinfo")
        like_status <- map.property("like_status")
        status  <- map.property("status")
        likes_count <- map.property("likes_count")
        created_at <- map.property("created_at")
        registered_status <- map.property("registered_status")
        registered_count <- map.property("registered_count")
       
        
    }
}

struct PropData: SafeMappable , Codable{
    var id = 0
    var property = ""
   
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        property <- map.property("property")
       
        
    }
}
struct AdImage: SafeMappable, Codable {
    var id = 0
    var ref_id = 0
    var status = 0
    var upload = ""
    var created_at = ""
    var updated_at = ""
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        ref_id <- map.property("ref_id")
        status <- map.property("status")
        created_at <- map.property("created_at")
        updated_at <- map.property("updated_at")
        upload <- map.property("upload")
        
    }
}
struct AdUserData: SafeMappable, Codable {
   
    var id = 0
    var first_name = ""
    var last_name = ""
    var profile_picture = ""
    
    init(_ map: [String : Any]) throws {
       
        
        id <- map.property("id")
        first_name <- map.property("first_name")
        last_name <- map.property("last_name")
        profile_picture <- map.property("profile_picture")
        
    }
}


struct MyAdsListBase: SafeMappable {
    var result  = [AdDetail]()
    var response = 0
    var message = ""
    var file_path = ""
    
    init(_ map: [String : Any]) throws {
       
        result <- map.relations("result")
        message <- map.property("message")
        response <- map.property("response")
        file_path <- map.property("file_path")
        
    }
}
struct MarketPlaceBlockedListBase: SafeMappable {
   
    var response = 0
    var message = ""
    var data: [MarketPlaceBlockedData] = []
    var file_path = ""
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        file_path <- map.property("file_path")
        
    }
}
struct MarketPlaceBlockedData: SafeMappable {
   
    var id = 0
    var info_id = 0
    var first_name = ""
    var last_name = ""
    var email = ""
    var profile_picture = ""
    var blocked_date = ""
    
    init(_ map: [String : Any]) throws {
       
        
        id <- map.property("id")
        info_id <- map.property("info_id")
        first_name <- map.property("first_name")
        last_name <- map.property("last_name")
        email <- map.property("email")
        profile_picture <- map.property("profile_pic")
        blocked_date <- map.property("blocked_date")
        
    }
}

//ADDRESS BOOK
struct ContactListBase: SafeMappable {
   
    var response = 0
    var message = ""
    var data: [ContactdData] = []
    
    init(_ map: [String : Any]) throws {
       
        data <- map.relations("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct ContactdData: SafeMappable {
   
    var id = 0
    var user_id = 0
    var account_id = 0
    var unit_no = 0
    var name = ""
    var mobile = ""
    var email = ""
    var id_number = ""
    var vehicle_no = ""
    
    init(_ map: [String : Any]) throws {
       
        
        id <- map.property("id")
        user_id <- map.property("user_id")
        account_id <- map.property("account_id")
        unit_no <- map.property("unit_no")
        name <- map.property("name")
        mobile <- map.property("mobile")
        email <- map.property("email")
        id_number <- map.property("id_number")
        vehicle_no <- map.property("vehicle_no")
        
    }
}



struct Book: Codable {
   var id: String?
  var title: String
  var numberOfPages: Int
  var author: String
}

//MARK: ************ Magazine List  **********
struct MagazineListBase: SafeMappable {
    var data = [Magazine]()
    var file_path = ""
    var message:String = ""
    var response = 0
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("result")
        file_path <- map.property("file_path")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct Magazine: SafeMappable {
    var id = 0
    var title = ""
    var thumbnail = ""
    var file = ""
    var created_at = ""
    
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        title <- map.property("title")
        thumbnail <- map.property("thumbnail")
        file <- map.property("file")
        created_at <- map.property("created_at")
        
    }
}
//MARK: ************ UserGuide List  **********
struct UserGuideListBase: SafeMappable {
    var data = [UserGuide]()
    var file_path = ""
    var message:String = ""
    var response = 0
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("result")
        file_path <- map.property("file_path")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct UserGuide: SafeMappable {
    var id = 0
    var title = ""
    var url_type = 1
    var url_link = ""
    var file = ""
    var created_at = ""
    
    
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        url_type <- map.property("url_type")
        url_link <- map.property("url_link")
        title <- map.property("title")
        file <- map.property("file")
        created_at <- map.property("created_at")
        
    }
}

