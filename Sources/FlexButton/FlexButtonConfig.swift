//
//  FlexButtonConfig.swift
//  FlexButton
//
//  Configuration struct for FlexButton
//

import UIKit

/// FlexButton configuration with full state support
public struct FlexButtonConfig {

    // MARK: - Basic Properties

    /// Image-text position layout
    public var position: FlexButtonPosition = .imageTop
    /// Spacing between image and text
    public var spacing: CGFloat = 0
    /// Image size
    public var imageSize: CGSize = CGSize(width: 24, height: 24)
    /// Image corner radius (nil = no corner radius)
    public var imageCornerRadius: CGFloat?
    /// Whether image should be circular (takes precedence over imageCornerRadius)
    public var isImageCircular: Bool = false
    /// Text font
    public var textFont: UIFont = UIFont.systemFont(ofSize: 14)
    /// Text color
    public var textColor: UIColor = .white
    /// Animation type on tap
    public var animationType: FlexButtonAnimationType = .none
    /// Animation target element
    public var animationTarget: FlexButtonAnimationTarget = .wholeButton
    /// Animation duration
    public var animationDuration: TimeInterval = 0.3
    /// Background style
    public var backgroundStyle: FlexButtonBackgroundStyle = .color(.clear)
    /// Background corner radius
    public var cornerRadius: CGFloat = 0
    /// Border width
    public var borderWidth: CGFloat = 0
    /// Border color
    public var borderColor: UIColor = .clear
    /// Content insets
    public var contentInsets: UIEdgeInsets = .zero
    /// Content alignment
    public var contentAlignment: FlexContentAlignment = .center
    /// Image offset from default position
    public var imageOffset: CGPoint = .zero
    /// Text offset from default position
    public var textOffset: CGPoint = .zero

    // MARK: - Circular Border Properties

    /// Show circular border around image
    public var showCircularBorder: Bool = false
    /// Circular border size
    public var circularBorderSize: CGFloat = 32
    /// Circular border width
    public var circularBorderWidth: CGFloat = 1.0
    /// Circular border color
    public var circularBorderColor: UIColor = UIColor(white: 0.239, alpha: 0.5)

    // MARK: - Selected State Properties

    /// Selected state position (optional, defaults to normal)
    public var selectedPosition: FlexButtonPosition?
    /// Selected state spacing (optional)
    public var selectedSpacing: CGFloat?
    /// Selected state image size (optional)
    public var selectedImageSize: CGSize?
    /// Selected state image corner radius (optional)
    public var selectedImageCornerRadius: CGFloat?
    /// Selected state circular image (optional)
    public var selectedIsImageCircular: Bool?
    /// Selected state text font (optional)
    public var selectedTextFont: UIFont?
    /// Selected state text color
    public var selectedTextColor: UIColor = .red
    /// Selected state background style (optional)
    public var selectedBackgroundStyle: FlexButtonBackgroundStyle?
    /// Selected state corner radius (optional)
    public var selectedCornerRadius: CGFloat?
    /// Selected state border width (optional)
    public var selectedBorderWidth: CGFloat?
    /// Selected state border color (optional)
    public var selectedBorderColor: UIColor?
    /// Selected state content insets (optional)
    public var selectedContentInsets: UIEdgeInsets?
    /// Selected state content alignment (optional)
    public var selectedContentAlignment: FlexContentAlignment?
    /// Selected state image offset (optional)
    public var selectedImageOffset: CGPoint?
    /// Selected state text offset (optional)
    public var selectedTextOffset: CGPoint?

    // MARK: - Selected Circular Border Properties

    /// Selected state show circular border (optional)
    public var selectedShowCircularBorder: Bool?
    /// Selected state circular border size (optional)
    public var selectedCircularBorderSize: CGFloat?
    /// Selected state circular border width (optional)
    public var selectedCircularBorderWidth: CGFloat?
    /// Selected state circular border color (optional)
    public var selectedCircularBorderColor: UIColor?

    // MARK: - Initialization

    public init() {}

