//
//  WebViewController.swift
//  JuiResidenceUser
//
//  Created by Thushara Harish on 08/09/21.
//

import UIKit
import WebKit
class WebViewController: UIViewController {

    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var loaderView: UIActivityIndicatorView!
    var type : String!
    var urlString : String!
    var enableJavascript: Bool!
    var delegate: WebNavigationDelegate!
    override func viewDidLoad() {
        super.viewDidLoad()
        webView.backgroundColor = .white
        // Do any additional setup after loading the view.
        if type != nil{
//            let url = Bundle.main.url(forResource: type, withExtension:"html")
//            //webView.uiDelegate = self
//            webView.navigationDelegate = self
//            self.loadWeb(urlToLoad: url!)
            
            let urlStr = type == "privacy" ? "https://aereaworld.com/index.php/privacy-policy/" : "https://aereaworld.com/index.php/terms-of-use/"
            
            let url = URL(string: urlStr)!
            if enableJavascript != nil{
                webView.configuration.preferences.javaScriptEnabled = true
            }
            //webView.uiDelegate = self
            webView.navigationDelegate = self
            self.loadWeb(urlToLoad: url)
            
        }
        else{
//            webView.backgroundColor = .white
//            webView.isOpaque = false
            let url = URL(string: urlString)!
            if enableJavascript != nil{
                webView.configuration.preferences.javaScriptEnabled = true
            }
            //webView.uiDelegate = self
            webView.navigationDelegate = self
            self.loadWeb(urlToLoad: url)
           
        }
    }
    
    func loadWeb(urlToLoad: URL){
        
        loaderView.isHidden = false
        loaderView.startAnimating()
        let request = URLRequest(url: urlToLoad)
        webView.load(request)
        webView.allowsBackForwardNavigationGestures = true
    }
    
    @IBAction func actionBack(_ sender:UIButton){
        _ = self.navigationController?.popViewController(animated: true)
    }
}
extension WebViewController: WKNavigationDelegate{
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if loaderView != nil{
            loaderView.stopAnimating()
            loaderView.isHidden = true
         
        }
    }
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            decisionHandler(.allow)
            guard let urlAsString = navigationAction.request.url?.absoluteString.lowercased() else {
                return
            }

            if urlAsString.range(of: "panzerplayground.com") != nil {
            // do something
                if self.delegate != nil{
                    self.navigationController?.popViewController(animated: true)
                    self.delegate.showSuccess()
                }
            }
         }
    
}

