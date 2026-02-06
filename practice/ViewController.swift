//
//  ViewController.swift
//  practice
//
//  Created by 小余 on 2025/12/11.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    // 这个值用来判断用户是否在文本框内输入了内容，初始状态是没有输入的
    private var isPlaceholderActive: Bool = true
    
    /// 文本框
    private lazy var textView: UITextView = {
        let attr = NSMutableAttributedString(string: "这是一个 UITextView 的学习样例，包含基本属性的设置、富文本和一些相关代理的实践。所有的属性目前都是默认值")
        attr.addAttribute(.font, value: UIFont.systemFont(ofSize: 16), range: NSRange(location: 0, length: attr.length))
        attr.addAttribute(.foregroundColor, value: UIColor.gray, range: NSRange(location: 0, length: attr.length))
        
        let ns = attr.string as NSString
        let r = ns.range(of: "UITextView")
        if r.location != NSNotFound {
            attr.addAttribute(.font, value: UIFont.boldSystemFont(ofSize: 16), range: r)
            attr.addAttribute(.foregroundColor, value: UIColor.black, range: r)
        }
        
        let tv = UITextView()
//        tv.text = "这是一个文本框的学习尝试"
        tv.backgroundColor = .white
        tv.layer.cornerRadius = 20
        tv.layer.borderWidth = 1
        tv.layer.borderColor = UIColor.black.cgColor
        tv.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10) // 内边距
        tv.isEditable = true
        tv.isSelectable = true
        tv.isScrollEnabled = true
        tv.keyboardType = .default // 键盘类型
        tv.attributedText = attr
        tv.delegate = self
        return tv
    }()
    
    /// 星星评分视图
    // 1
    private lazy var starRateView: StarRateView = {
        let srv = StarRateView(config: StarRateConfigration())
        // 接收评分回调并打印
        srv.starScoreClousure = {[weak self] score in  // [weak self] 避免强引用
            print("当前评分：\(score)")
        }
        return srv
    }()
    
    private let collectionView = CalendarCollectionView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addView()
        // 5
        makeConstraints()
        // 怎么回调闭包
        let calendar = Calendar.current

        let today = Date()

        let components = calendar.dateComponents([.year, .month, .day, .weekday], from: today)
        guard let year = components.year, let month = components.month, let weekday = components.weekday else { return }

        print(year)
        print(month)
        print(weekday)

    }
    
    private func addView() {
        view.addSubview(textView)
        view.addSubview(starRateView)
        view.addSubview(collectionView)
    }
    
    private func makeConstraints() {
        textView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview().offset(60)
            make.size.equalTo(CGSize(width: 300, height: 100))
        }
        
        starRateView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.size.equalTo(CGSize(width: 300, height: 50))
            make.top.equalTo(textView.snp.bottom).offset(20)
        }
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(starRateView.snp.bottom).offset(20)
            make.left.right.equalToSuperview().inset(50)
            make.height.equalTo(320) // 需要设置高度
        }
    }
}

extension ViewController: UITextViewDelegate {
    // 刚开始编辑
    func textViewDidBeginEditing(_ textView: UITextView) {
        if isPlaceholderActive {
            //TODO: 我这里使用的 text 属性，当我键盘输入时输出的文本保留了富文本格式？？？
            textView.text = ""
            isPlaceholderActive = false
        }
    }
    
    // 编辑结束时
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "添加正文..."
            isPlaceholderActive = true
        }
    }
    
    // 文本内容改变（实时）
    func textViewDidChange(_ textView: UITextView) {}
    
    // 控制是否允许修改
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        return true
    }
}



