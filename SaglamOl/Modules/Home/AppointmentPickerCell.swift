//
//  AppointmentPickerCell.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 13.10.25.
//

import UIKit
import SnapKit

protocol AppointmentPickerCellDelegate: AnyObject {
    func appointmentCell(_ cell: AppointmentPickerCell,
                         didSelect date: Date,
                         time: Date,
                         note: String)
    func appointmentCellDidSubmit(_ cell: AppointmentPickerCell,
                                  date: Date,
                                  time: Date,
                                  note: String)
}

final class AppointmentPickerCell: UITableViewCell {
    
    weak var delegate: AppointmentPickerCellDelegate?
    
    private var didPerformInitialLayout = false
    private var didAttachToWindow = false
    private var needsInitialScroll = true
    
    private lazy var weekLayout: UICollectionViewFlowLayout = {
        $0.scrollDirection = .horizontal
        $0.minimumInteritemSpacing = 8
        $0.minimumLineSpacing = 8
        $0.sectionInset = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
        $0.estimatedItemSize = .zero
        return $0
    }(UICollectionViewFlowLayout())
    
    private lazy var weekCollection: UICollectionView = {
        $0.showsHorizontalScrollIndicator = false
        $0.backgroundColor = .clear
        $0.isPagingEnabled = true
        if #available(iOS 11.0, *) {
            $0.contentInsetAdjustmentBehavior = .never
        }
        $0.alwaysBounceHorizontal = false
        $0.dataSource = self
        $0.delegate = self
        $0.register(AppointmentPickerCell.DayCardCell.self,
                    forCellWithReuseIdentifier: DayCardCell.reuseID)
        return $0
    }(UICollectionView(frame: .zero, collectionViewLayout: weekLayout))
    
    private let inputsStackView: UIStackView = {
        $0.axis = .horizontal
        $0.alignment = .fill
        $0.distribution = .fill
        $0.spacing = 12
        return $0
    }(UIStackView())
    
    private let cardContainer: UIView = {
        $0.backgroundColor = .white
        $0.layer.cornerRadius = 16
        $0.layer.masksToBounds = true
        return $0
    }(UIView())
    
    private let timePicker: UIDatePicker = {
        $0.datePickerMode = .time
        if #available(iOS 14.0, *) {
            $0.preferredDatePickerStyle = .compact
        }
        return $0
    }(UIDatePicker())
    
    private let noteField: UITextField = {
        $0.placeholder = "Note..."
        $0.font = .systemFont(ofSize: 14)
        $0.borderStyle = .roundedRect
        $0.clearButtonMode = .whileEditing
        $0.returnKeyType = .done
        return $0
    }(UITextField())
    
    private var days: [Date] = []
    private var selectedIndex: Int = 0 {
        didSet { updateSelectionUI() }
    }
    
    private let calendar = Calendar.current
    private let weeksBefore = 52
    private let weeksAfter  = 52
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }
    
    private func commonInit() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        if #available(iOS 14.0, *) { backgroundConfiguration = .clear() }
        selectionStyle = .none
        
        setupUI()
        setupConstraints()
        buildDaysAroundToday()
        hookActions()
    }
    
    override func willMove(toWindow newWindow: UIWindow?) {
        super.willMove(toWindow: newWindow)
        if newWindow != nil && !didAttachToWindow {
            didAttachToWindow = true
            DispatchQueue.main.async { [weak self] in
                self?.ensureLayoutAndDataReady()
                self?.performInitialScrollIfNeeded()
            }
        }
    }
    
    func configure(weekStart: Date? = nil, preselected date: Date? = nil, note: String? = nil) {
        buildDaysAroundToday()
        needsInitialScroll = true
        
        UIView.performWithoutAnimation {
            weekCollection.reloadData()
            weekCollection.layoutIfNeeded()
        }
        
        if let date,
           let first = days.first, let last = days.last,
           date >= first && date <= last,
           let idx = indexFor(date: date) {
            selectedIndex = idx
        } else {
            selectedIndex = indexFor(date: Date()) ?? 0
        }
        noteField.text = note
    }
    
    func selectedDateTime() -> Date? {
        guard days.indices.contains(selectedIndex) else { return nil }
        let day = days[selectedIndex]
        let time = timePicker.date
        
        var comps = calendar.dateComponents([.year, .month, .day], from: day)
        let timeComps = calendar.dateComponents([.hour, .minute, .second], from: time)
        comps.hour = timeComps.hour
        comps.minute = timeComps.minute
        comps.second = timeComps.second
        return calendar.date(from: comps)
    }
    
    private func setupUI() {
        contentView.addSubview(cardContainer)
        cardContainer.addSubview(weekCollection)
        cardContainer.addSubview(inputsStackView)
        
        inputsStackView.addArrangedSubview(timePicker)
        inputsStackView.addArrangedSubview(noteField)
    }
    
    private func setupConstraints() {
        cardContainer.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 2, bottom: 8, right: 2))
        }
        
        weekCollection.snp.makeConstraints { make in
            make.top.equalTo(cardContainer).inset(12)
            make.leading.trailing.equalTo(cardContainer)
            make.height.equalTo(70)
        }
        
        inputsStackView.snp.makeConstraints { make in
            make.top.equalTo(weekCollection.snp.bottom).offset(12)
            make.leading.trailing.equalTo(cardContainer).inset(12)
            make.bottom.equalTo(cardContainer).inset(12)
        }
        
        timePicker.snp.makeConstraints { make in
            make.width.equalTo(80)
            make.height.equalTo(44)
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let inset = weekLayout.sectionInset.left + weekLayout.sectionInset.right
        let totalSpacing = weekLayout.minimumInteritemSpacing * 6
        let available = weekCollection.bounds.width - inset - totalSpacing
        let itemWidth = floor(max(available, 0) / 7.0)
        weekLayout.itemSize = CGSize(width: itemWidth, height: 70)
        weekLayout.invalidateLayout()
        
        if !didPerformInitialLayout, weekCollection.bounds.width > 0 {
            didPerformInitialLayout = true
        }
    }
    
    private func ensureLayoutAndDataReady() {
        contentView.layoutIfNeeded()
        weekCollection.layoutIfNeeded()
        
        if days.isEmpty {
            buildDaysAroundToday()
        }
        
        if weekLayout.itemSize.width <= 0 {
            let inset = weekLayout.sectionInset.left + weekLayout.sectionInset.right
            let totalSpacing = weekLayout.minimumInteritemSpacing * 6
            let available = max(weekCollection.bounds.width, cardContainer.bounds.width) - inset - totalSpacing
            let w = floor(max(available, 0) / 7.0)
            weekLayout.itemSize = CGSize(width: w, height: 70)
            weekLayout.invalidateLayout()
            weekCollection.layoutIfNeeded()
        }
        
        if weekCollection.numberOfItems(inSection: 0) != days.count {
            UIView.performWithoutAnimation {
                weekCollection.reloadData()
                weekCollection.layoutIfNeeded()
            }
        }
    }
    
    private func performInitialScrollIfNeeded() {
        guard needsInitialScroll, !days.isEmpty else { return }
        needsInitialScroll = false
        
        let todayIdx = indexFor(date: Date()) ?? 0
        selectedIndex = todayIdx
        
        UIView.performWithoutAnimation {
            weekCollection.layoutIfNeeded()
            let firstOfWeek = todayIdx - (todayIdx % 7)
            let indexPath = IndexPath(item: max(min(firstOfWeek, days.count - 1), 0), section: 0)
            weekCollection.scrollToItem(at: indexPath, at: .left, animated: false)
            updateSelectionUI()
        }
    }
    
    private func hookActions() {
        timePicker.addTarget(self, action: #selector(onInputsChanged), for: .valueChanged)
        noteField.addTarget(self, action: #selector(onInputsChanged), for: .editingChanged)
        noteField.delegate = self
    }
    
    private func submitCurrent() {
        guard days.indices.contains(selectedIndex) else { return }
        let day = days[selectedIndex]
        let time = timePicker.date
        let note = noteField.text ?? ""
        delegate?.appointmentCellDidSubmit(self, date: day, time: time, note: note)
    }
    
    private func startOfWeek(for date: Date) -> Date {
        calendar.startOfDay(for: date)
    }
    
    private func buildDaysAroundToday() {
        let today = startOfWeek(for: Date())
        buildDays(startingFrom: today)
    }
    
    private func buildDays(startingFrom start: Date) {
        let today = calendar.startOfDay(for: Date())
        let startClamped = max(start, today)
        
        guard let endExclusive = calendar.date(byAdding: .month, value: 1, to: startClamped) else {
            days = [startClamped]
            return
        }
        
        var cursor = startClamped
        var tmp: [Date] = []
        while cursor < endExclusive {
            tmp.append(cursor)
            guard let next = calendar.date(byAdding: .day, value: 1, to: cursor) else { break }
            cursor = next
        }
        days = tmp
    }
    
    private func indexFor(date: Date) -> Int? {
        days.firstIndex { calendar.isDate($0, inSameDayAs: date) }
    }
    
    private func pageAlignedScroll(to index: Int, animated: Bool) {
        guard days.indices.contains(index) else { return }
        weekCollection.layoutIfNeeded()
        weekCollection.scrollToItem(at: IndexPath(item: index, section: 0), at: .left, animated: animated)
    }
    
    private func select(date: Date, animated: Bool, centerWeek: Bool) {
        guard let idx = indexFor(date: date) else { return }
        selectedIndex = idx
        weekCollection.reloadData()
        if centerWeek {
            let firstOfWeek = idx - (idx % 7)
            pageAlignedScroll(to: firstOfWeek, animated: animated)
        } else {
            weekCollection.scrollToItem(at: .init(item: idx, section: 0),
                                        at: .centeredHorizontally,
                                        animated: animated)
        }
    }
    
    private func updateSelectionUI() {
        for cell in weekCollection.visibleCells {
            guard let cell = cell as? DayCardCell,
                  let idx = weekCollection.indexPath(for: cell)?.item else { continue }
            cell.isSelectedDay = (idx == selectedIndex)
        }
        notifyDelegate()
    }
    
    @objc private func onInputsChanged() {
        notifyDelegate()
    }
    
    private func notifyDelegate() {
        guard days.indices.contains(selectedIndex) else { return }
        let day = days[selectedIndex]
        let note = noteField.text ?? ""
        let time = timePicker.date
        delegate?.appointmentCell(self, didSelect: day, time: time, note: note)
    }
}

extension AppointmentPickerCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        days.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: DayCardCell.reuseID,
            for: indexPath
        ) as! DayCardCell
        
        let day = days[indexPath.item]
        let dayNum = calendar.component(.day, from: day)
        
        cell.configure(
            dayText: "\(dayNum)",
            weekdayText: Self.cachedFormatter.string(from: day).uppercased()
        )
        cell.isSelectedDay = (indexPath.item == selectedIndex)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.item
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        snapSelectionToVisibleWeek()
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if !decelerate { snapSelectionToVisibleWeek() }
    }
    
    private func snapSelectionToVisibleWeek() {
        guard let firstVisible = weekCollection.indexPathsForVisibleItems.min(by: { $0.item < $1.item }) else { return }
        let firstOfWeek = firstVisible.item - (firstVisible.item % 7)
        if !(firstOfWeek..<(firstOfWeek + 7)).contains(selectedIndex) {
            selectedIndex = firstOfWeek
        }
    }
    
    private static let cachedFormatter: DateFormatter = {
        $0.locale = .current
        $0.dateFormat = "EEE"
        return $0
    }(DateFormatter())
}

