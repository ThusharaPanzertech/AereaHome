//
//  SigninOptionsViewController.swift
//  JuiResidenceUser
//
//  Created by apple on 31/08/25.
//

import UIKit

class SigninOptionsViewController: BaseViewController {
    
    //Outlets
    @IBOutlet weak var scrollView: UIScrollView!
  
    @IBOutlet  var arr_Btns: [UIButton]!
    @IBOutlet weak var btn_ChangeCountry: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        for btn in arr_Btns{
            btn.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
            btn.layer.cornerRadius = 8.0
//            btn.layer.cornerRadius = 20
//            btn.layer.masksToBounds = true
           // btn_Ok.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        }
      
        self.navigationController?.isNavigationBarHidden = true
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let img = countrySelected == .singapore ? UIImage(named: "singapore") : UIImage(named: "malaysia")
        btn_ChangeCountry.setImage(img, for: .normal)
    }
    //MARK: UIButton Action
    @IBAction func actionChangeCountry(_ sender: UIButton){
       // kAppDelegate.setInitialScreen()
        let countryVC = kStoryBoardMain.instantiateViewController(withIdentifier: "CountrySelectViewController") as! CountrySelectViewController
        countryVC.isFromStart = false
        self.navigationController?.pushViewController(countryVC, animated: true)
   
    }
    @IBAction func actionSignIn(_ sender: Any?){
        let initialVC = kStoryBoardMain.instantiateViewController(withIdentifier: "InitialViewController") as! InitialViewController
        initialVC.showBackBtn = true
        self.navigationController?.pushViewController(initialVC, animated: true)
   
     
    }
    @IBAction func actionRegister(_ sender: Any?){
        let initialVC = kStoryBoardMain.instantiateViewController(withIdentifier: "UserRegisterTableViewController") as! UserRegisterTableViewController
        initialVC.isFromStart = true
        self.navigationController?.pushViewController(initialVC, animated: true)
   
     
    }

    func downloadBackgroundImage(imgs: [String]){
        
        FileDownloader.downloadFiles(files: imgs)
        
    }
}
