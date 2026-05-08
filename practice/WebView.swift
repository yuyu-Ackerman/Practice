//
//  webView.swift
//  practice
//
//  Created by 小余 on 2026/5/7.
//

import WebKit
import UIKit

class WebView: UIViewController {
    private lazy var webView: WKWebView = {
        let wv = WKWebView()
        wv.frame = view.bounds
        wv.navigationDelegate = self
        return wv
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(webView)
        
        loadURL(string: "https://www.doubao.com/thread/w94d735377d86475e")
    }
    
    func loadURL(string: String) {
        if let url = URL(string: string) {
            webView.load(URLRequest(url: url))
        }
    }
}

extension WebView: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("加载完成")
    }
}
