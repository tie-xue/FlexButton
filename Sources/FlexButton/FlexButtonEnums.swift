//
//  FlexButtonEnums.swift
//  FlexButton
//
//  A flexible image-text button component for iOS
//

import UIKit

/// Image-text position layout
public enum FlexButtonPosition {
    /// Image on top, text on bottom
    case imageTop
    /// Image on bottom, text on top
    case imageBottom
    /// Image on left, text on right
    case imageLeft
    /// Image on right, text on left
    case imageRight
    /// Image only (no text)
    case imageOnly
    /// Text only (no image)
    case textOnly
}

/// Button tap animation type
public enum FlexButtonAnimationType {
    /// No animation
    case none
    /// Scale animation
    case scale
    /// Bounce animation with spring
    case bounce
    /// Heart beat animation (like social media likes)
    case heartBeat
    /// Rotation animation
    case rotation
    /// Shake animation
    case shake
    /// Pulse/fade animation
    case pulse
}

/// Animation target - which element should animate
public enum FlexButtonAnimationTarget {
    /// Animate the whole button
    case wholeButton
    /// Animate only the image
    case imageOnly
    /// Animate only the text
    case textOnly
}

/// Background style
public enum FlexButtonBackgroundStyle {
    /// Solid color background
    case color(UIColor)
    /// Gradient background with colors, direction and alpha
    case gradient(colors: [UIColor], direction: FlexGradientDirection, alpha: CGFloat = 1.0)
}

/// Gradient direction for backgrounds
public enum FlexGradientDirection {
    case topToBottom
    case bottomToTop
    case leftToRight
    case rightToLeft
    case topLeftToBottomRight
    case topRightToBottomLeft
    case bottomLeftToTopRight
    case bottomRightToTopLeft

    /// Get gradient start and end points
    public var gradientPoints: (start: CGPoint, end: CGPoint) {
        switch self {
        case .topToBottom:
            return (CGPoint(x: 0.5, y: 0), CGPoint(x: 0.5, y: 1))
        case .bottomToTop:
            return (CGPoint(x: 0.5, y: 1), CGPoint(x: 0.5, y: 0))
        case .leftToRight:
            return (CGPoint(x: 0, y: 0.5), CGPoint(x: 1, y: 0.5))
        case .rightToLeft:
            return (CGPoint(x: 1, y: 0.5), CGPoint(x: 0, y: 0.5))
        case .topLeftToBottomRight:
            return (CGPoint(x: 0, y: 0), CGPoint(x: 1, y: 1))
        case .topRightToBottomLeft:
            return (CGPoint(x: 1, y: 0), CGPoint(x: 0, y: 1))
        case .bottomLeftToTopRight:
            return (CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 0))
        case .bottomRightToTopLeft:
            return (CGPoint(x: 1, y: 1), CGPoint(x: 0, y: 0))
        }
    }
}

/// Content alignment within the button
public enum FlexContentAlignment {
    /// Center aligned (default)
    case center
    /// Left aligned with optional margin
    case left(CGFloat = 0)
    /// Right aligned with optional margin
    case right(CGFloat = 0)
    /// Top aligned with optional margin
    case top(CGFloat = 0)
    /// Bottom aligned with optional margin
    case bottom(CGFloat = 0)
    /// Top-left aligned with x and y margins
    case topLeft(x: CGFloat = 0, y: CGFloat = 0)
    /// Top-right aligned with x and y margins
    case topRight(x: CGFloat = 0, y: CGFloat = 0)
    /// Bottom-left aligned with x and y margins
    case bottomLeft(x: CGFloat = 0, y: CGFloat = 0)
    /// Bottom-right aligned with x and y margins
    case bottomRight(x: CGFloat = 0, y: CGFloat = 0)
    /// Custom offset from center
    case custom(x: CGFloat, y: CGFloat)
}
