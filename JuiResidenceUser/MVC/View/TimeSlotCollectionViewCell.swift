//
//  TimeSlotCollectionViewCell.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 02/08/21.
//

import UIKit

class TimeSlotCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var view_Outer: UIView!
}
class ImageCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var view_img: UIImageView!
    @IBOutlet weak var btn_img: UIButton!
}
class HomeIconCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_Heading: UILabel!
    @IBOutlet weak var lbl_NotificationCount: UILabel!
    @IBOutlet weak var img_Icon: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Icon: UIButton!
    @IBOutlet weak var btn_Remove: UIButton!
}
class DocumentCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_DocumentName: UILabel!
    @IBOutlet weak var txt_DocumentName: UITextView!
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var imgIcon: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Icon: UIButton!
    @IBOutlet weak var btn_Select: UIButton!
}
class DeviceCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_DeviceName: UILabel!
    @IBOutlet weak var imgIcon: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Icon: UIButton!
}
class TimingCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var btn_Add: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Close: UIButton!
}
class DefectTypeCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var txt_DefectType: UITextField!
    @IBOutlet weak var lbl_Title: UILabel!
}
class FaceollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_FaceName: UILabel!
    @IBOutlet weak var imgFace: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Delete: UIButton!
    @IBOutlet weak var bottomSpace: NSLayoutConstraint!
    @IBOutlet weak var lbl_RejectedReason: UILabel!
}
class ChatterBoxCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Username: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var imgView_User: UIImageView!
}
class ChatterBoxCategoryCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Category: UIButton!
    
}
class AddImageCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Image: UIButton!
    @IBOutlet weak var btn_close: UIButton!
    @IBOutlet weak var img: UIImageView!
}

class MarketPlaceItemCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_More: UIButton!
    @IBOutlet weak var btn_Favorite: UIButton!
    @IBOutlet weak var img_Item: UIImageView!
    @IBOutlet weak var lbl_ItemName: UILabel!
    @IBOutlet weak var lbl_ItemPrice: UILabel!
    @IBOutlet weak var lbl_ItemCondition: UILabel!
    @IBOutlet weak var img_User: UIImageView!
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var view_Info: UIView!
    @IBOutlet weak var lbl_Info: UILabel!
    @IBOutlet weak var lbl_Likes: UILabel!
    
}

class MagazineCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var lbl_MagazineName: UILabel!
    @IBOutlet weak var img_Magazine: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Icon: UIButton!
}
