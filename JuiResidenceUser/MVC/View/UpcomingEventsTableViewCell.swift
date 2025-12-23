//
//  UpcomingEventsTableViewCell.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 01/08/21.
//

import UIKit

class UpcomingEventsTableViewCell: UITableViewCell {
    
    //Outlets
    @IBOutlet weak var lbl_Event: UILabel!
    @IBOutlet weak var vw_background: UIView!
   
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }

}
class BlockedUserTableViewCell: UITableViewCell {
    
    //Outlets
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Username: UILabel!
    @IBOutlet weak var lbl_UnreadCount: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var imgView_User: UIImageView!
    @IBOutlet weak var btn_Unblock: UIButton!
   
    override func awakeFromNib() {
        super.awakeFromNib()
        if btn_Unblock != nil{
            // Initialization code
            btn_Unblock.layer.borderWidth = 1.0
            btn_Unblock.layer.masksToBounds = true
            btn_Unblock.layer.cornerRadius = 15
            btn_Unblock.layer.borderColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0).cgColor
            //themeColor.cgColor
            btn_Unblock.setTitleColor(themeColor, for: .normal)
            btn_Unblock.backgroundColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0)
        }
        if lbl_UnreadCount != nil{
            lbl_UnreadCount.layer.masksToBounds = true
            lbl_UnreadCount.layer.cornerRadius = 10
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }

}

class AnnouncementTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_IndexNo: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_Mesage: UILabel!
    @IBOutlet weak var lbl_Date: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var view_Unread: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

class DefectsTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var lbl_Remarks: UILabel!
    @IBOutlet weak var lbl_Location: UILabel!
    @IBOutlet weak var lbl_DefectType: UILabel!
    @IBOutlet weak var img_Photo: UIImageView!
    @IBOutlet weak var btn_Photo: UIButton!
    @IBOutlet weak var img_RectifiedPhoto: UIImageView!
    @IBOutlet weak var btn_RectifiedPhoto: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_Comments: UILabel!
    @IBOutlet weak var btn_Agree: UIButton!
    @IBOutlet weak var btn_Disagree: UIButton!
    @IBOutlet weak var txtRemarks: UITextView!
    
    @IBOutlet  var arr_remarksView: [UIView]!
    @IBOutlet  var arr_agreeView: [UIView]!
    
    @IBOutlet weak var view_Logs: UIView!
    @IBOutlet weak var topspace_UserRemarks: NSLayoutConstraint!
    @IBOutlet weak var btn_Logs: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
            // Initialization code
        if txtRemarks != nil{
            txtRemarks.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
            txtRemarks.text = "Enter remarks"
            txtRemarks.textColor = placeholderColor
            view_Outer.layer.cornerRadius = 10
            
            txtRemarks.layer.cornerRadius = 20.0
            txtRemarks.layer.masksToBounds = true
        }
                  
            
        
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
//tt    override func prepareForReuse() {
//           super.prepareForReuse()
//        if img_Photo != nil{
//            img_Photo.image = nil
//        }
//        if img_RectifiedPhoto != nil{
//            img_RectifiedPhoto.image = nil
//        }
//       }

}
class DefectsListTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var txt_Remarks: UITextField!
    @IBOutlet weak var txt_DefectType: UITextField!
    @IBOutlet weak var txt_Locatio: UITextField!
    @IBOutlet weak var btn_Location: UIButton!
    @IBOutlet weak var btn_DefectType: UIButton!
    @IBOutlet weak var img_Photo: UIImageView!
    @IBOutlet weak var btn_Photo: UIButton!
    @IBOutlet weak var btn_Delete: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet var arr_TextFields: [UITextField]!
    @IBOutlet weak var view_Imgbackground: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        for field in arr_TextFields{
            field.layer.cornerRadius = 21.0
               field.layer.masksToBounds = true
            
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        view_Imgbackground.layer.masksToBounds = true
        view_Imgbackground.layer.cornerRadius = 10.0
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class DefectsSummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var lbl_Ticket: UILabel!
    @IBOutlet weak var lbl_Reference: UILabel!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var lbl_CompletionDate: UILabel!
    @IBOutlet weak var lbl_ApptDate: UILabel!
    @IBOutlet weak var btn_View: UIButton!
    @IBOutlet weak var btn_Inspection
    : UIButton!
    @IBOutlet weak var btn_HandOver: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Status: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
           
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class FileSummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var btn_View: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Status: UILabel!
    @IBOutlet weak var lbl_Category: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class BookingSummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_BookingType: UILabel!
    @IBOutlet weak var lbl_BookingDate: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class FormsUploadTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var btn_Category: UIButton!
    @IBOutlet weak var img_File: UIImageView!
    @IBOutlet weak var btn_Photo: UIButton!
    @IBOutlet weak var btn_Delete: UIButton!
    @IBOutlet weak var view_Outer: UIView!
   // @IBOutlet weak var txt_FileName: UITextField!
    @IBOutlet weak var lbl_FileName: UILabel!
    @IBOutlet var view_Category: UIView!
    @IBOutlet weak var lbl_Index: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        view_Outer.layer.borderWidth = 1.0
        view_Outer.layer.borderColor = UIColor.white.cgColor
        view_Outer.layer.cornerRadius = 8.0
        
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class FacilitySummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Facility: UILabel!
    @IBOutlet weak var lbl_Date: UILabel!
    @IBOutlet weak var lbl_PaymentStatus: UILabel!
    @IBOutlet weak var lbl_RefundStatus: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
           
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class CardInfoTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_CardNo: UILabel!
    @IBOutlet weak var btn_More: UIButton!
    @IBOutlet weak var img_Card: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    
    @IBOutlet weak var lbl_Defaulto: UILabel!
    @IBOutlet weak var lbl_Selected: UILabel!
    @IBOutlet weak var leading_Space: NSLayoutConstraint!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
        lbl_Defaulto.layer.borderWidth = 1.0
        lbl_Defaulto.layer.masksToBounds = true
        lbl_Defaulto.layer.cornerRadius = 12
        lbl_Defaulto.layer.borderColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0).cgColor
        lbl_Selected.layer.borderWidth = 1.0
        lbl_Selected.layer.masksToBounds = true
        lbl_Selected.layer.cornerRadius = 12
        lbl_Selected.layer.borderColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0).cgColor
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class InvoiceSummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_InvoiceDate: UILabel!
    @IBOutlet weak var lbl_InvoiceNo: UILabel!
    @IBOutlet weak var lbl_InvoiceAmount: UILabel!
    @IBOutlet weak var lbl_AmountPaid: UILabel!
    @IBOutlet weak var lbl_DueDate: UILabel!
    @IBOutlet weak var lbl_Status: UILabel!
    @IBOutlet weak var lbl_Reference: UILabel!
    @IBOutlet weak var btn_pdf: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
           
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class PaymentHistoryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_InvoiceDate: UILabel!
    @IBOutlet weak var lbl_InvoiceNo: UILabel!
    @IBOutlet weak var lbl_PaymentDate: UILabel!
    @IBOutlet weak var lbl_AmountPaid: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
           
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class InvoiceDetailTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Type: UILabel!
    @IBOutlet weak var lbl_Desc: UILabel!
    @IBOutlet weak var lbl_Amount: UILabel!
    @IBOutlet weak var lbl_PaidAmount: UILabel!
    @IBOutlet weak var lbl_BalAmount: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
           
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class FAQTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Question: UILabel!
    @IBOutlet weak var height_Question: NSLayoutConstraint!
    @IBOutlet weak var lbl_Answer: UILabel!
    @IBOutlet weak var btn_Details: UIButton!
    @IBOutlet weak var img_Arrow: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
            super.setSelected(selected, animated: animated)
            // Configure the view for the selected state
        }
        
        func set(content: FAQExpandableItem) {
            self.lbl_Question.text = content.question
            self.lbl_Answer.text = content.isExpanded ? content.answer : ""
        }

   

}

class VisitorsSummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Cancelled: UILabel!
    @IBOutlet weak var lbl_BookingId: UILabel!
    @IBOutlet weak var lbl_DateOfVisit: UILabel!
    @IBOutlet weak var lbl_InvitedBy: UILabel!
    @IBOutlet weak var btn_View: UIButton!
    @IBOutlet weak var btn_Cancel: UIButton!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_Purpose: UILabel!
    @IBOutlet weak var lbl_Status: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
     /*   btn_View.layer.cornerRadius = 10.0
        btn_View.layer.borderWidth = 1.0
        btn_View.layer.borderColor = UIColor.white.cgColor
        
        btn_Cancel.layer.cornerRadius = 10.0
        btn_Cancel.layer.borderWidth = 1.0
        btn_Cancel.layer.borderColor = UIColor(red: 195/255, green: 29/255, blue: 39/255, alpha: 1.0).cgColor
        btn_Cancel.setTitleColor(UIColor(red: 195/255, green: 29/255, blue: 39/255, alpha: 1.0), for: .normal)*/
        view_Outer.layer.cornerRadius = 8.0
        view_Outer.layer.borderColor = UIColor.white.cgColor
        view_Outer.layer.borderWidth = 1.0
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

class VisitorPreregistrationTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Visitor: UILabel!
    @IBOutlet weak var txt_Name: UITextField!
    @IBOutlet weak var txt_Mobile: UITextField!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var txt_VehicleNo: UITextField!
    @IBOutlet weak var txt_Id: UITextField!
    @IBOutlet weak var btn_Delete: UIButton!
    @IBOutlet weak var btn_Contact: UIButton!
    
    @IBOutlet var arr_TextFields: [UITextField]!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
        for field in arr_TextFields{
            field.layer.cornerRadius = 21.0
               field.layer.masksToBounds = true
            
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        view_Outer.layer.cornerRadius = 8.0
        view_Outer.layer.borderColor = UIColor.white.cgColor
        view_Outer.layer.borderWidth = 1.0
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class VisitorRegistration_InitialTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var txt_Email: UITextField!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Delete: UIButton!
    @IBOutlet weak var btn_Contact: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        view_Outer.layer.cornerRadius = 8.0
        view_Outer.layer.borderColor = UIColor.white.cgColor
        view_Outer.layer.borderWidth = 1.0
       
     
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class VisitorsDetailsTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Name: UILabel!
    @IBOutlet weak var lbl_ScanCount: UILabel!
   // @IBOutlet weak var lbl_Name1: UILabel!
    @IBOutlet weak var lbl_Visitor: UILabel!
    @IBOutlet weak var lbl_Id: UILabel!
    @IBOutlet weak var lbl_Mobile: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var lbl_VehicleNo: UILabel!
    @IBOutlet weak var btnQR: UIButton!
    
    @IBOutlet weak var img_QR: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
       
        view_Outer.layer.cornerRadius = 8.0
        view_Outer.layer.borderColor = UIColor.white.cgColor
        view_Outer.layer.borderWidth = 1.0
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class MoveInOutTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var btn_Close: UIButton!
    @IBOutlet weak var txt_WorkerName: UITextField!
    @IBOutlet weak var txt_Id: UITextField!
    @IBOutlet weak var txt_ExpDate: UITextField!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_IdType: UIButton!
    @IBOutlet weak var txt_IdType: UITextField!
    @IBOutlet var arr_ViewsToHide: [UIView]!
    @IBOutlet var arr_Textfield: [UITextField]!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
        view_Outer.layer.cornerRadius = 10
        
        for field in arr_Textfield{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
              
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class EFormRenovationDescTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Indx: UILabel!
    @IBOutlet weak var lbl_Description: UILabel!
   
  
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
      //  view_Outer.layer.cornerRadius = 10.0
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class EFormSubContractorTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Indx: UILabel!
    @IBOutlet weak var lbl_Worker: UILabel!
    @IBOutlet weak var lbl_Passport: UILabel!
    @IBOutlet weak var lbl_ExpiryDate: UILabel!
   
  
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
     //   view_Outer.layer.cornerRadius = 10.0
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class EFormParticularsTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Indx: UILabel!
    @IBOutlet weak var lbl_User: UILabel!
    @IBOutlet weak var lbl_Passport: UILabel!
    @IBOutlet weak var lbl_ContactNo: UILabel!
    @IBOutlet weak var lbl_VehicleNo: UILabel!
   
  
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       // view_Outer.layer.cornerRadius = 10.0
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class RenovationTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var btn_Close: UIButton!
    @IBOutlet weak var txtDescription: UITextView!
   
    @IBOutlet weak var view_Outer: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        txtDescription.contentInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        txtDescription.text = "Enter description"
        txtDescription.textColor = placeholderColor
        view_Outer.layer.cornerRadius = 10
        
            txtDescription.layer.cornerRadius = 20.0
            txtDescription.layer.masksToBounds = true
              
              
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class VehicleIUTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var btn_Close: UIButton!
    @IBOutlet weak var btnFileType: UIButton!
    
    @IBOutlet weak var txt_FileCategory: UITextField!
    @IBOutlet weak var imgFile: UIImageView!
    @IBOutlet weak var lblFileName: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btnFile: UIButton!
    @IBOutlet var arr_Textfield: [UITextField]!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
        view_Outer.layer.cornerRadius = 10
        
        for field in arr_Textfield{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
              
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class OwnerTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Index: UILabel!
    @IBOutlet weak var btn_Close: UIButton!
    
    @IBOutlet weak var txt_Name: UITextField!
    @IBOutlet weak var txt_PassportNo: UITextField!
    @IBOutlet weak var txt_ContactNo: UITextField!
    @IBOutlet weak var txt_VehicleNo: UITextField!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet var arr_Textfield: [UITextField]!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
        view_Outer.layer.cornerRadius = 10
        
        for field in arr_Textfield{
            field.layer.cornerRadius = 20.0
               field.layer.masksToBounds = true
              
               field.textColor = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
               field.attributedPlaceholder = NSAttributedString(string: field.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: placeholderColor])
               field.backgroundColor = UIColor(red: 208/255, green: 208/255, blue: 208/255, alpha: 1.0)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class EFormSummaryTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_FormType: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_TicketNo: UILabel!
    @IBOutlet weak var lbl_Status: UILabel!
    @IBOutlet weak var lbl_UnitNo: UILabel!
    @IBOutlet weak var lbl_SubmittedDate: UILabel!
    @IBOutlet weak var lbl_TenancyStart: UILabel!
    @IBOutlet weak var lbl_TenancyEnd: UILabel!
    @IBOutlet weak var lbl_TenancyStartTitle: UILabel!
    @IBOutlet weak var lbl_TenancyEndTitle: UILabel!
    @IBOutlet weak var btn_Edit: UIButton!
    @IBOutlet weak var lbl_SubmittedBy: UILabel!
    @IBOutlet weak var btn_Payment: UIButton!
    @IBOutlet weak var btn_Inspection: UIButton!
    @IBOutlet weak var topspace: NSLayoutConstraint!
    @IBOutlet  var arrTenancyViews: [UIView]!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        view_Outer.layer.cornerRadius = 10.0
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class Chat_MarketPlaceTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Username: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var btn_Details: UIButton!
    @IBOutlet weak var lbl_Mesage: UILabel!
    @IBOutlet weak var lbl_Count: UILabel!
    @IBOutlet weak var imgView_User: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
class ChatterBoxTableViewCell: UITableViewCell {
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Username: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var lbl_Message: UILabel!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var imgView_User: UIImageView!
    @IBOutlet weak var imgView_Upload: UIImageView!
    @IBOutlet weak var btn_Details: UIButton!
    @IBOutlet weak var btn_More: UIButton!
    @IBOutlet weak var btn_Category: UIButton!
    @IBOutlet weak var width_BtnCategory: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        btn_Category.layer.borderWidth = 1.0
        btn_Category.layer.masksToBounds = true
        btn_Category.layer.cornerRadius = 15
        btn_Category.layer.borderColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0).cgColor
        //themeColor.cgColor
        btn_Category.setTitleColor(themeColor, for: .normal)
        btn_Category.backgroundColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}
class ChatterBoxCommentTableViewCell: UITableViewCell {
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_Username: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    @IBOutlet weak var lbl_Comment: UILabel!
    @IBOutlet weak var imgView_User: UIImageView!
    @IBOutlet weak var btn_More: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}
class ContactTableViewCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_Visitor: UILabel!
    @IBOutlet weak var lbl_Name: UILabel!
    @IBOutlet weak var lbl_Mobile: UILabel!
    @IBOutlet weak var lbl_Email: UILabel!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var lbl_VehicleNo: UILabel!
    @IBOutlet weak var left_Space: NSLayoutConstraint!
    @IBOutlet weak var lbl_Id: UILabel!
    @IBOutlet weak var btn_Edit: UIButton!
    @IBOutlet weak var btn_Select: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
       
        view_Outer.layer.cornerRadius = 8.0
        view_Outer.layer.borderColor = UIColor.white.cgColor
        view_Outer.layer.borderWidth = 1.0
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