    // MARK: - State Value Getters

    /// Get current position for state
    public func currentPosition(isSelected: Bool) -> FlexButtonPosition {
        return isSelected ? (selectedPosition ?? position) : position
    }

    /// Get current spacing for state
    public func currentSpacing(isSelected: Bool) -> CGFloat {
        return isSelected ? (selectedSpacing ?? spacing) : spacing
    }

    /// Get current image size for state
    public func currentImageSize(isSelected: Bool) -> CGSize {
        return isSelected ? (selectedImageSize ?? imageSize) : imageSize
    }

    /// Get current image corner radius for state
    public func currentImageCornerRadius(isSelected: Bool) -> CGFloat? {
        return isSelected ? (selectedImageCornerRadius ?? imageCornerRadius) : imageCornerRadius
    }

    /// Get current circular image flag for state
    public func currentIsImageCircular(isSelected: Bool) -> Bool {
        return isSelected ? (selectedIsImageCircular ?? isImageCircular) : isImageCircular
    }

    /// Get current text font for state
    public func currentTextFont(isSelected: Bool) -> UIFont {
        return isSelected ? (selectedTextFont ?? textFont) : textFont
    }

    /// Get current text color for state
    public func currentTextColor(isSelected: Bool) -> UIColor {
        return isSelected ? selectedTextColor : textColor
    }

    /// Get current background style for state
    public func currentBackgroundStyle(isSelected: Bool) -> FlexButtonBackgroundStyle {
        return isSelected ? (selectedBackgroundStyle ?? backgroundStyle) : backgroundStyle
    }

    /// Get current corner radius for state
    public func currentCornerRadius(isSelected: Bool) -> CGFloat {
        return isSelected ? (selectedCornerRadius ?? cornerRadius) : cornerRadius
    }

    /// Get current border width for state
    public func currentBorderWidth(isSelected: Bool) -> CGFloat {
        return isSelected ? (selectedBorderWidth ?? borderWidth) : borderWidth
    }

    /// Get current border color for state
    public func currentBorderColor(isSelected: Bool) -> UIColor {
        return isSelected ? (selectedBorderColor ?? borderColor) : borderColor
    }

    /// Get current content insets for state
    public func currentContentInsets(isSelected: Bool) -> UIEdgeInsets {
        return isSelected ? (selectedContentInsets ?? contentInsets) : contentInsets
    }

    /// Get current image offset for state
    public func currentImageOffset(isSelected: Bool) -> CGPoint {
        return isSelected ? (selectedImageOffset ?? imageOffset) : imageOffset
    }

    /// Get current text offset for state
    public func currentTextOffset(isSelected: Bool) -> CGPoint {
        return isSelected ? (selectedTextOffset ?? textOffset) : textOffset
    }

    /// Get current content alignment for state
    public func currentContentAlignment(isSelected: Bool) -> FlexContentAlignment {
        return isSelected ? (selectedContentAlignment ?? contentAlignment) : contentAlignment
    }

    /// Get current show circular border for state
    public func currentShowCircularBorder(isSelected: Bool) -> Bool {
        return isSelected ? (selectedShowCircularBorder ?? showCircularBorder) : showCircularBorder
    }

    /// Get current circular border size for state
    public func currentCircularBorderSize(isSelected: Bool) -> CGFloat {
        return isSelected ? (selectedCircularBorderSize ?? circularBorderSize) : circularBorderSize
    }

    /// Get current circular border width for state
    public func currentCircularBorderWidth(isSelected: Bool) -> CGFloat {
        return isSelected ? (selectedCircularBorderWidth ?? circularBorderWidth) : circularBorderWidth
    }

    /// Get current circular border color for state
    public func currentCircularBorderColor(isSelected: Bool) -> UIColor {
        return isSelected ? (selectedCircularBorderColor ?? circularBorderColor) : circularBorderColor
    }

    // MARK: - Backward Compatibility

