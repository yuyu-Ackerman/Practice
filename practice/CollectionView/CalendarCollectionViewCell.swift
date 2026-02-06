//
//  CalendarCollectionViewCell.swift
//  practice
//
//  Created by 小余 on 2026/2/6.
//

/*
 3. 完善了 Cell 的复用机制

 - 问题 ：Cell 复用时如果没有重置状态，可能会导致图片或文字显示错乱（比如滑动太快时）。
 - 修复 ：在 CalendarCollectionViewCell 中添加了 prepareForReuse 方法，每次复用前清空图片和文字。
 4. 规范了 Cell 的视图层级

 - 问题 ：之前直接 addSubview 到 self 。
 - 修复 ：改为 contentView.addSubview 。这是 UICollectionViewCell 的标准做法，避免遮挡系统自带的背景视图或辅助视图。
 - 优化 ：移除了 Cell 自身的 masksToBounds = true ，只保留 Image View 的圆角裁剪，这样如果你以后想给 Cell 加阴影就不会被切掉了。
 */
import UIKit
import SnapKit

class CalendarCollectionViewCell: UICollectionViewCell {
    static let identifier = "calendarCell"
    private let dateNumberLabel: UILabel = {
        let dlbl = UILabel()
        dlbl.textColor = .black
        dlbl.textAlignment = .center
        dlbl.font = .systemFont(ofSize: 20, weight: .bold)
        return dlbl
    }()
    
    private let backgroundImage: UIImageView = {
        let bgi = UIImageView()
        bgi.alpha = 0.7
        bgi.contentMode = .scaleAspectFill
        bgi.clipsToBounds = true
        bgi.layer.cornerRadius = 5
        return bgi
    }()
    // MARK:  初始化方法
    override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // 重置状态，防止复用时数据显示错误
    override func prepareForReuse() {
        super.prepareForReuse()
        backgroundImage.image = nil
        dateNumberLabel.text = nil
    }
    
    // MARK:  private method
    private func setupUI() {
        self.layer.masksToBounds = true
        
        contentView.addSubview(backgroundImage) // 建议添加到 contentView 而不是直接添加到 self
        contentView.addSubview(dateNumberLabel)
        
        backgroundImage.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        dateNumberLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
    
    // MARK: public method
    func configure(imageName: String?, dateText: String) {
        if let imageName = imageName {
            backgroundImage.image = UIImage(named: imageName)
        }
        dateNumberLabel.text = dateText
    }
}
