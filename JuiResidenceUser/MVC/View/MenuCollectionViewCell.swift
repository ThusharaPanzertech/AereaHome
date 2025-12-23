//
//  MenuCollectionViewCell.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 26/08/21.
//

import UIKit

class MenuCollectionViewCell: UICollectionViewCell {
 //   @IBOutlet weak var lbl_Title: UILabel!
 //   @IBOutlet weak var img_Menu: UIImageView!
    
    @IBOutlet weak var lbl_Heading: UILabel!
    @IBOutlet weak var lbl_NotificationCount: UILabel!
    @IBOutlet weak var img_Icon: UIImageView!
    @IBOutlet weak var view_Outer: UIView!
    @IBOutlet weak var btn_Icon: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
