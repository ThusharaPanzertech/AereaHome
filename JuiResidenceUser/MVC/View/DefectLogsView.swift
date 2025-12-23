//
//  DefectLogsView.swift
//  JUI Residence
//
//  Created by apple on 26/11/25.
//

import UIKit
class DefectLogsView: UIView, UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return array_logs.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as! DefectsLogCell
        cell.selectionStyle = .none
           
        cell.view_Outer.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        let log = self.array_logs[indexPath.row]
        let getlog = self.array_getlogs[indexPath.row]
        
        cell.lbl_OldLocation.text = log.old_defect_location?.defect_location
        cell.lbl_NewLocation.text = log.new_defect_location?.defect_location
        cell.lbl_OldType.text = log.old_defect_type?.defect_type
        cell.lbl_NewType.text = log.new_defect_type?.defect_type
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let start = formatter.date(from: getlog.updated_at)
        if start != nil{
            formatter.dateFormat = "dd/MM/yy hh:mm a"
            cell.lbl_ModifiedOn.text = formatter.string(from: start!)
        }
        
        
        cell.lbl_ModifiedBy.text = log.modified_by?.name
        cell.lbl_Remarks.text = log.remarks
        
        
        
        return cell
        
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let log = self.array_logs[indexPath.row]
        
        
        let title = log.remarks ?? ""
        var labelHeight = self.heightForView(text:title, font:UIFont(name: "Helvetica-Bold", size: 16.0)!, width:kScreenSize.width - 90 )
        labelHeight = labelHeight < 20 ? 20 : labelHeight
        
        return labelHeight + 250
    }
    func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
        let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.font = font
        label.text = text
        
        label.sizeToFit()
        return label.frame.height
    }
    @IBOutlet weak var view_Background: UIView!
    @IBOutlet weak var table_logs: UITableView!
    fileprivate var parentView: UIView?
    var array_logs = [DefectChangeLogs]()
    var array_getlogs = [DefectGetLogs]()
    
    //var dataSource = DataSource_DefectLogsView()
    class var getInstance: DefectLogsView{
        
        let obj = Bundle.main.loadNibNamed("DefectLogsView",
                                           owner: self,
                                           options: nil)
        return obj![0] as! DefectLogsView
    }
    func loadTable(array_Logs:[DefectChangeLogs], array_getlogs:[DefectGetLogs]){
        table_logs.backgroundColor = .white
        self.table_logs.register(UINib(nibName:"DefectLogCell", bundle: nil), forCellReuseIdentifier: cellIdentifier)
        self.array_logs = array_Logs
        self.array_getlogs = array_getlogs
        
        self.table_logs.dataSource = self
        self.table_logs.delegate = self
        self.table_logs.reloadData()
                                 
    }
    open func showInView(_ view: UIView?, title: String){
        self.parentView = view
        view_Background.layer.cornerRadius = 25.0
        view_Background.layer.masksToBounds = true
        
       
       
        
        self.frame = CGRect(x: 0, y: 0, width: kScreenSize.width, height: kScreenSize.height)//view!.bounds
        view!.bringSubviewToFront(self)
       // view?.addSubview(self)
        
        
        kAppDelegate.window!.addSubview(self)
    }
    func closeAlert(){
        self.removeFromSuperview()
       // self.removeView()
    }
    func removeView(){
        var frameRect = self.frame
        
        if let parent = parentView{
            frameRect.origin.y = parent.frame.origin.y - self.frame.height
        }
        
        self.frame = frameRect
        
        //Close wall menu
        let transition = CATransition()
        transition.duration = 0.5
        transition.type = CATransitionType.push
        transition.subtype = CATransitionSubtype.fromBottom
        
        self.layer.add(transition,
                       forKey: kCATransition)
        
        self.delay(0.5) {
            self.removeFromSuperview()
        }
    }
    
    fileprivate func delay(_ delay:Double, closure:@escaping ()->()) {
        DispatchQueue.main.asyncAfter(
            deadline: DispatchTime.now() + Double(Int64(delay * Double(NSEC_PER_SEC))) / Double(NSEC_PER_SEC), execute: closure)
    }
    @IBAction func actionOk(_ sender: UIButton) {
        
            self.closeAlert()
        
    }
  
   
}
class DefectsLogCell: UITableViewCell {
    //Outlets
    @IBOutlet weak var lbl_OldLocation: UILabel!
    @IBOutlet weak var lbl_NewLocation: UILabel!
    @IBOutlet weak var lbl_OldType: UILabel!
    @IBOutlet weak var lbl_NewType: UILabel!
    @IBOutlet weak var lbl_ModifiedOn: UILabel!
    @IBOutlet weak var lbl_ModifiedBy: UILabel!
    @IBOutlet weak var lbl_Remarks: UILabel!
 
    @IBOutlet weak var view_Outer: UIView!
 
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
       
    }

   

}