extension AppointmentPickerCell: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        submitCurrent()
        textField.resignFirstResponder()
        return true
    }
}

extension AppointmentPickerCell {
    fileprivate final class DayCardCell: UICollectionViewCell {
        static let reuseID = "DayCardCell"
        
        private let stack: UIStackView = {
            $0.axis = .vertical
            $0.alignment = .center
            $0.distribution = .fill
            $0.spacing = 4
            return $0
        }(UIStackView())
        
        private let dayLabel: UILabel = {
            $0.font = .boldSystemFont(ofSize: 18)
            $0.textAlignment = .center
            return $0
        }(UILabel())
        
        private let weekdayLabel: UILabel = {
            $0.font = .systemFont(ofSize: 11, weight: .medium)
            $0.textAlignment = .center
            $0.textColor = .secondaryLabel
            return $0
        }(UILabel())
        
        var isSelectedDay: Bool = false {
            didSet { applyState() }
        }
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            contentView.layer.cornerRadius = 12
            contentView.layer.masksToBounds = true
            contentView.backgroundColor = .secondarySystemBackground
            
            contentView.addSubview(stack)
            stack.addArrangedSubview(dayLabel)
            stack.addArrangedSubview(weekdayLabel)
            stack.snp.makeConstraints { $0.edges.equalToSuperview().inset(8) }
        }
        
        required init?(coder: NSCoder) {
            super.init(coder: coder)
        }
        
        func configure(dayText: String, weekdayText: String) {
            dayLabel.text = dayText
            weekdayLabel.text = weekdayText
            applyState()
        }
        
        private func applyState() {
            if isSelectedDay {
                contentView.backgroundColor = .systemBlue
                dayLabel.textColor = .white
                weekdayLabel.textColor = .white.withAlphaComponent(0.9)
            } else {
                contentView.backgroundColor = .secondarySystemBackground
                dayLabel.textColor = .label
                weekdayLabel.textColor = .secondaryLabel
            }
        }
        
        override var isHighlighted: Bool {
            didSet {
                UIView.animate(withDuration: 0.08) {
                    self.contentView.alpha = self.isHighlighted ? 0.7 : 1.0
                }
            }
        }
    }
}
