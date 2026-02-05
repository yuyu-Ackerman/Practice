//
//  MyCollectionViewCell.swift
//  practice
//
//  Created by 小余 on 2026/2/5.
//

import UIKit
import SnapKit

class MyCollectionViewCell: UICollectionViewCell {
    static let identifier = "mycell"
    
    /// cell 的背景图片
    private let imageView: UIImageView = {
        let imv = UIImageView()
        imv.contentMode = .scaleAspectFill
        imv.clipsToBounds = true
        return imv
    }()
    
    // MARK: 初始化方法
    override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Private Methods
    private func setupUI() {
        //self.backgroundColor = .yellow
        self.layer.cornerRadius = 5
        
        self.addSubview(imageView)
        
        // TODO: 重要
        self.layer.masksToBounds = true // 需要开启裁剪，圆角才会生效
        
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    // MARK: Public methods
    func config(imageString: String){
        imageView.image = UIImage(named: imageString)
    }
}
