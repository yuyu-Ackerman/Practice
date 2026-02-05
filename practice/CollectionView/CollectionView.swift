//
//  UICollectionView.swift
//  practice
//
//  Created by 小余 on 2026/2/5.
//

import UIKit

class CollectionView: UICollectionView {
    private let images = ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    
    // UICollectionView 必须使用非空的 layout 进行初始化，否则会崩溃。
    // 所以我们需要先创建 layout，然后调用 super.init(frame: ..., collectionViewLayout: layout)
    
    // MARK: 初始化方法
    init() {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 100, height: 100)
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10
        layout.scrollDirection = .vertical
        
        super.init(frame: .zero, collectionViewLayout: layout)
        
        self.dataSource = self
        self.delegate = self
        self.register(MyCollectionViewCell.self, forCellWithReuseIdentifier: MyCollectionViewCell.identifier)
        self.backgroundColor = .white
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: UICollectionViewDelegate
extension CollectionView: UICollectionViewDelegate {
    /// 点击 cell 后的响应
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("点击了第\(indexPath.item + 1)张图片")
    }
}

// MARK: UICollectionViewDataSource
extension CollectionView: UICollectionViewDataSource {
    /// item 的个数
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 9
    }
    
    /// 配置每个 cell 
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: MyCollectionViewCell.identifier, for: indexPath) as! MyCollectionViewCell
        let image = indexPath.item
        cell.config(imageString: images[image])
        return cell
    }
}
