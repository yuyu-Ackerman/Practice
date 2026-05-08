//
//  ViewController.swift
//  practice
//
//  Created by 小余 on 2025/12/11.
//

import UIKit
import SnapKit
import PhotosUI

class ViewController: UIViewController {
    
    private var isHiddenImageView: Bool = true
    
    private let webView = WebView()
    
    // 这个值用来判断用户是否在文本框内输入了内容，初始状态是没有输入的
    private var isPlaceholderActive: Bool = true
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        return sv
    }()
    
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
    
    private lazy var collectionView = CalendarCollectionView()
    
    private let imagePickerButton: UIButton = {
        let btn = UIButton()
        btn.setTitle("点击选择图片", for: .normal)
        btn.setTitleColor(.blue, for: .normal)
        btn.addTarget(self, action: #selector(imagePickerButtonTapped), for: .touchUpInside)
        return btn
    }()
    
    private let iimageView: UIImageView = {
        let iv = UIImageView()
        iv.isHidden = true
        return iv
    }()
    
    private lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.delegate = self
        tv.dataSource = self
        tv.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return tv
    }()
    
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
        view.addSubview(scrollView)
        
        scrollView.addSubview(textView)
        scrollView.addSubview(starRateView)
        scrollView.addSubview(collectionView)
        scrollView.addSubview(imagePickerButton)
        scrollView.addSubview(iimageView)
        scrollView.addSubview(tableView)
    }
    
    private func makeConstraints() {
        scrollView.contentSize.width = view.bounds.width
        scrollView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            print("YJH" + "\(scrollView.bounds.width)") // TODO: 为什么是0，哦。scrollView 和 contenSize 是分开的
        }
       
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
            // 减少左右间距，让日历显示更宽敞
            make.left.right.equalTo(view).inset(15) // TODO: 宽度为0
            make.height.equalTo(320) // 需要设置高度
        }
        
        imagePickerButton.snp.makeConstraints { make in
            make.top.equalTo(collectionView.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
            make.height.equalTo(20)
        }
        
        iimageView.snp.makeConstraints { make in
            make.top.equalTo(imagePickerButton.snp.bottom).offset(20)
            make.left.equalToSuperview().inset(15)
            // make.height.width.equalTo(200)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(iimageView.snp.bottom).offset(20)
            //make.left.right.equalToSuperview().inset(15)
            make.height.equalTo(500)
            make.width.equalToSuperview()
            make.bottom.equalToSuperview().inset(20)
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

extension ViewController {
    @objc private func imagePickerButtonTapped() {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = 1
//        config.title = "选择"
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        present(picker, animated: true, completion: nil)
    }
}

extension ViewController: PHPickerViewControllerDelegate {
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        print("选择图片数量：\(results.count)")
        guard results.count == 1 else { return }
        guard let itemProvider = results.first?.itemProvider else { return }
        dismiss(animated: true)
        
        if itemProvider.canLoadObject(ofClass: UIImage.self) {
            itemProvider.loadObject(ofClass: UIImage.self) { object, error in
                DispatchQueue.main.async {
                    if let image = object as? UIImage {
                        self.iimageView.isHidden = false
                        self.iimageView.snp.remakeConstraints { make in
                            make.top.equalTo(self.imagePickerButton.snp.bottom).offset(20)
                            make.left.equalToSuperview().inset(15)
                            make.height.width.equalTo(200)
                        }
                        self.iimageView.image = image
                    }
                }
            }
        }
    }
}

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("选择了第\(indexPath.item + 1)个")
        self.navigationController?.pushViewController(webView, animated: true)
        present(webView, animated: true)
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 20
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celll = UITableViewCell(style: .subtitle, reuseIdentifier: "cell")
        celll.textLabel?.text = "这是UITableView"
        celll.detailTextLabel?.text = "点击加载 WKWebView 相关知识"
        celll.imageView?.image = UIImage(named: "1")
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.backgroundColor = .gray
        return celll
    }
}
