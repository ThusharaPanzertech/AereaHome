//
//  ChatBubbleView.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 03/04/24.
//

import UIKit

class ChatBubbleView: UIView {

    let bubbleLayer = CAShapeLayer()

    let chatLabel: UILabel = {
        let v = UILabel()
        v.translatesAutoresizingMaskIntoConstraints = false
        v.numberOfLines = 0
        v.text = "Sample text"
        return v
    }()
    let timeLabel: UILabel = {
        let v = UILabel()
        v.translatesAutoresizingMaskIntoConstraints = false
        v.numberOfLines = 1
        v.text = "03:45 pm"
        return v
    }()
    
//    let chatImageView: UIImageView = {
//        let v = UIImageView()
//        v.translatesAutoresizingMaskIntoConstraints = false
//        return v
//    }()
    
    // if it's an incoming message, background will be gray and bubble left-aligned
    // otherwise background will be green and bubble right-alinged
    var incoming = false
    var withoutImage = true

    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }

    func commonInit() -> Void {

           // add the bubble layer
           layer.addSublayer(bubbleLayer)

        //   addSubview(chatImageView)
           // add the label
           addSubview(chatLabel)
           addSubview(timeLabel)
       
        timeLabel.textAlignment = .right
        
        
          
        
           // constrain the label with 12-pts padding on all 4 sides
           NSLayoutConstraint.activate([
            
//            chatImageView.topAnchor.constraint(equalTo: topAnchor, constant: 12.0),
//            chatImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12.0),
//            chatImageView.heightAnchor.constraint(equalToConstant: imgWidth),
//            chatImageView.widthAnchor.constraint(equalToConstant: imgWidth),
//            
               chatLabel.topAnchor.constraint(equalTo: topAnchor, constant: 12.0),
               chatLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -30.0),
               chatLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12.0),
               chatLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12.0),
               
               timeLabel.topAnchor.constraint(equalTo: chatLabel.bottomAnchor, constant: 4.0),
               timeLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12.0),
               timeLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12.0),
               timeLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12.0),
               ])

       }
    override func layoutSubviews() {
           super.layoutSubviews()

           let width = bounds.size.width
           let height = bounds.size.height

           let bezierPath = UIBezierPath()

           // NOTE: this bezier path is from
           // https://medium.com/@dima_nikolaev/creating-a-chat-bubble-which-looks-like-a-chat-bubble-in-imessage-the-advanced-way-2d7497d600ba
           if incoming {
               bezierPath.move(to: CGPoint(x: 22, y: height))
               bezierPath.addLine(to: CGPoint(x: width - 17, y: height))
               bezierPath.addCurve(to: CGPoint(x: width, y: height - 17), controlPoint1: CGPoint(x: width - 7.61, y: height), controlPoint2: CGPoint(x: width, y: height - 7.61))
               bezierPath.addLine(to: CGPoint(x: width, y: 17))
               bezierPath.addCurve(to: CGPoint(x: width - 17, y: 0), controlPoint1: CGPoint(x: width, y: 7.61), controlPoint2: CGPoint(x: width - 7.61, y: 0))
               bezierPath.addLine(to: CGPoint(x: 21, y: 0))
               bezierPath.addCurve(to: CGPoint(x: 4, y: 17), controlPoint1: CGPoint(x: 11.61, y: 0), controlPoint2: CGPoint(x: 4, y: 7.61))
               bezierPath.addLine(to: CGPoint(x: 4, y: height - 11))
               bezierPath.addCurve(to: CGPoint(x: 0, y: height), controlPoint1: CGPoint(x: 4, y: height - 1), controlPoint2: CGPoint(x: 0, y: height))
               bezierPath.addLine(to: CGPoint(x: -0.05, y: height - 0.01))
               bezierPath.addCurve(to: CGPoint(x: 11.04, y: height - 4.04), controlPoint1: CGPoint(x: 4.07, y: height + 0.43), controlPoint2: CGPoint(x: 8.16, y: height - 1.06))
               bezierPath.addCurve(to: CGPoint(x: 22, y: height), controlPoint1: CGPoint(x: 16, y: height), controlPoint2: CGPoint(x: 19, y: height))
               bezierPath.close()
           } else {
               bezierPath.move(to: CGPoint(x: width - 22, y: height))
               bezierPath.addLine(to: CGPoint(x: 17, y: height))
               bezierPath.addCurve(to: CGPoint(x: 0, y: height - 17), controlPoint1: CGPoint(x: 7.61, y: height), controlPoint2: CGPoint(x: 0, y: height - 7.61))
               bezierPath.addLine(to: CGPoint(x: 0, y: 17))
               bezierPath.addCurve(to: CGPoint(x: 17, y: 0), controlPoint1: CGPoint(x: 0, y: 7.61), controlPoint2: CGPoint(x: 7.61, y: 0))
               bezierPath.addLine(to: CGPoint(x: width - 21, y: 0))
               bezierPath.addCurve(to: CGPoint(x: width - 4, y: 17), controlPoint1: CGPoint(x: width - 11.61, y: 0), controlPoint2: CGPoint(x: width - 4, y: 7.61))
               bezierPath.addLine(to: CGPoint(x: width - 4, y: height - 11))
               bezierPath.addCurve(to: CGPoint(x: width, y: height), controlPoint1: CGPoint(x: width - 4, y: height - 1), controlPoint2: CGPoint(x: width, y: height))
               bezierPath.addLine(to: CGPoint(x: width + 0.05, y: height - 0.01))
               bezierPath.addCurve(to: CGPoint(x: width - 11.04, y: height - 4.04), controlPoint1: CGPoint(x: width - 4.07, y: height + 0.43), controlPoint2: CGPoint(x: width - 8.16, y: height - 1.06))
               bezierPath.addCurve(to: CGPoint(x: width - 22, y: height), controlPoint1: CGPoint(x: width - 16, y: height), controlPoint2: CGPoint(x: width - 19, y: height))
               bezierPath.close()
           }
//        if withoutImage{
//            NSLayoutConstraint.activate([
//             chatImageView.heightAnchor.constraint(equalToConstant: 0),
//             chatImageView.widthAnchor.constraint(equalToConstant: 0),
//             ])
//        }
        bubbleLayer.fillColor = incoming ? UIColor.white.cgColor : UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0).cgColor

           bubbleLayer.path = bezierPath.cgPath

       }
   }


