//
//  CalendarCollectionView.swift
//  practice
//
//  Created by 小余 on 2026/2/6.
//

/*
 出现的问题：
 1. dates 数组的赋值问题
 2. 在 dequeueReusableCell 中出现了数组越界
 3. 如果图片数量不等于日期数，也会出现图片的数组越界问题
 
 
 */

/*
 1. 修复了潜在的 Crash (数组越界)

 - 问题 ：之前直接使用 images[indexPath.item] 和 dates[indexPath.item] 。如果图片数量少于日期数量（例如只有 30 张图但有 31 天），或者 dates 数组为空，程序会直接崩溃。
 - 修复 ：添加了安全检查。
   - 对于日期：检查 indexPath.item < dates.count 。
   - 对于图片：使用取模运算 indexPath.item % images.count ，确保即使图片不够也能循环使用，不会崩溃。
 2. 优化了数据源逻辑

 - 问题 ： numberOfItemsInSection 硬编码返回 31 。如果未来要显示 28 天或 30 天，这里就会出错。
 - 修复 ：改为返回 dates.count ，由数据驱动 UI。
 
 5. 补充了注释

 - 解释了 init 中为什么要先创建 layout。
 - 解释了 register 方法的作用。
 */

import UIKit
import SnapKit

class CalendarCollectionView: UICollectionView {
    private let images = ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    // 使用 lazy 加载或直接定义，这里生成 1~31 的字符串
    private let dates: [String] = (1...31).map { "\($0)" }
    
    // TODO: 搞清楚这个 init
    init() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 5
        layout.minimumInteritemSpacing = 5
        // 自动计算宽度，或者保持固定大小
        layout.itemSize = CGSize(width: 35, height: 35)
        
        super.init(frame: .zero, collectionViewLayout: layout)
        
        self.delegate = self
        self.dataSource = self
        self.backgroundColor = .white // 设置背景色，方便调试
        
        // 注册 Cell
        // cellClass: 要注册的 Cell 类型
        // forCellWithReuseIdentifier: 重用标识符，用于在 dequeue 时查找可重用的 Cell
        self.register(CalendarCollectionViewCell.self, forCellWithReuseIdentifier: CalendarCollectionViewCell.identifier)
    }
    
    // MARK: initialize
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: UICollectionViewDelegateFlowLayout
extension CalendarCollectionView: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        // 获取 flowLayout 的配置
        guard let layout = collectionViewLayout as? UICollectionViewFlowLayout else {
            return CGSize(width: 40, height: 40)
        }
        
        let sectionInset = layout.sectionInset
        let interitemSpacing = layout.minimumInteritemSpacing
        
        // 计算可用宽度
        // 总宽度 - 左边距 - 右边距 - (列数-1)*间距
        let totalWidth = collectionView.bounds.width
        let validWidth = totalWidth - sectionInset.left - sectionInset.right - (interitemSpacing * 6)
        
        // 向下取整，防止精度问题导致放不下
        let itemWidth = floor(validWidth / 7)
        
        // 保持正方形
        return CGSize(width: max(0, itemWidth), height: max(0, itemWidth))
    }
}

// MARK: UICollectionViewDelegate
extension CalendarCollectionView: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("选择了日期：\(indexPath.item + 1)号")
    }
}

// MARK: UICollectionViewDataSource
extension CalendarCollectionView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dates.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CalendarCollectionViewCell.identifier, for: indexPath) as? CalendarCollectionViewCell else {
            return UICollectionViewCell()
        }
        
        // 数组越界保护
        let dateStr = indexPath.item < dates.count ? dates[indexPath.item] : ""
        // 防止 images 越界，如果越界则循环使用图片，或者给个默认值
        let imageName = images.count > 0 ? images[indexPath.item % images.count] : ""
        
        cell.configure(imageName: imageName, dateText: dateStr)
        return cell
    }
}
