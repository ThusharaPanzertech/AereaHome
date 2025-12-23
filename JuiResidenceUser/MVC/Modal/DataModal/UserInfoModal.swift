//
//  UserInfoModal.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 09/08/21.
//

import Foundation
import Tailor

struct UserInfoModalBase: SafeMappable, Codable{
    static var currentUser:UserInfoModalBase? = nil
    var data: UserData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}

struct UnitListBase: SafeMappable , Codable{
    var data = [UnitData]()
    var currentUnit:UnitData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relations("data")
        currentUnit <- map.relation("current_unit")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct UnitData: SafeMappable, Codable {
    
    var unit:String = ""
    var building:String = ""
    var property:String = ""
    var role:String = ""
    var id = 0
    var unit_id = 0
    var building_id = 0
    var property_id = 0
    var role_id = 0
    var info_id = 0
    
    init(_ map: [String : Any]) throws {
       
        id <- map.property("id")
        unit_id <- map.property("unit_id")
        building_id <- map.property("building_id")
        property_id <- map.property("property_id")
        role_id <- map.property("role_id")
        info_id <- map.property("info_id")
        unit <- map.property("unit")
        building <- map.property("building")
        property <- map.property("property")
        role <- map.property("role")
       
        
    }
}
struct SwitchUnitBase: SafeMappable {
    var data: SwitchUnitUserData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}

struct GetSwitchIdBase: SafeMappable {
    var data: SwitchIdData!
    var message:String = ""
    var response:Int!
    
    init(_ map: [String : Any]) throws {
        data <- map.relation("data")
        message <- map.property("message")
        response <- map.property("response")
        
    }
}
struct SwitchIdData: SafeMappable {
    var switch_id:Int!
    var unit_id:Int!
    var property:Int!
    var user:Int!
    
    init(_ map: [String : Any]) throws {
        switch_id <- map.property("switch_id")
        unit_id <- map.property("unit_id")
        property <- map.property("property")
        user <- map.property("user")
        
    }
}
struct SwitchUnitUserData: SafeMappable {
   

    var name:String = ""
    var email:String = ""
    var email_verified_at:String = ""
    var deactivated_date:String = ""
    var id = 0
    var account_id = 0
    var role_id = 0
    var user_info_id = 0
    var building_no = 0
    var unit_no = 0
    var primary_contact = 0
    var account_enabled = 0
    var status = 0
    
