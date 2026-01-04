//
//  FlexButton+Extensions.swift
//  FlexButton
//
//  Convenience factory methods and UIButton compatibility
//

import UIKit
import ObjectiveC

// MARK: - Factory Methods

extension FlexButton {

    /// Create a play button
    public static func createPlayButton() -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageTop
        config.spacing = 4
        config.imageSize = CGSize(width: 24, height: 24)
        config.textFont = UIFont.systemFont(ofSize: 12, weight: .medium)
        config.textColor = .white
        config.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        config.cornerRadius = 25
        config.animationType = .bounce
        config.contentInsets = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        config.selectedTextColor = .systemBlue

        let button = FlexButton(config: config)
        button.setImage(UIImage(systemName: "play.fill"), for: .normal)
        button.setTitle("Play", for: .normal)
        return button
    }

    /// Create a pause button
    public static func createPauseButton() -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageTop
        config.spacing = 4
        config.imageSize = CGSize(width: 24, height: 24)
        config.textFont = UIFont.systemFont(ofSize: 12, weight: .medium)
        config.textColor = .white
        config.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        config.cornerRadius = 25
        config.animationType = .bounce
        config.contentInsets = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        config.selectedTextColor = .systemRed

        let button = FlexButton(config: config)
        button.setImage(UIImage(systemName: "pause.fill"), for: .normal)
        button.setTitle("Pause", for: .normal)
        return button
    }

    /// Create a back button
    public static func createBackButton() -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageLeft
        config.spacing = 8
        config.imageSize = CGSize(width: 20, height: 20)
        config.textFont = UIFont.systemFont(ofSize: 16, weight: .medium)
        config.textColor = .white
        config.animationType = .scale
        config.contentInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)

        let button = FlexButton(config: config)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.setTitle("Back", for: .normal)
        return button
    }

    /// Create a download button
    public static func createDownloadButton() -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageTop
        config.spacing = 4
        config.imageSize = CGSize(width: 24, height: 24)
        config.textFont = UIFont.systemFont(ofSize: 12, weight: .medium)
        config.textColor = .white
        config.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.6)
        config.cornerRadius = 20
        config.animationType = .scale
        config.contentInsets = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)

        let button = FlexButton(config: config)
        button.setImage(UIImage(systemName: "arrow.down.circle"), for: .normal)
        button.setTitle("Download", for: .normal)
        return button
    }

    /// Create a left-aligned button
    public static func createLeftAlignedButton(image: UIImage? = nil, title: String? = nil, margin: CGFloat = 8) -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageLeft
        config.spacing = 8
        config.imageSize = CGSize(width: 20, height: 20)
        config.textFont = UIFont.systemFont(ofSize: 14, weight: .medium)
        config.textColor = .white
        config.contentAlignment = .left(margin)
        config.animationType = .scale

        let button = FlexButton(config: config)
        if let image = image {
            button.setImage(image, for: .normal)
        }
        if let title = title {
            button.setTitle(title, for: .normal)
        }
        return button
    }

    /// Create a right-aligned button
    public static func createRightAlignedButton(image: UIImage? = nil, title: String? = nil, margin: CGFloat = 8) -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageLeft
        config.spacing = 8
        config.imageSize = CGSize(width: 20, height: 20)
        config.textFont = UIFont.systemFont(ofSize: 14, weight: .medium)
        config.textColor = .white
        config.contentAlignment = .right(margin)
        config.animationType = .scale

        let button = FlexButton(config: config)
        if let image = image {
            button.setImage(image, for: .normal)
        }
        if let title = title {
            button.setTitle(title, for: .normal)
        }
        return button
    }

    /// Create a circular avatar button
    public static func createAvatarButton(avatarSize: CGFloat = 24, margin: CGFloat = 8) -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageLeft
        config.spacing = 12
        config.imageSize = CGSize(width: avatarSize, height: avatarSize)
        config.isImageCircular = true
        config.textFont = UIFont.systemFont(ofSize: 16, weight: .medium)
        config.textColor = .white
        config.contentAlignment = .left(margin)
        config.animationType = .scale

        return FlexButton(config: config)
    }

    /// Create a circular image button
    public static func createCircularImageButton(image: UIImage? = nil, size: CGFloat = 40) -> FlexButton {
        var config = FlexButtonConfig.circularImage(size: CGSize(width: size, height: size))
        config.position = .imageOnly
        config.animationType = .scale

        let button = FlexButton(config: config)
        if let image = image {
            button.setImage(image, for: .normal)
        }
        return button
    }

    /// Create a rounded image button
    public static func createRoundedImageButton(image: UIImage? = nil, size: CGFloat = 40, cornerRadius: CGFloat = 8) -> FlexButton {
        var config = FlexButtonConfig.roundedImage(
            size: CGSize(width: size, height: size),
            cornerRadius: cornerRadius
        )
        config.position = .imageOnly
        config.animationType = .scale

        let button = FlexButton(config: config)
        if let image = image {
            button.setImage(image, for: .normal)
        }
        return button
    }

    /// Create a toolbar-style button
    public static func createToolbarButton(image: UIImage? = nil, title: String? = nil) -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .imageTop
        config.spacing = 4
        config.imageSize = CGSize(width: 22, height: 22)
        config.textFont = UIFont.systemFont(ofSize: 11, weight: .medium)
        config.textColor = .white
        config.contentAlignment = .center
        config.animationType = .scale
        config.animationDuration = 0.15

        let button = FlexButton(config: config)
        if let image = image {
            button.setImage(image, for: .normal)
        }
        if let title = title {
            button.setTitle(title, for: .normal)
        }
        return button
    }

    /// Create a label-style button with background
    public static func createLabelButton(title: String, backgroundColor: UIColor = .systemBlue, alignment: FlexContentAlignment = .center) -> FlexButton {
        var config = FlexButtonConfig.default
        config.position = .textOnly
        config.textFont = UIFont.systemFont(ofSize: 14, weight: .medium)
        config.textColor = .white
        config.backgroundColor = backgroundColor
        config.cornerRadius = 12
        config.contentAlignment = alignment
        config.contentInsets = UIEdgeInsets(top: 8, left: 16, bottom: 8, right: 16)
        config.animationType = .scale

        let button = FlexButton(config: config)
        button.setTitle(title, for: .normal)
        return button
    }
}

