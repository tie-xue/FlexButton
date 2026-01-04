//
//  FlexButton.swift
//  FlexButton
//
//  A flexible image-text button component for iOS
//

import UIKit

/// A flexible button component supporting various image-text layouts, animations, and states
open class FlexButton: UIView {

    // MARK: - UI Components

    /// Image view for displaying button image
    public lazy var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    /// Label for displaying button text
    public lazy var textLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var circularBorderView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.isUserInteractionEnabled = false
        view.isHidden = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // MARK: - Constraint Storage

    private var containerConstraints: [NSLayoutConstraint] = []
    private var imageConstraints: [NSLayoutConstraint] = []
    private var textConstraints: [NSLayoutConstraint] = []
    private var circularBorderConstraints: [NSLayoutConstraint] = []

    // MARK: - Properties

    /// Button configuration
    open var config: FlexButtonConfig = .default {
        didSet {
            updateAppearance()
            setNeedsLayout()
        }
    }

    /// Whether the button is in selected state
    open var isSelected: Bool = false {
        didSet {
            updateSelectedState()
        }
    }

    /// Whether the button is enabled
    open var isEnabled: Bool = true {
        didSet {
            alpha = isEnabled ? 1.0 : 0.5
            isUserInteractionEnabled = isEnabled
        }
    }

    /// Normal state image
    open var normalImage: UIImage? {
        didSet {
            updateImage()
        }
    }

    /// Selected state image
    open var selectedImage: UIImage? {
        didSet {
            updateImage()
        }
    }

    /// Normal state text
    open var normalText: String? {
        didSet {
            updateText()
        }
    }

    /// Selected state text
    open var selectedText: String? {
        didSet {
            updateText()
        }
    }

    /// Tap callback
    open var onTapped: (() -> Void)?

    /// State change callback
    open var onStateChanged: ((Bool) -> Void)?

    /// Haptic feedback handler - called on button tap
    /// Set this to integrate with your haptic feedback system
    open var hapticFeedbackHandler: (() -> Void)?

    /// Debug log handler
    open var debugLogHandler: ((String) -> Void)?

    /// Tint color override
    open override var tintColor: UIColor! {
        get {
            return super.tintColor
        }
        set {
            super.tintColor = newValue
            imageView.tintColor = newValue
        }
    }

    // MARK: - Initialization

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    /// Initialize with configuration
    public convenience init(config: FlexButtonConfig) {
        self.init(frame: .zero)
        self.config = config
        updateAppearance()
    }

    // MARK: - Setup

    private func setupUI() {
        addSubview(containerView)
        addSubview(circularBorderView)
        containerView.addSubview(imageView)
        containerView.addSubview(textLabel)

        setupConstraints()

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        addGestureRecognizer(tapGesture)

        updateAppearance()
    }

    private func setupConstraints() {
        updateContainerConstraints()
        updateLayoutConstraints()
        setupCircularBorderConstraints()
    }

    private func setupCircularBorderConstraints() {
        NSLayoutConstraint.deactivate(circularBorderConstraints)
        circularBorderConstraints.removeAll()

        let borderSize = config.currentCircularBorderSize(isSelected: isSelected)

        circularBorderConstraints = [
            circularBorderView.widthAnchor.constraint(equalToConstant: borderSize),
            circularBorderView.heightAnchor.constraint(equalToConstant: borderSize),
            circularBorderView.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            circularBorderView.centerYAnchor.constraint(equalTo: imageView.centerYAnchor)
        ]

        NSLayoutConstraint.activate(circularBorderConstraints)
    }

    private func updateContainerConstraints() {
        NSLayoutConstraint.deactivate(containerConstraints)
        containerConstraints.removeAll()

        let contentInsets = config.currentContentInsets(isSelected: isSelected)
        let contentAlignment = config.currentContentAlignment(isSelected: isSelected)

        var constraints: [NSLayoutConstraint] = []

        switch contentAlignment {
        case .center:
            constraints.append(containerView.centerXAnchor.constraint(equalTo: centerXAnchor))
            constraints.append(containerView.centerYAnchor.constraint(equalTo: centerYAnchor))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))

