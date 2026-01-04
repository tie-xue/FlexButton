# FlexButton

[English](README.md) | [中文](README_CN.md)

A flexible image-text button component with rich animations for iOS.

## Features

- **6 Layout Modes**: imageTop, imageBottom, imageLeft, imageRight, imageOnly, textOnly
- **7 Tap Animations**: scale, bounce, heartBeat, rotation, shake, pulse, none
- **Gradient Backgrounds**: 8 direction options with alpha control
- **Selected State**: Full independent styling for selected state
- **Content Alignment**: 10 alignment options including corners and custom offset
- **Circular Images**: Configurable image corners with circular border support
- **UIButton API Compatibility**: Familiar setImage/setTitle methods
- **Zero Dependencies**: Uses only UIKit

## Requirements

- iOS 13.0+
- Swift 5.0+

## Installation

### Swift Package Manager

Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/FlexButton.git", from: "1.0.0")
]
```

### CocoaPods

Add the following to your `Podfile`:

```ruby
pod 'FlexButton', '~> 1.0'
```

## Usage

### Basic Button

```swift
import FlexButton

// Create with default config
let button = FlexButton()
button.setImage(UIImage(systemName: "heart.fill"), for: .normal)
button.setTitle("Like", for: .normal)
button.onTapped = {
    print("Button tapped!")
}
```

### Custom Configuration

```swift
var config = FlexButtonConfig()
config.position = .imageLeft
config.spacing = 8
config.imageSize = CGSize(width: 20, height: 20)
config.textFont = .systemFont(ofSize: 14, weight: .medium)
config.textColor = .white
config.backgroundColor = .systemBlue
config.cornerRadius = 12
config.animationType = .scale
config.animationDuration = 0.2

let button = FlexButton(config: config)
button.setImage(UIImage(systemName: "star.fill"), for: .normal)
button.setTitle("Favorite", for: .normal)
```

### Layout Modes

```swift
// Image on top, text on bottom (default)
config.position = .imageTop

// Image on left, text on right
config.position = .imageLeft

// Image only
config.position = .imageOnly

// Text only
config.position = .textOnly
```

### Animations

```swift
// Scale animation
config.animationType = .scale
config.animationDuration = 0.2

// Heart beat (social media like style)
config.animationType = .heartBeat
config.animationTarget = .imageOnly

// Shake animation
config.animationType = .shake

// Bounce with spring
config.animationType = .bounce
```

### Gradient Background

```swift
// Top to bottom gradient
config.setTopToBottomGradient(colors: [.red, .orange])

// Custom direction with alpha
config.setGradientBackground(
    colors: [.purple, .blue],
    direction: .topLeftToBottomRight,
    alpha: 0.8
)
```

### Selected State

```swift
// Configure selected state styling
config.selectedTextColor = .systemRed
config.selectedBackgroundColor = .systemGray
config.selectedImageSize = CGSize(width: 28, height: 28)

// Set selected state images
button.setImage(UIImage(systemName: "heart"), for: .normal)
button.setImage(UIImage(systemName: "heart.fill"), for: .selected)

// Toggle selection
button.toggleSelected()
```

### Content Alignment

```swift
// Center aligned (default)
config.contentAlignment = .center

// Left aligned with margin
config.contentAlignment = .left(16)

// Top-left corner
config.contentAlignment = .topLeft(x: 8, y: 8)

// Custom offset from center
config.contentAlignment = .custom(x: 10, y: -5)
```

### Circular Image

```swift
// Circular avatar
config.isImageCircular = true
config.imageSize = CGSize(width: 40, height: 40)

// Rounded corners
config.imageCornerRadius = 8

// With circular border
config.setCircularBorder(show: true, size: 44, width: 2, color: .white)
```

### Preset Configurations

```swift
// Heart beat like animation (social media style)
let likeButton = FlexButton(config: .heartBeatLike)

// Shake animation
let shakeButton = FlexButton(config: .shakeLike)

// Avatar button (circular image + left aligned)
let avatarConfig = FlexButtonConfig.avatarButton(avatarSize: 32)

// Circular image button
let circularConfig = FlexButtonConfig.circularImage(size: CGSize(width: 40, height: 40))
```

### Factory Methods

```swift
// Create play button
let playButton = FlexButton.createPlayButton()

// Create back button
let backButton = FlexButton.createBackButton()

// Create avatar button
let avatarButton = FlexButton.createAvatarButton(avatarSize: 32)

// Create toolbar button
let toolbarButton = FlexButton.createToolbarButton(
    image: UIImage(systemName: "gear"),
    title: "Settings"
)
```

### Haptic Feedback Integration

```swift
// Set haptic feedback handler
button.hapticFeedbackHandler = {
    // Integrate with your haptic feedback system
    let generator = UIImpactFeedbackGenerator(style: .medium)
    generator.impactOccurred()
}
```

### UIButton Compatibility

```swift
// Familiar UIButton-like API
button.setImage(image, for: .normal)
button.setTitle("Title", for: .normal)
button.setTitleColor(.blue, for: .normal)

// Get current values
let currentImage = button.image(for: .normal)
let currentTitle = button.title(for: .normal)
```

## Configuration Options

### FlexButtonConfig

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `position` | `FlexButtonPosition` | `.imageTop` | Image-text layout |
| `spacing` | `CGFloat` | `0` | Space between image and text |
| `imageSize` | `CGSize` | `24x24` | Image dimensions |
| `textFont` | `UIFont` | System 14 | Text font |
| `textColor` | `UIColor` | `.white` | Normal text color |
| `animationType` | `FlexButtonAnimationType` | `.none` | Tap animation |
| `animationTarget` | `FlexButtonAnimationTarget` | `.wholeButton` | What animates |
| `animationDuration` | `TimeInterval` | `0.3` | Animation duration |
| `backgroundStyle` | `FlexButtonBackgroundStyle` | `.color(.clear)` | Background |
| `cornerRadius` | `CGFloat` | `0` | Button corner radius |
| `contentAlignment` | `FlexContentAlignment` | `.center` | Content position |
| `isImageCircular` | `Bool` | `false` | Make image circular |

### Animation Types

| Type | Description |
|------|-------------|
| `.none` | No animation |
| `.scale` | Scale down and back |
| `.bounce` | Spring bounce effect |
| `.heartBeat` | Multi-stage heart beat |
| `.rotation` | 180° rotation |
| `.shake` | Shake with scale |
| `.pulse` | Fade in/out |

### Position Modes

| Mode | Description |
|------|-------------|
| `.imageTop` | Image above text |
| `.imageBottom` | Image below text |
| `.imageLeft` | Image left of text |
| `.imageRight` | Image right of text |
| `.imageOnly` | Image only, text hidden |
| `.textOnly` | Text only, image hidden |

## Thread Safety

All FlexButton operations use UIKit and should be called from the main thread.

## License

FlexButton is available under the MIT license. See the LICENSE file for more info.