class ChatCell: UITableViewCell {
    let userId = UserInfoModalBase.currentUser?.data.user.id ?? 0
    let bubbleView: ChatBubbleView = {
        let v = ChatBubbleView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    let chatImageView: UIImageView = {
        let v = UIImageView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    var imageHeightConstraint = NSLayoutConstraint()
    var leadingOrTrailingConstraint = NSLayoutConstraint()
    var leadingOrTrailingConstraint_Image = NSLayoutConstraint()
    var incomingColor: UIColor = UIColor.white
    var outgoingColor: UIColor = UIColor(red: 224/255, green: 207/255, blue: 181/255, alpha: 1.0)
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        commonInit()
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }

    func commonInit() -> Void {

        contentView.backgroundColor = UIColor(red: 233/255, green: 233/255, blue: 234/255, alpha: 1.0)
        // add the bubble view
        contentView.addSubview(bubbleView)
        contentView.addSubview(chatImageView)
        // constrain top / bottom with 12-pts padding
        // constrain width to lessThanOrEqualTo 2/3rds (66%) of the width of the cell
        
        chatImageView.layer.cornerRadius  = 8.0
        chatImageView.layer.masksToBounds = true
        chatImageView.layer.borderWidth = 2.5
        NSLayoutConstraint.activate([
            
           
            
            
            
            bubbleView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12.0),
            bubbleView.bottomAnchor.constraint(equalTo: chatImageView.topAnchor, constant: -12.0),
            bubbleView.widthAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: 0.66),
            
            chatImageView.topAnchor.constraint(equalTo: bubbleView.bottomAnchor, constant: 5.0),
            chatImageView.heightAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: 0.45),
            chatImageView.widthAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: 0.45),
            chatImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12.0),
           
            
            ])

    }

    func setData(_ message: ChatMessage) -> Void {
        let date = message.sentAt.dateValue()
       
       
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.dateFormat = "yyyy-MM-dd HH:mm:ss +zzzz"
            let dateStr = formatter.string(from: date)
        formatter.dateFormat = "hh:mm a"
        bubbleView.timeLabel.text = "\(formatter.string(from: date ?? Date()))"
         
        if message.attachedImageUrl.count > 0{
            let profilePic = message.attachedImageUrl
            if let url1 = URL(string:  profilePic) {
                self.chatImageView.af_setImage(
                            withURL: url1,
                            placeholderImage: UIImage(named: "loader"),
                            filter: nil,
                            imageTransition: .crossDissolve(0.2)
                        )
            }
            else{
                self.chatImageView.image = UIImage(named: "loader")
            }
        }
      

        // set the label text
        bubbleView.chatLabel.text = message.message
        bubbleView.chatLabel.textColor  = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
            // bubbleView.chatLabel.text = message.message
        bubbleView.timeLabel.textColor  = UIColor(red: 93/255, green: 93/255, blue: 93/255, alpha: 1.0)
        bubbleView.timeLabel.font = UIFont(name: "Helvetica", size: 12.0)!
        bubbleView.chatLabel.font = UIFont(name: "Helvetica", size: 15.0)!
        // tell the bubble view whether it's an incoming or outgoing message
        bubbleView.incoming = message.senderUserId != "\(userId)"
        let incoming = message.senderUserId != "\(userId)"
        bubbleView.bubbleLayer.fillColor = incoming ? incomingColor.cgColor : outgoingColor.cgColor
        // left- or right-align the bubble view, based on incoming or outgoing
        leadingOrTrailingConstraint.isActive = false
        leadingOrTrailingConstraint_Image.isActive = false
        imageHeightConstraint.isActive = false
        if bubbleView.incoming {
            leadingOrTrailingConstraint = bubbleView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12.0)
            leadingOrTrailingConstraint_Image = chatImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12.0)
            
            chatImageView.layer.borderColor = incomingColor.cgColor
            
        } else {
            leadingOrTrailingConstraint = bubbleView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12.0)
            leadingOrTrailingConstraint_Image = chatImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12.0)
            chatImageView.layer.borderColor = outgoingColor.cgColor
        }
        if message.attachedImageUrl == "" {
            imageHeightConstraint = chatImageView.heightAnchor.constraint(equalToConstant: 0)
        }
        else{
            imageHeightConstraint = chatImageView.heightAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: 0.4)
        }
     // chatImageView.image = UIImage(named: "loader")
        leadingOrTrailingConstraint.isActive = true
        leadingOrTrailingConstraint_Image.isActive = true
        imageHeightConstraint.isActive = true
    }
  
}
