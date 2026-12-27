import UIKit

/// Self-contained visual demo. It renders fixed sample markers only.
public final class DemoOverlayView: UIView {
    private let panel = UIView()
    private let titleLabel = UILabel()
    private let boxesSwitch = UISwitch()
    private let labelsSwitch = UISwitch()
    private let distanceSwitch = UISwitch()
    private let markerLayer = CAShapeLayer()

    public override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        configurePanel()
        markerLayer.strokeColor = UIColor.systemGreen.cgColor
        markerLayer.fillColor = UIColor.clear.cgColor
        markerLayer.lineWidth = 2
        layer.addSublayer(markerLayer)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func configurePanel() {
        panel.backgroundColor = UIColor.black.withAlphaComponent(0.82)
        panel.layer.cornerRadius = 14
        panel.layer.borderWidth = 1
        panel.layer.borderColor = UIColor.systemGreen.cgColor
        panel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(panel)

        titleLabel.text = "VISUAL DEMO"
        titleLabel.textColor = .systemGreen
        titleLabel.font = .boldSystemFont(ofSize: 15)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(titleLabel)

        let rows = UIStackView(arrangedSubviews: [
            makeRow("Simulated boxes", boxesSwitch),
            makeRow("Sample labels", labelsSwitch),
            makeRow("Sample distance", distanceSwitch)
        ])
        rows.axis = .vertical
        rows.spacing = 8
        rows.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(rows)

        [boxesSwitch, labelsSwitch, distanceSwitch].forEach {
            $0.isOn = true
            $0.onTintColor = .systemGreen
            $0.addTarget(self, action: #selector(settingChanged), for: .valueChanged)
        }

        NSLayoutConstraint.activate([
            panel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 18),
            panel.topAnchor.constraint(equalTo: topAnchor, constant: 54),
            panel.widthAnchor.constraint(equalToConstant: 230),
            titleLabel.topAnchor.constraint(equalTo: panel.topAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 14),
            rows.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            rows.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 14),
            rows.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -14),
            rows.bottomAnchor.constraint(equalTo: panel.bottomAnchor, constant: -12)
        ])
        panel.addGestureRecognizer(UIPanGestureRecognizer(target: self, action: #selector(dragPanel(_:))))
    }

    private func makeRow(_ title: String, _ toggle: UISwitch) -> UIStackView {
        let label = UILabel()
        label.text = title
        label.textColor = .white
        label.font = .systemFont(ofSize: 13)
        let row = UIStackView(arrangedSubviews: [label, UIView(), toggle])
        row.alignment = .center
        return row
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        markerLayer.frame = bounds
        drawSampleMarkers()
    }

    @objc private func settingChanged() { drawSampleMarkers() }

    @objc private func dragPanel(_ gesture: UIPanGestureRecognizer) {
        guard let view = gesture.view, let parent = view.superview else { return }
        let delta = gesture.translation(in: parent)
        view.center = CGPoint(x: view.center.x + delta.x, y: view.center.y + delta.y)
        gesture.setTranslation(.zero, in: parent)
    }

    private func drawSampleMarkers() {
        // Fixed illustrative coordinates; no game or process data is read.
        let samples = [
            CGRect(x: bounds.width * 0.58, y: bounds.height * 0.36, width: 48, height: 82),
            CGRect(x: bounds.width * 0.76, y: bounds.height * 0.57, width: 42, height: 72)
        ]
        let path = UIBezierPath()
        if boxesSwitch.isOn { samples.forEach { path.append(UIBezierPath(rect: $0)) } }
        markerLayer.path = path.cgPath

        subviews.filter { $0.accessibilityIdentifier == "demo-marker-label" }.forEach { $0.removeFromSuperview() }
        for (index, rect) in samples.enumerated() {
            let text = [
                labelsSwitch.isOn ? "DEMO \(index + 1)" : nil,
                distanceSwitch.isOn ? "25m (sample)" : nil
            ].compactMap { $0 }.joined(separator: " • ")
            guard !text.isEmpty else { continue }
            let label = UILabel(frame: CGRect(x: rect.minX - 12, y: rect.minY - 34, width: 130, height: 30))
            label.accessibilityIdentifier = "demo-marker-label"
            label.text = text
            label.textColor = .systemGreen
            label.font = .boldSystemFont(ofSize: 10)
            addSubview(label)
        }
    }
}
