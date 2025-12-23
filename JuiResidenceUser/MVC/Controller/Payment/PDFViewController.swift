//
//  PDFViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 01/12/22.
//

import UIKit
import PDFKit

class PDFViewController: UIViewController {
    var pdfLink: String!
    @IBOutlet weak var view_Bg: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()

        let pdfView = PDFView(frame: view_Bg.bounds)
        view_Bg.addSubview(pdfView)

               if let url = URL(string: pdfLink), let document = PDFDocument(url: url) {
                   pdfView.document = document
                   pdfView.autoScales = true
                   pdfView.displayMode = .singlePageContinuous
                   pdfView.displayDirection = .vertical
               //    pdfView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                         
               }
    }
    
    @IBAction func actionBack(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
      
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