// MARK: - UIButton Compatibility

extension FlexButton {

    /// Set title color for state (UIButton compatibility)
    public func setTitleColor(_ color: UIColor?, for state: UIControl.State) {
        var newConfig = config
        if let color = color {
            if state == .normal {
                newConfig.textColor = color
            } else if state == .selected {
                newConfig.selectedTextColor = color
            }
        }
        config = newConfig
    }

    /// Get image for state (UIButton compatibility)
    public func image(for state: UIControl.State) -> UIImage? {
        return state == .normal ? normalImage : selectedImage
    }

    /// Get title for state (UIButton compatibility)
    public func title(for state: UIControl.State) -> String? {
        return state == .normal ? normalText : selectedText
    }

    /// Get title color for state (UIButton compatibility)
    public func titleColor(for state: UIControl.State) -> UIColor? {
        return state == .normal ? config.textColor : config.selectedTextColor
    }

    /// Update button content (UIButton compatibility)
    public func updateButton(image: UIImage? = nil, title: String? = nil) {
        if let image = image {
            setImage(image, for: .normal)
        }

        if let title = title {
            setTitle(title, for: .normal)
        }

        autoAdjustPosition()
    }

    /// Auto-adjust position based on content
    public func autoAdjustPosition() {
        let hasImage = normalImage != nil
        let hasTitle = normalText != nil && !normalText!.isEmpty

        var newConfig = config
        if hasImage && hasTitle {
            newConfig.position = .imageLeft
        } else if hasImage {
            newConfig.position = .imageOnly
        } else if hasTitle {
            newConfig.position = .textOnly
        }
        config = newConfig
    }
}

// MARK: - Color Adaptation

private struct AssociatedKeys {
    static var autoAdaptColor = "autoAdaptColor"
    static var originalImage = "originalImage"
    static var originalTextColor = "originalTextColor"
}

extension FlexButton {

    /// Whether to auto-adapt to background color
    public var autoAdaptColor: Bool {
        get {
            return objc_getAssociatedObject(self, &AssociatedKeys.autoAdaptColor) as? Bool ?? false
        }
        set {
            objc_setAssociatedObject(self, &AssociatedKeys.autoAdaptColor, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }

    private var originalImage: UIImage? {
        get {
            return objc_getAssociatedObject(self, &AssociatedKeys.originalImage) as? UIImage
        }
        set {
            objc_setAssociatedObject(self, &AssociatedKeys.originalImage, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }

    private var originalTextColor: UIColor? {
        get {
            return objc_getAssociatedObject(self, &AssociatedKeys.originalTextColor) as? UIColor
        }
        set {
            objc_setAssociatedObject(self, &AssociatedKeys.originalTextColor, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }

    /// Adapt colors based on background darkness
    public func adaptToBackgroundColor(isDark: Bool) {
        guard autoAdaptColor else { return }

        if originalTextColor == nil {
            originalTextColor = config.textColor
        }
        if originalImage == nil {
            originalImage = normalImage
        }

        let adaptedColor: UIColor = isDark ? .white : .black

        var newConfig = config
        newConfig.textColor = adaptedColor
        config = newConfig

        if let image = originalImage {
            let tintedImage = image.withRenderingMode(.alwaysTemplate)
            setImage(tintedImage, for: .normal)
            imageView.tintColor = adaptedColor
        }
    }

    /// Reset to original colors
    public func resetToOriginalColors() {
        if let originalColor = originalTextColor {
            var newConfig = config
            newConfig.textColor = originalColor
            config = newConfig
        }

        if let originalImg = originalImage {
            setImage(originalImg, for: .normal)
            imageView.tintColor = nil
        }
    }
}

// MARK: - Intrinsic Content Size

extension FlexButton {

    open override var intrinsicContentSize: CGSize {
        let imageSize = config.currentImageSize(isSelected: isSelected)
        let spacing = config.currentSpacing(isSelected: isSelected)
        let insets = config.currentContentInsets(isSelected: isSelected)
        let position = config.currentPosition(isSelected: isSelected)

        var textSize: CGSize = .zero
        if let text = isSelected ? (selectedText ?? normalText) : normalText, !text.isEmpty {
            let font = config.currentTextFont(isSelected: isSelected)
            let attributes: [NSAttributedString.Key: Any] = [.font: font]
            textSize = (text as NSString).size(withAttributes: attributes)
        }

        var contentWidth: CGFloat = 0
        var contentHeight: CGFloat = 0

        switch position {
        case .imageTop, .imageBottom:
            contentWidth = max(imageSize.width, textSize.width)
            contentHeight = imageSize.height + spacing + textSize.height
        case .imageLeft, .imageRight:
            contentWidth = imageSize.width + spacing + textSize.width
            contentHeight = max(imageSize.height, textSize.height)
        case .imageOnly:
            contentWidth = imageSize.width
            contentHeight = imageSize.height
        case .textOnly:
            contentWidth = textSize.width
            contentHeight = textSize.height
        }

        return CGSize(
            width: contentWidth + insets.left + insets.right,
            height: contentHeight + insets.top + insets.bottom
        )
    }
}