    /// Background color (backward compatible, prefer backgroundStyle)
    public var backgroundColor: UIColor {
        get {
            switch backgroundStyle {
            case .color(let color):
                return color
            case .gradient:
                return .clear
            }
        }
        set {
            backgroundStyle = .color(newValue)
        }
    }

    /// Selected background color (backward compatible)
    public var selectedBackgroundColor: UIColor? {
        get {
            guard let style = selectedBackgroundStyle else { return nil }
            switch style {
            case .color(let color):
                return color
            case .gradient:
                return .clear
            }
        }
        set {
            if let color = newValue {
                selectedBackgroundStyle = .color(color)
            } else {
                selectedBackgroundStyle = nil
            }
        }
    }

    // MARK: - Convenience Offset Setters

    /// Set image offset
    public mutating func setImageOffset(x: CGFloat = 0, y: CGFloat = 0) {
        imageOffset = CGPoint(x: x, y: y)
    }

    /// Set text offset
    public mutating func setTextOffset(x: CGFloat = 0, y: CGFloat = 0) {
        textOffset = CGPoint(x: x, y: y)
    }

    // MARK: - Background Style Setters

    /// Set solid background color
    public mutating func setBackgroundColor(_ color: UIColor) {
        backgroundStyle = .color(color)
    }

    /// Set gradient background
    public mutating func setGradientBackground(colors: [UIColor], direction: FlexGradientDirection = .topToBottom, alpha: CGFloat = 1.0) {
        backgroundStyle = .gradient(colors: colors, direction: direction, alpha: alpha)
    }

    /// Set top-to-bottom gradient
    public mutating func setTopToBottomGradient(colors: [UIColor], alpha: CGFloat = 1.0) {
        backgroundStyle = .gradient(colors: colors, direction: .topToBottom, alpha: alpha)
    }

    /// Set left-to-right gradient
    public mutating func setLeftToRightGradient(colors: [UIColor], alpha: CGFloat = 1.0) {
        backgroundStyle = .gradient(colors: colors, direction: .leftToRight, alpha: alpha)
    }

    /// Set diagonal gradient
    public mutating func setDiagonalGradient(colors: [UIColor], fromTopLeft: Bool = true, alpha: CGFloat = 1.0) {
        let direction: FlexGradientDirection = fromTopLeft ? .topLeftToBottomRight : .topRightToBottomLeft
        backgroundStyle = .gradient(colors: colors, direction: direction, alpha: alpha)
    }

    // MARK: - Selected State Background Setters

    /// Set selected background color
    public mutating func setSelectedBackgroundColor(_ color: UIColor) {
        selectedBackgroundStyle = .color(color)
    }

    /// Set selected gradient background
    public mutating func setSelectedGradientBackground(colors: [UIColor], direction: FlexGradientDirection = .topToBottom, alpha: CGFloat = 1.0) {
        selectedBackgroundStyle = .gradient(colors: colors, direction: direction, alpha: alpha)
    }

    // MARK: - Image Corner Radius Setters

    /// Set image corner radius
    public mutating func setImageCornerRadius(_ radius: CGFloat) {
        imageCornerRadius = radius
        isImageCircular = false
    }

    /// Set image as circular
    public mutating func setImageCircular(_ circular: Bool = true) {
        isImageCircular = circular
        if circular {
            imageCornerRadius = nil
        }
    }

    // MARK: - Circular Border Setters

    /// Set circular border around image
    public mutating func setCircularBorder(show: Bool = true, size: CGFloat = 32, width: CGFloat = 1.0, color: UIColor = UIColor(white: 0.239, alpha: 0.5)) {
        showCircularBorder = show
        circularBorderSize = size
        circularBorderWidth = width
        circularBorderColor = color
    }

    /// Hide circular border
    public mutating func hideCircularBorder() {
        showCircularBorder = false
    }
}

// MARK: - Preset Configurations

extension FlexButtonConfig {

    /// Default configuration
    public static var `default`: FlexButtonConfig {
        return FlexButtonConfig()
    }