    init(_ map: [String : Any]) throws {

        id <- map.property("id")
        account_id <- map.property("account_id")
        role_id <- map.property("role_id")
        user_info_id <- map.property("user_info_id")
        building_no <- map.property("building_no")
        unit_no <- map.property("unit_no")
        primary_contact <- map.property("primary_contact")
        account_enabled <- map.property("account_enabled")
        status <- map.property("status")
        name <- map.property("name")
        email <- map.property("email")
        email_verified_at <- map.property("email_verified_at")
        deactivated_date <- map.property("deactivated_date")
      
        
        
    }
}
struct UserData: SafeMappable , Codable{
    var user:UserModal!
    var role:RoleModal!
    var moreInfo:MoreInfoModal!
    var unit:UnitModal!
    var property:PropertyModal!
    var notifications:NotificationModal!
    var permissions:[PermissionModal] = []
    var eforms_modules: [EFormModules] = []
    var modules:[ModulesModal] = []
    var thinmoo_appId = ""
    var file_path: String!
    var OPN_PKEY = ""
    var DOOR_DEVICES_CACHE_TTL = ""
    var SLIDER_TIME_INTERVAL = ""
    var faceids = [FaceIds]()
    var sliders = [SliderData]()
    var favourites: [DashboardInfo]!
    var help_banner: [HelpInfo]!
    var econcierge: [EConceirgeInfo]!
    var marketplace_item : [AdDetail]!
    init(_ map: [String : Any]) throws {
        OPN_PKEY <- map.property("OPN_PKEY")
        SLIDER_TIME_INTERVAL <- map.property("SLIDER_TIME_INTERVAL")
        DOOR_DEVICES_CACHE_TTL <- map.property( "DOOR_DEVICES_CACHE_TTL")
        user <- map.relation("user")
        role <- map.relation("role")
        moreInfo <- map.relation("moreinfo")
        unit <- map.relation("unit")
        property <- map.relation("property")
        notifications <- map.relation("notification")
        permissions <- map.relations("permissions")
        modules <- map.relations("modules")
        file_path <- map.property("file_path")
        thinmoo_appId <- map.property("thinmoo_appId")
        faceids <- map.relations("face_ids")
        sliders <- map.relations("sliders")
        eforms_modules <- map.relations("eforms_modules")
        favourites <- map.relations("fav_menu")
        help_banner <- map.relations("help_banner")
        econcierge <- map.relations("econcierge")
        marketplace_item <- map.relations("marketplace_item")
  }
}
struct UserModal: SafeMappable, Codable {
    var id:Int!
    var account_id:Int!
    var role_id:Int!
    var unit_no:Int!
    var name:String!
    var email:String!
    var userinfo : UserInfo!
  //  var faceids = [FaceIds]()
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        role_id <- map.property("role_id")
        unit_no <- map.property("unit_no")
        name <- map.property("name")
        email <- map.property("email")
        userinfo <- map.relation("userinfo")
    }
}
struct FaceIds: SafeMappable, Codable {
    var id:Int!
    var option_id:Int!
    var others:String!
    var face_picture:String!
    var status = 0
    var reason = ""
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        option_id <- map.property("option_id")
        others <- map.property("others")
        face_picture <- map.property("face_picture")
        status <- map.property("status")
        status <- map.property("status")
        reason <- map.property("reason")
    }
}
struct SliderData: SafeMappable, Codable {
    var id:Int!
    var banner_title:String!
    var banner_image:String!
    var description = ""
    var banner_url_type = 0
    var banner_url = ""
    var module = ""
    var ref_id = 0
    var status = 0
    var assigned_property = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        banner_title <- map.property("banner_title")
        banner_image <- map.property("banner_image")
        description <- map.property("description")
        banner_url_type <- map.property("banner_url_type")
        banner_url <- map.property("banner_url")
        module <- map.property("module")
        ref_id <- map.property("ref_id")
        status <- map.property("status")
        assigned_property   <- map.property("assigned_property")
       
    }
}
struct UserInfoModal: SafeMappable {
    var user_id:Int!
    var profile_picture:String!
    var last_name:String!
    var phone:String!
    var unit_no:Int!
    var mailing_address:String!
    var postal_code: String!
    var company_name: String!
    var opn_id = ""
      
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        profile_picture <- map.property("profile_picture")
       
        last_name <- map.property("last_name")
        phone <- map.property("phone")
        unit_no <- map.property("unit_no")
        mailing_address <- map.property("mailing_address")
        postal_code <- map.property("postal_code")
        company_name <- map.property("company_name")
        opn_id <- map.property("opn_id")
    }
}