        case .left(let margin):
            constraints.append(containerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: contentInsets.left + margin))
            constraints.append(containerView.centerYAnchor.constraint(equalTo: centerYAnchor))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))

        case .right(let margin):
            constraints.append(containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -contentInsets.right - margin))
            constraints.append(containerView.centerYAnchor.constraint(equalTo: centerYAnchor))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))

        case .top(let margin):
            constraints.append(containerView.topAnchor.constraint(equalTo: topAnchor, constant: contentInsets.top + margin))
            constraints.append(containerView.centerXAnchor.constraint(equalTo: centerXAnchor))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))

        case .bottom(let margin):
            constraints.append(containerView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -contentInsets.bottom - margin))
            constraints.append(containerView.centerXAnchor.constraint(equalTo: centerXAnchor))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))

        case .topLeft(let x, let y):
            constraints.append(containerView.topAnchor.constraint(equalTo: topAnchor, constant: contentInsets.top + y))
            constraints.append(containerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: contentInsets.left + x))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))

        case .topRight(let x, let y):
            constraints.append(containerView.topAnchor.constraint(equalTo: topAnchor, constant: contentInsets.top + y))
            constraints.append(containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -contentInsets.right - x))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))

        case .bottomLeft(let x, let y):
            constraints.append(containerView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -contentInsets.bottom - y))
            constraints.append(containerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: contentInsets.left + x))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))

        case .bottomRight(let x, let y):
            constraints.append(containerView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -contentInsets.bottom - y))
            constraints.append(containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -contentInsets.right - x))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))

        case .custom(let x, let y):
            constraints.append(containerView.centerXAnchor.constraint(equalTo: centerXAnchor, constant: x))
            constraints.append(containerView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: y))
            constraints.append(containerView.topAnchor.constraint(greaterThanOrEqualTo: topAnchor, constant: contentInsets.top))
            constraints.append(containerView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: contentInsets.left))
            constraints.append(containerView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -contentInsets.right))
            constraints.append(containerView.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -contentInsets.bottom))
        }

        containerConstraints = constraints
        NSLayoutConstraint.activate(containerConstraints)
    }

    private func updateAppearance() {
        updateBackgroundStyle()

        layer.cornerRadius = config.currentCornerRadius(isSelected: isSelected)
        layer.borderWidth = config.currentBorderWidth(isSelected: isSelected)
        layer.borderColor = config.currentBorderColor(isSelected: isSelected).cgColor

        textLabel.font = config.currentTextFont(isSelected: isSelected)

        updateCircularBorderStyle()
        updateSelectedState()
        updateImage()
        updateText()

        updateContainerConstraints()
        updateLayoutConstraints()
        setupCircularBorderConstraints()
    }

    private func updateCircularBorderStyle() {
        let shouldShow = config.currentShowCircularBorder(isSelected: isSelected)
        let borderSize = config.currentCircularBorderSize(isSelected: isSelected)
        let borderWidth = config.currentCircularBorderWidth(isSelected: isSelected)
        let borderColor = config.currentCircularBorderColor(isSelected: isSelected)

        circularBorderView.isHidden = !shouldShow

        if shouldShow {
            circularBorderView.layer.cornerRadius = borderSize / 2
            circularBorderView.layer.borderWidth = borderWidth
            circularBorderView.layer.borderColor = borderColor.cgColor
            circularBorderView.layer.masksToBounds = true
        }
    }

    private func updateBackgroundStyle() {
        removeButtonGradient()

        let currentStyle = config.currentBackgroundStyle(isSelected: isSelected)
        switch currentStyle {
        case .color(let color):
            backgroundColor = color
        case .gradient(let colors, let direction, let alpha):
            backgroundColor = .clear
            DispatchQueue.main.async { [weak self] in
                self?.applyGradient(colors: colors, direction: direction, alpha: alpha)
            }
        }
    }

    private func applyGradient(colors: [UIColor], direction: FlexGradientDirection, alpha: CGFloat) {
        guard bounds.size.width > 0 && bounds.size.height > 0 else {
            DispatchQueue.main.async { [weak self] in
                self?.applyGradient(colors: colors, direction: direction, alpha: alpha)
            }
            return
        }

        let gradientPoints = direction.gradientPoints

        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = bounds
        gradientLayer.colors = colors.map { $0.cgColor }
        gradientLayer.startPoint = gradientPoints.start
        gradientLayer.endPoint = gradientPoints.end
        gradientLayer.opacity = Float(alpha)
        gradientLayer.cornerRadius = config.currentCornerRadius(isSelected: isSelected)
        gradientLayer.masksToBounds = true

        layer.insertSublayer(gradientLayer, at: 0)
    }

    private func removeButtonGradient() {
        layer.sublayers?.removeAll { $0 is CAGradientLayer }
    }

    private func updateLayoutConstraints() {
        NSLayoutConstraint.deactivate(imageConstraints)
        NSLayoutConstraint.deactivate(textConstraints)
        imageConstraints.removeAll()
        textConstraints.removeAll()

        imageView.isHidden = false
        textLabel.isHidden = false

        let currentPosition = config.currentPosition(isSelected: isSelected)
        switch currentPosition {
        case .imageTop:
            setupImageTopLayout()
        case .imageBottom:
            setupImageBottomLayout()
        case .imageLeft:
            setupImageLeftLayout()
        case .imageRight:
            setupImageRightLayout()
        case .imageOnly:
            setupImageOnlyLayout()
        case .textOnly:
            setupTextOnlyLayout()
        }
    }

    private func setupImageTopLayout() {
        let currentImageSize = config.currentImageSize(isSelected: isSelected)
        let currentSpacing = config.currentSpacing(isSelected: isSelected)
        let currentImageOffset = config.currentImageOffset(isSelected: isSelected)
        let currentTextOffset = config.currentTextOffset(isSelected: isSelected)

        imageConstraints = [
            imageView.widthAnchor.constraint(equalToConstant: currentImageSize.width),
            imageView.heightAnchor.constraint(equalToConstant: currentImageSize.height),
            imageView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor, constant: currentImageOffset.x),
            imageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: currentImageOffset.y)
        ]

        textConstraints = [
            textLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor, constant: currentTextOffset.x),
            textLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: currentSpacing + currentTextOffset.y),
            textLabel.leadingAnchor.constraint(greaterThanOrEqualTo: containerView.leadingAnchor),
            textLabel.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor),
            textLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor)
        ]

        NSLayoutConstraint.activate(imageConstraints)
        NSLayoutConstraint.activate(textConstraints)
    }

    private func setupImageBottomLayout() {
        let currentImageSize = config.currentImageSize(isSelected: isSelected)
        let currentSpacing = config.currentSpacing(isSelected: isSelected)
        let currentImageOffset = config.currentImageOffset(isSelected: isSelected)
        let currentTextOffset = config.currentTextOffset(isSelected: isSelected)

        textConstraints = [
            textLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor, constant: currentTextOffset.x),
            textLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: currentTextOffset.y),
            textLabel.leadingAnchor.constraint(greaterThanOrEqualTo: containerView.leadingAnchor),
            textLabel.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor)
        ]

        imageConstraints = [
            imageView.widthAnchor.constraint(equalToConstant: currentImageSize.width),
            imageView.heightAnchor.constraint(equalToConstant: currentImageSize.height),
            imageView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor, constant: currentImageOffset.x),
            imageView.topAnchor.constraint(equalTo: textLabel.bottomAnchor, constant: currentSpacing + currentImageOffset.y),
            imageView.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor)
        ]

        NSLayoutConstraint.activate(textConstraints)
        NSLayoutConstraint.activate(imageConstraints)
    }

    private func setupImageLeftLayout() {
        let currentImageSize = config.currentImageSize(isSelected: isSelected)
        let currentSpacing = config.currentSpacing(isSelected: isSelected)
        let currentImageOffset = config.currentImageOffset(isSelected: isSelected)
        let currentTextOffset = config.currentTextOffset(isSelected: isSelected)

        imageConstraints = [
            imageView.widthAnchor.constraint(equalToConstant: currentImageSize.width),
            imageView.heightAnchor.constraint(equalToConstant: currentImageSize.height),
            imageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: currentImageOffset.y),
            imageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: currentImageOffset.x)
        ]

        textConstraints = [
            textLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: currentTextOffset.y),
            textLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: currentSpacing + currentTextOffset.x),
            textLabel.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor),
            textLabel.topAnchor.constraint(greaterThanOrEqualTo: containerView.topAnchor),
            textLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor)
        ]

        NSLayoutConstraint.activate(imageConstraints)
        NSLayoutConstraint.activate(textConstraints)
    }

    private func setupImageRightLayout() {
        let currentImageSize = config.currentImageSize(isSelected: isSelected)
        let currentSpacing = config.currentSpacing(isSelected: isSelected)
        let currentImageOffset = config.currentImageOffset(isSelected: isSelected)
        let currentTextOffset = config.currentTextOffset(isSelected: isSelected)

        textConstraints = [
            textLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: currentTextOffset.y),
            textLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: currentTextOffset.x),
            textLabel.topAnchor.constraint(greaterThanOrEqualTo: containerView.topAnchor),
            textLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor)
        ]

        imageConstraints = [
            imageView.widthAnchor.constraint(equalToConstant: currentImageSize.width),
            imageView.heightAnchor.constraint(equalToConstant: currentImageSize.height),
            imageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: currentImageOffset.y),
            imageView.leadingAnchor.constraint(equalTo: textLabel.trailingAnchor, constant: currentSpacing + currentImageOffset.x),
            imageView.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor)
        ]

        NSLayoutConstraint.activate(textConstraints)
        NSLayoutConstraint.activate(imageConstraints)
    }

    private func setupImageOnlyLayout() {
        textLabel.isHidden = true

        let currentImageSize = config.currentImageSize(isSelected: isSelected)
        let currentImageOffset = config.currentImageOffset(isSelected: isSelected)

        imageConstraints = [
            imageView.widthAnchor.constraint(equalToConstant: currentImageSize.width),
            imageView.heightAnchor.constraint(equalToConstant: currentImageSize.height),
            imageView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor, constant: currentImageOffset.x),
            imageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: currentImageOffset.y)
        ]

        NSLayoutConstraint.activate(imageConstraints)
    }

    private func setupTextOnlyLayout() {
        imageView.isHidden = true

        let currentTextOffset = config.currentTextOffset(isSelected: isSelected)

        textConstraints = [
            textLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor, constant: currentTextOffset.x),
            textLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: currentTextOffset.y),
            textLabel.leadingAnchor.constraint(greaterThanOrEqualTo: containerView.leadingAnchor),
            textLabel.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor),
            textLabel.topAnchor.constraint(greaterThanOrEqualTo: containerView.topAnchor),
            textLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor)
        ]

        NSLayoutConstraint.activate(textConstraints)
    }

    open override func layoutSubviews() {
        super.layoutSubviews()
        updateGradientFrame()
    }

    private func updateGradientFrame() {
        layer.sublayers?.forEach { sublayer in
            if let gradientLayer = sublayer as? CAGradientLayer {
                gradientLayer.frame = bounds
                gradientLayer.cornerRadius = config.currentCornerRadius(isSelected: isSelected)
            }
        }
    }

    // MARK: - Animation

    private func performAnimation() {
        switch config.animationType {
        case .none:
            break
        case .scale:
            performScaleAnimation()
        case .bounce:
            performBounceAnimation()
        case .heartBeat:
            performHeartBeatAnimation()
        case .rotation:
            performRotationAnimation()
        case .shake:
            performShakeAnimation()
        case .pulse:
            performPulseAnimation()
        }
    }

    private func getAnimationTargetViews() -> [UIView] {
        switch config.animationTarget {
        case .wholeButton:
            return [self]
        case .imageOnly:
            return [imageView]
        case .textOnly:
            return [textLabel]
        }
    }

    private func performScaleAnimation() {
        let targetViews = getAnimationTargetViews()

        for targetView in targetViews {
            UIView.animate(withDuration: config.animationDuration / 2, animations: {
                targetView.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    targetView.transform = .identity
                }
            }
        }
    }

    private func performBounceAnimation() {
        let targetViews = getAnimationTargetViews()

        for targetView in targetViews {
            UIView.animate(withDuration: config.animationDuration,
                          delay: 0,
                          usingSpringWithDamping: 0.5,
                          initialSpringVelocity: 0.8,
                          options: .curveEaseInOut,
                          animations: {
                targetView.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    targetView.transform = .identity
                }
            }
        }
    }

    private func performHeartBeatAnimation() {
        let targetView: UIView
        switch config.animationTarget {
        case .wholeButton:
            targetView = self
        case .imageOnly:
            targetView = imageView
        case .textOnly:
            targetView = textLabel
        }

        let animation = CAKeyframeAnimation(keyPath: "transform.scale")
        animation.values = [1.0, 1.4, 1.0, 1.2, 1.0]
        animation.keyTimes = [0, 0.2, 0.4, 0.6, 1.0]
        animation.duration = config.animationDuration
        animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)

        targetView.layer.add(animation, forKey: "heartbeat")

        if config.animationTarget == .imageOnly || config.animationTarget == .wholeButton {
            UIView.animate(withDuration: config.animationDuration / 2, animations: {
                self.imageView.tintColor = self.config.selectedTextColor
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    self.imageView.tintColor = nil
                }
            }
        }

        if config.animationTarget == .textOnly {
            let originalColor = textLabel.textColor
            UIView.animate(withDuration: config.animationDuration / 2, animations: {
                self.textLabel.textColor = self.config.selectedTextColor
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    self.textLabel.textColor = originalColor
                }
            }
        }
    }

    private func performRotationAnimation() {
        let targetViews = getAnimationTargetViews()

        for targetView in targetViews {
            UIView.animate(withDuration: config.animationDuration, animations: {
                targetView.transform = CGAffineTransform(rotationAngle: .pi)
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    targetView.transform = .identity
                }
            }
        }
    }

    private func performShakeAnimation() {
        let targetViews = getAnimationTargetViews()

        for targetView in targetViews {
            let animation = CAKeyframeAnimation(keyPath: "transform.rotation")
            animation.values = [0, -0.1, 0.1, -0.1, 0.1, 0]
            animation.keyTimes = [0, 0.2, 0.4, 0.6, 0.8, 1.0]
            animation.duration = config.animationDuration
            animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)

            targetView.layer.add(animation, forKey: "shake")

            UIView.animate(withDuration: config.animationDuration / 2, animations: {
                targetView.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    targetView.transform = .identity
                }
            }
        }
    }

    private func performPulseAnimation() {
        let targetViews = getAnimationTargetViews()

        for targetView in targetViews {
            UIView.animate(withDuration: config.animationDuration / 2, animations: {
                targetView.alpha = 0.6
            }) { _ in
                UIView.animate(withDuration: self.config.animationDuration / 2) {
                    targetView.alpha = 1.0
                }
            }
        }
    }

    // MARK: - Actions

    @objc private func handleTap() {
        guard isEnabled else { return }

        // Trigger haptic feedback via callback
        hapticFeedbackHandler?()

        // Perform animation
        performAnimation()

        // Call tap handler
        onTapped?()
    }

    // MARK: - Public Methods

    /// Set image for state
    open func setImage(_ image: UIImage?, for state: UIControl.State) {
        if state == .normal {
            normalImage = image
        } else if state == .selected {
            selectedImage = image
        }
    }

    /// Set title for state
    open func setTitle(_ title: String?, for state: UIControl.State) {
        if state == .normal {
            normalText = title
        } else if state == .selected {
            selectedText = title
        }
    }

    /// Toggle selected state
    open func toggleSelected() {
        isSelected.toggle()
        onStateChanged?(isSelected)
    }

    /// Set selected state with optional animation
    open func setSelected(_ selected: Bool, animated: Bool = true) {
        if animated && selected != isSelected {
            performAnimation()
        }
        isSelected = selected
        onStateChanged?(isSelected)
    }

    // MARK: - Private Methods

    private func updateSelectedState() {
        textLabel.textColor = config.currentTextColor(isSelected: isSelected)
        textLabel.font = config.currentTextFont(isSelected: isSelected)

        updateBackgroundStyle()

        layer.cornerRadius = config.currentCornerRadius(isSelected: isSelected)
        layer.borderWidth = config.currentBorderWidth(isSelected: isSelected)
        layer.borderColor = config.currentBorderColor(isSelected: isSelected).cgColor

        updateContainerConstraints()
        updateLayoutConstraints()

        updateCircularBorderStyle()
        setupCircularBorderConstraints()

        updateImage()
        updateText()
        applyImageCornerRadius()
    }

    private func updateImage() {
        let image = isSelected ? (selectedImage ?? normalImage) : normalImage
        imageView.image = image

        let currentPosition = config.currentPosition(isSelected: isSelected)
        imageView.isHidden = (image == nil) || (currentPosition == .textOnly)

        applyImageCornerRadius()
    }

    private func updateText() {
        let text = isSelected ? (selectedText ?? normalText) : normalText
        textLabel.text = text

        let currentPosition = config.currentPosition(isSelected: isSelected)
        textLabel.isHidden = (text == nil || text!.isEmpty) || (currentPosition == .imageOnly)
    }

    private func applyImageCornerRadius() {
        let isCircular = config.currentIsImageCircular(isSelected: isSelected)
        let customRadius = config.currentImageCornerRadius(isSelected: isSelected)
        let imageSize = config.currentImageSize(isSelected: isSelected)

        if isCircular {
            let radius = min(imageSize.width, imageSize.height) / 2
            imageView.layer.cornerRadius = radius
            imageView.layer.masksToBounds = true
        } else if let radius = customRadius {
            imageView.layer.cornerRadius = radius
            imageView.layer.masksToBounds = true
        } else {
            imageView.layer.cornerRadius = 0
            imageView.layer.masksToBounds = false
        }
    }
}
