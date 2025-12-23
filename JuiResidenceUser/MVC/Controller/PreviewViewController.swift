//
//  PreviewViewController.swift
//  Aerea Commercial
//
//  Created by apple on 08/04/25.
//

import UIKit
@preconcurrency import WebKit
protocol PreviewNavigationDelegate{
    func downloadFile(url : URL)
}
class PreviewViewController: UIViewController {
    var downloadDelegate: PreviewNavigationDelegate!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var loaderView: UIActivityIndicatorView!
    var urlString : String!
    var documentController:UIDocumentInteractionController!
    var pathUrl: URL!
    var enableJavascript: Bool!
    var delegate: WebNavigationDelegate!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
       

        if urlString != nil{
            
            let url = URL(string: urlString)!
            if enableJavascript != nil{
                
                webView.configuration.defaultWebpagePreferences.allowsContentJavaScript = true
                
                // webView.configuration.preferences.javaScriptEnabled = true
            }
            //webView.uiDelegate = self
            webView.navigationDelegate = self
            self.loadWeb(urlToLoad: url)
        }
        else if pathUrl != nil{
            self.loadWeb(urlToLoad: pathUrl)
                               
        }
        
    }
    
    func loadWeb(urlToLoad: URL){
        if self.urlString != nil{
            loaderView.isHidden = false
            loaderView.startAnimating()
        }
        else{
            loaderView.isHidden = true
        }
        let request = URLRequest(url: urlToLoad)
        webView.load(request)
        webView.allowsBackForwardNavigationGestures = true
    }
//    func loadWebPath(urlToLoad: URL){
//
//        loaderView.isHidden = false
//        loaderView.startAnimating()
//        webView.load(URLRequest(url: pathUrl))
//        webView.load(request)
//        webView.allowsBackForwardNavigationGestures = true
//    }
    @IBAction func actionBack(_ sender:UIButton){
        self.dismiss(animated: true)
       // _ = self.navigationController?.popViewController(animated: true)
    }
    @IBAction func actionDownload(_ sender:UIButton){
//        if self.downloadDelegate != nil{
        //            self.downloadDelegate.downloadFile(url: self.pathUrl)
        //        }
        DispatchQueue.main.async {
            let url = self.pathUrl
            self.documentController = UIDocumentInteractionController(url: url!)
            self.documentController.uti = url!.typeIdentifier ?? "public.data, public.content"
            self.documentController.name = "filename"
            //url.localizedName ?? url.lastPathComponent
            self.documentController.delegate = self
            self.documentController.presentOptionsMenu(from: self.view.frame, in: self.view, animated: true)
         //   self.documentController.presentPreview(animated: true)
            
            
             }
    }
}
extension PreviewViewController: WKNavigationDelegate, WKDownloadDelegate{
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if loaderView != nil{
            loaderView.stopAnimating()
            loaderView.isHidden = true
         
        }
    }
  
    func webView(_ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse) async -> WKNavigationResponsePolicy {
        guard let mimeType = navigationResponse.response.mimeType else {
                  print("can not determine mimeType")
                  return .allow
              }
              if mimeType == "application/pdf" || mimeType == "image/jpeg" || mimeType == "image/png" {
                  let ac = UIAlertController(title: "", message: "File has been downloaded", preferredStyle: .alert)
                  ac.addAction(UIAlertAction(title: "OK", style: .default))
                  self.present(ac, animated: true)
                  if #available(iOS 14.5, *) {
                      return .download
                  } else {
                      // Fallback on earlier versions
                  }
              } else {
                  return .allow
              }
        return .allow
    }
    @available(iOS 14.5, *)
    func webView(_ webView: WKWebView, navigationResponse: WKNavigationResponse, didBecome download: WKDownload) {
           download.delegate = self;
       }
       // Download Delegate (to allow downloading PDF)
    @available(iOS 14.5, *)
    func download(_ download: WKDownload, decideDestinationUsing response: URLResponse, suggestedFilename: String) async -> URL? {
           let urls = FileManager.default.urls(for: .documentDirectory, in: .allDomainsMask)
           // for Japanese names.
           let name = suggestedFilename.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? "cannotencode"
           return URL(string: name, relativeTo: urls[0])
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
                  //  self.delegate.showSuccess()
                }
            }
        
        
        
     
        
        
         }
    
}

extension PreviewViewController: UIDocumentInteractionControllerDelegate{
    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController {
        return self
    }
    func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
        documentController = nil
    }
}