    /// Heart beat like animation (social media style)
    public static var heartBeatLike: FlexButtonConfig {
        var config = FlexButtonConfig()
        config.position = .imageOnly
        config.cornerRadius = 27.5
        config.setTopToBottomGradient(colors: [
            UIColor(red: 0.41, green: 0.41, blue: 0.41, alpha: 1),
            UIColor(red: 0.12, green: 0.11, blue: 0.21, alpha: 1)
        ], alpha: 0.6)
        config.imageSize = CGSize(width: 27, height: 26)
        config.contentInsets = .zero
        config.borderWidth = 1
        config.borderColor = UIColor(white: 0.3, alpha: 0.5)
        config.animationType = .heartBeat
        config.animationTarget = .imageOnly
        config.animationDuration = 0.6
        config.selectedTextColor = .systemRed
        return config
    }

    /// Shake animation (video app style)
    public static var shakeLike: FlexButtonConfig {
        var config = FlexButtonConfig()
        config.position = .imageTop
        config.spacing = 4
        config.imageSize = CGSize(width: 24, height: 24)
        config.textFont = UIFont.systemFont(ofSize: 12, weight: .medium)
        config.textColor = .white
        config.selectedTextColor = UIColor(red: 1.0, green: 0.2, blue: 0.4, alpha: 1.0)
        config.animationType = .shake
        config.animationTarget = .imageOnly
        config.animationDuration = 0.4
        config.selectedImageSize = CGSize(width: 28, height: 28)
        return config
    }

    /// Text bounce animation
    public static var textBounce: FlexButtonConfig {
        var config = FlexButtonConfig()
        config.position = .imageTop
        config.spacing = 6
        config.imageSize = CGSize(width: 20, height: 20)
        config.textFont = UIFont.systemFont(ofSize: 12, weight: .medium)
        config.textColor = .white
        config.selectedTextColor = .systemBlue
        config.animationType = .bounce
        config.animationTarget = .textOnly
        config.animationDuration = 0.4
        config.selectedTextFont = UIFont.systemFont(ofSize: 14, weight: .bold)
        return config
    }

    /// Image rotation animation
    public static var imageRotation: FlexButtonConfig {
        var config = FlexButtonConfig()
        config.position = .imageTop
        config.spacing = 6
        config.imageSize = CGSize(width: 24, height: 24)
        config.textFont = UIFont.systemFont(ofSize: 12, weight: .medium)
        config.textColor = .white
        config.selectedTextColor = .systemGreen
        config.animationType = .rotation
        config.animationTarget = .imageOnly
        config.animationDuration = 0.5
        return config
    }

    /// Circular image button
    public static func circularImage(size: CGSize = CGSize(width: 24, height: 24)) -> FlexButtonConfig {
        var config = FlexButtonConfig()
        config.imageSize = size
        config.isImageCircular = true
        return config
    }

    /// Rounded image button
    public static func roundedImage(size: CGSize = CGSize(width: 24, height: 24), cornerRadius: CGFloat = 8) -> FlexButtonConfig {
        var config = FlexButtonConfig()
        config.imageSize = size
        config.imageCornerRadius = cornerRadius
        return config
    }

    /// Avatar button (circular image + left aligned)
    public static func avatarButton(avatarSize: CGFloat = 32, spacing: CGFloat = 12, leftMargin: CGFloat = 0) -> FlexButtonConfig {
        var config = FlexButtonConfig()
        config.position = .imageLeft
        config.spacing = spacing
        config.imageSize = CGSize(width: avatarSize, height: avatarSize)
        config.isImageCircular = true
        config.contentAlignment = .left(leftMargin)
        config.animationType = .scale
        config.animationDuration = 0.2
        return config
    }

    /// Left aligned configuration
    public static func leftAligned(margin: CGFloat = 0) -> FlexButtonConfig {
        var config = FlexButtonConfig()
        config.contentAlignment = .left(margin)
        return config
    }

    /// Right aligned configuration
    public static func rightAligned(margin: CGFloat = 0) -> FlexButtonConfig {
        var config = FlexButtonConfig()
        config.contentAlignment = .right(margin)
        return config
    }
}