struct RoleModal: SafeMappable , Codable{
    var id:Int!
    var status:Int!
    var account_id:Int!
    var name:String!
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        account_id <- map.property("account_id")
        name <- map.property("name")
        status <- map.property("status")
        
    }
}
struct MoreInfoModal: SafeMappable, Codable {
    var user_id:Int!
    var profile_picture:String!
    var last_name:String!
    var phone:String!
    var unit_no:Int!
    var mailing_address:String!
    var postal_code:String!
    var company_name: String!
    var face_picture:String!
    init(_ map: [String : Any]) throws {
        user_id <- map.property("user_id")
        profile_picture <- map.property("profile_picture")
        last_name <- map.property("last_name")
        phone <- map.property("phone")
        unit_no <- map.property("unit_no")
        postal_code <- map.property("postal_code")
        mailing_address <- map.property("mailing_address")
        company_name <- map.property("company_name")
        face_picture <- map.property("face_picture")
    }
}
struct UnitModal: SafeMappable , Codable{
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
struct NotificationModal: SafeMappable , Codable{
    var announcement:Int = 0
   
    
    init(_ map: [String : Any]) throws {
        announcement <- map.property("announcement")
        
        
    }
}

struct PropertyModal: SafeMappable, Codable {
    var id:Int!
    var company_name:String!
    var company_email:String!
    var company_contact:String!
    var company_address:String!
    var company_logo:String!
    var default_bg = ""
    var security_option = 0
    var faq_bg = ""
    var facial_reg_bg = ""
    var condodocs_bg = ""
    var resident_fileupload_bg = ""
    var inspection_bg = ""
    var announcement_bg = ""
    var defect_bg = ""
    var feedback_bg = ""
    var facilities_bg = ""
    var takeover_bg = ""
    var takeover_timing = ""
    var inspection_timing = ""
    var takeover_blockout_days = ""
    var inspection_blockout_days = ""
    var visitor_management_bg = ""
    var visitor_limit = false
    var visitors_allowed = 0
    var takeover_availability_start = 0
    var inspection_availability_start = 0
    var qrcode_option = 0
    var defect_max_limit = 100
    var open_for_registration = 0
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        open_for_registration <- map.property("open_for_registration")
        defect_max_limit <- map.property("defect_max_limit")
        security_option  <- map.property("security_option")
        company_name <- map.property("company_name")
        company_email <- map.property("company_email")
        company_contact <- map.property("company_contact")
        company_address <- map.property("company_address")
        company_logo <- map.property("company_logo")
        default_bg <- map.property("default_bg")
        faq_bg  <- map.property("faq_bg")
        inspection_bg <- map.property("inspection_bg")
        announcement_bg <- map.property("announcement_bg")
        defect_bg <- map.property("defect_bg")
        resident_fileupload_bg <- map.property("resident_fileupload_bg")
        condodocs_bg <- map.property("condodocs_bg")
        feedback_bg <- map.property("feedback_bg")
        facilities_bg <- map.property("facilities_bg")
        takeover_bg <- map.property("takeover_bg")
        facial_reg_bg <- map.property("facial_reg_bg")
        takeover_timing <- map.property("takeover_timing")
        inspection_timing <- map.property("inspection_timing")
        takeover_blockout_days <- map.property("takeover_blockout_days")
        inspection_blockout_days <- map.property("inspection_blockout_days")
        visitor_management_bg <- map.property("visitor_management_bg")
        visitor_limit <- map.property("visitor_limit")
        visitors_allowed <- map.property("visitors_allowed")
        takeover_availability_start <- map.property("takeover_availability_start")
        inspection_availability_start <- map.property("inspection_availability_start")
        qrcode_option  <- map.property("qrcode_option")
    }
}
    struct PermissionModal: SafeMappable, Codable {
        var id:Int!
        var user_id:Int!
        var module_id:String!
        var view:Int!
        var create:Int!
        var edit:Int!
        var delete:Int!
        var status:Int!
        var permission = 0
        var blocked = 0
        
        init(_ map: [String : Any]) throws {
            id <- map.property("id")
            user_id <- map.property("user_id")
            module_id <- map.property("module_id")
            view <- map.property("view")
            create <- map.property("create")
            edit <- map.property("edit")
            delete <- map.property("delete")
            status <- map.property("status")
            permission  <- map.property("permission")
            blocked <- map.property("blocked")
        }
}
struct ModulesModal: SafeMappable , Codable{
    var id:Int!
    var type:Int!
    var name:String!
    var status:Int!
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        type <- map.property("type")
        name <- map.property("name")
        status <- map.property("status")
        
    }
}
struct EFormModules: SafeMappable, Codable {
    var id:Int!
    var property_id:Int!
    var module_id = ""
    var view:Int!
    var create:Int!
    var edit:Int!
    var delete:Int!
    var status:Int!
    
    var type:Int!
    var name:String!
    
    init(_ map: [String : Any]) throws {
        id <- map.property("id")
        property_id <- map.property("property_id")
        module_id <- map.property("module_id")
        view <- map.property("view")
        create <- map.property("create")
        edit <- map.property("edit")
        delete <- map.property("delete")
        status <- map.property("status")
        type <- map.property("type")
        name <- map.property("name")
        status <- map.property("status")
        
    }
}

