//
//  BubbleTabBar.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 09.11.25.
//

import UIKit
import SnapKit

final class BubbleTabBar: UIView {
    
    var onSelect: ((Int) -> Void)?
    
    private let blur = UIVisualEffectView(effect: UIBlurEffect(style: .systemThinMaterialLight))
    private let backgroundView = UIView()
    private let stack = UIStackView()
    private let indicator = UIView()
    
    private var buttons: [UIButton] = []
    private var titles: [UILabel] = []
    private var itemContainers: [UIStackView] = []
    private var currentIndex: Int = 0
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        layer.masksToBounds = false
        
        addSubview(backgroundView)
        backgroundView.addSubview(blur)
        
        backgroundView.backgroundColor = UIColor(red: 0.90, green: 0.94, blue: 1.0, alpha: 1.0)
        backgroundView.layer.cornerRadius = 28
        backgroundView.layer.masksToBounds = true
        backgroundView.layer.borderWidth = 1.5
        backgroundView.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.25).cgColor
        
        backgroundView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        blur.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        addSubview(stack)
        stack.axis = .horizontal
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.spacing = 0
        stack.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12))
        }
        
        insertSubview(indicator, belowSubview: stack)
        indicator.backgroundColor = UIColor.systemBlue
        indicator.layer.cornerRadius = 14
        indicator.alpha = 0.15
        indicator.isUserInteractionEnabled = false
        indicator.snp.makeConstraints { make in
            make.size.equalTo(CGSize(width: 80, height: 80))
            make.centerY.equalTo(stack)
            make.centerX.equalTo(stack)
        }
    }
    
    func configure(items: [(String, String)]) {
        buttons.forEach { $0.removeFromSuperview() }
        titles.removeAll()
        buttons.removeAll()
        itemContainers.removeAll()
        stack.arrangedSubviews.forEach { stack.removeArrangedSubview($0); $0.removeFromSuperview() }
        
        for (idx, item) in items.enumerated() {
            let btn = UIButton(type: .system)
            btn.tintColor = .systemBlue
            btn.setImage(UIImage(systemName: item.1), for: .normal)
            btn.tag = idx
            btn.addTarget(self, action: #selector(onTap(_:)), for: .touchUpInside)
            btn.imageView?.contentMode = .scaleAspectFit
            btn.contentVerticalAlignment = .center
            btn.contentHorizontalAlignment = .center
            
            let title = UILabel()
            title.text = item.0
            title.font = .systemFont(ofSize: 11, weight: .semibold)
            title.textColor = UIColor.systemBlue.withAlphaComponent(0.9)
            title.textAlignment = .center
            title.alpha = 0.0
            
            let itemContainer = UIStackView(arrangedSubviews: [btn, title])
            itemContainer.axis = .vertical
            itemContainer.alignment = .center
            itemContainer.spacing = 4
            
            stack.addArrangedSubview(itemContainer)
            buttons.append(btn)
            titles.append(title)
            itemContainers.append(itemContainer)
            
            btn.snp.makeConstraints { make in
                make.width.height.equalTo(32)
            }
        }
        layoutIfNeeded()
    }
    
    @objc private func onTap(_ sender: UIButton) {
        setSelected(index: sender.tag, animated: true)
        onSelect?(sender.tag)
    }
    
    func setSelected(index: Int, animated: Bool) {
        guard index >= 0, index < buttons.count else { return }
        currentIndex = index
        
        for (i, t) in titles.enumerated() {
            t.alpha = (i == index) ? 1.0 : 0.0
        }
        
        let targetBtn = buttons[index]
        let anim = { targetBtn.transform = CGAffineTransform(scaleX: 1.18, y: 1.18) }
        let back = { targetBtn.transform = .identity }
        
        if animated {
            UIView.animate(withDuration: 0.12, animations: anim) { _ in
                UIView.animate(withDuration: 0.22,
                               delay: 0,
                               usingSpringWithDamping: 0.7,
                               initialSpringVelocity: 0.6,
                               options: [.curveEaseInOut],
                               animations: back, completion: nil)
            }
        } else {
            back()
        }
        
        let container = itemContainers[index]
        let move = {
            self.indicator.snp.remakeConstraints { make in
                make.size.equalTo(CGSize(width: 62, height: 62))
                make.centerY.equalTo(container.snp.centerY)
                make.centerX.equalTo(container.snp.centerX)
            }
            self.layoutIfNeeded()
        }
        
        if animated {
            UIView.animate(withDuration: 0.28,
                           delay: 0,
                           usingSpringWithDamping: 0.75,
                           initialSpringVelocity: 0.8,
                           options: [.curveEaseInOut],
                           animations: move, completion: nil)
        } else {
            move()
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.shadowColor = UIColor.black.withAlphaComponent(0.15).cgColor
        layer.shadowOpacity = 1
        layer.shadowRadius = 14
        layer.shadowOffset = CGSize(width: 0, height: 6)
    }
}
