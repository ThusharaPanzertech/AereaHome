//
//  FirestoreChatModal.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 01/04/24.
//

import Foundation
import Tailor
import FirebaseFirestore


struct ChatDataMessage: SafeMappable {
    var listingItem: Listingtem!
    var memberIds = [String]()
    var members: NSDictionary!
    var messages: [ChatMessage]!
   var documentId = ""
    var unreadCount = 0
    
    init(_ map: [String : Any]) throws {
        
        listingItem <- map.relation("listingItem")
        memberIds <- map.property("memberIds")
        members <- map.property("members")
        messages <- map.relations("messages")
        

    }
}
struct ChatMessage: SafeMappable {
    var attachedImageUrl: String = ""
    var message: String = ""
    var senderUserId: String = ""
    var sentAt: Timestamp!
    var uuid: String = ""
    
    init(_ map: [String : Any]) throws {
        
        attachedImageUrl <- map.property("attachedImageUrl")
        message <- map.property("message")
        senderUserId <- map.property("senderUserId")
        sentAt <- map.property("sentAt")
        uuid <- map.property("uuid")

    }
}
struct Listingtem: SafeMappable {
    var id: String = ""
    var price: String = ""
    var sellerUserId: String = ""
    var thumbnailUrl: String = ""
    var title: String = ""
    
    init(_ map: [String : Any]) throws {
        
        id <- map.property("id")
        price <- map.property("price")
        sellerUserId <- map.property("sellerUserId")
        thumbnailUrl <- map.property("thumbnailUrl")
        title <- map.property("title")

    }
}
/*
struct Listingtem {
    var id: String
    var price: String
    var sellerUserId: String
    var thumbnailUrl: String
    var title: String?
   
    
    init?(data: [String: Any]) {
        guard let id = data["id"] as? String,
            let price = data["price"] as? String,
            let sellerUserId = data["sellerUserId"] as? String,
            let thumbnailUrl = data["thumbnailUrl"] as? String,
            let title = data["title"] as? String else {
                return nil
        }
        self.id = id
        self.price = price
        self.sellerUserId = sellerUserId
        self.thumbnailUrl = thumbnailUrl
        self.title = title
    }
}
*/
