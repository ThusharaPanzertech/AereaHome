//
//  CountrySelectViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 16/02/25.
//

import UIKit


class CountrySelectViewController: BaseViewController {

    @IBOutlet weak var vw_bg: UIView!
    var isFromStart = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.isNavigationBarHidden = true
      
        UserDefaults.standard.setValue(true, forKey: "MapShown")
        UserDefaults.standard.synchronize()
        // Do any additional setup after loading the view.
        
        vw_bg.addShadow(offset: CGSize.init(width: 0, height: 3), color: UIColor.lightGray, radius: 3.0, opacity: 0.35)
        vw_bg.layer.cornerRadius = 10.0
    
    }
    
    //MARK: UIButton Action
    
    @IBAction func actionSingapore(_ sender: UIButton){
        countrySelected = .singapore
        if isFromStart{
            kAppDelegate.setInitialScreen()
        }
        else{
            self.navigationController?.popViewController(animated: true)
        }
        UserDefaults.standard.set("SG", forKey: kCountrySelected)
        UserDefaults.standard.synchronize()
        updateBasePaths()
    }
    @IBAction func actionMalaysia(_ sender: UIButton){
        countrySelected = .malaysia
        if isFromStart{
            kAppDelegate.setInitialScreen()
        }
        else{
            self.navigationController?.popViewController(animated: true)
        }
        UserDefaults.standard.set("MY", forKey: kCountrySelected)
        UserDefaults.standard.synchronize()
        updateBasePaths()
    }

}
