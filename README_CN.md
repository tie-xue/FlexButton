# FlexButton

[English](README.md) | [中文](README_CN.md)

灵活的图文按钮组件，支持丰富的动画效果。

## 功能特性

- **6 种布局模式**：imageTop、imageBottom、imageLeft、imageRight、imageOnly、textOnly
- **7 种点击动画**：scale、bounce、heartBeat、rotation、shake、pulse、none
- **渐变背景**：8 个方向选项，支持透明度控制
- **选中状态**：完整独立的选中状态样式
- **内容对齐**：10 种对齐选项，包括角落和自定义偏移
- **圆形图片**：可配置的图片圆角，支持圆形边框
- **UIButton API 兼容**：熟悉的 setImage/setTitle 方法
- **零依赖**：仅使用 UIKit

## 系统要求

- iOS 13.0+
- Swift 5.0+

## 安装

### Swift Package Manager

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/FlexButton.git", from: "1.0.0")
]
```

### CocoaPods

```ruby
pod 'FlexButton', '~> 1.0'
```

## 使用方法

### 基本按钮

```swift
import FlexButton

// 使用默认配置创建
let button = FlexButton()
button.setImage(UIImage(systemName: "heart.fill"), for: .normal)
button.setTitle("喜欢", for: .normal)
button.onTapped = {
    print("按钮点击!")
}
```

### 自定义配置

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
button.setTitle("收藏", for: .normal)
```

### 布局模式

```swift
// 图片在上，文字在下（默认）
config.position = .imageTop

// 图片在左，文字在右
config.position = .imageLeft

// 仅图片
config.position = .imageOnly

// 仅文字
config.position = .textOnly
```

### 动画效果

```swift
// 缩放动画
config.animationType = .scale
config.animationDuration = 0.2

// 心跳效果（社交媒体点赞风格）
config.animationType = .heartBeat
config.animationTarget = .imageOnly

// 抖动动画
config.animationType = .shake

// 弹性弹跳
config.animationType = .bounce
```

### 渐变背景

```swift
// 从上到下渐变
config.setTopToBottomGradient(colors: [.red, .orange])

// 自定义方向和透明度
config.setGradientBackground(
    colors: [.purple, .blue],
    direction: .topLeftToBottomRight,
    alpha: 0.8
)
```

### 选中状态

```swift
// 配置选中状态样式
config.selectedTextColor = .systemRed
config.selectedBackgroundColor = .systemGray
config.selectedImageSize = CGSize(width: 28, height: 28)

// 设置选中状态图片
button.setImage(UIImage(systemName: "heart"), for: .normal)
button.setImage(UIImage(systemName: "heart.fill"), for: .selected)

// 切换选中
button.toggleSelected()
```

### 内容对齐

```swift
// 居中对齐（默认）
config.contentAlignment = .center

// 左对齐带边距
config.contentAlignment = .left(16)

// 左上角
config.contentAlignment = .topLeft(x: 8, y: 8)

// 从中心自定义偏移
config.contentAlignment = .custom(x: 10, y: -5)
```

### 圆形图片

```swift
// 圆形头像
config.isImageCircular = true
config.imageSize = CGSize(width: 40, height: 40)

// 圆角
config.imageCornerRadius = 8

// 带圆形边框
config.setCircularBorder(show: true, size: 44, width: 2, color: .white)
```

### 预设配置

```swift
// 心跳点赞动画（社交媒体风格）
let likeButton = FlexButton(config: .heartBeatLike)

// 抖动动画
let shakeButton = FlexButton(config: .shakeLike)

// 头像按钮（圆形图片 + 左对齐）
let avatarConfig = FlexButtonConfig.avatarButton(avatarSize: 32)

// 圆形图片按钮
let circularConfig = FlexButtonConfig.circularImage(size: CGSize(width: 40, height: 40))
```

### 工厂方法

```swift
// 创建播放按钮
let playButton = FlexButton.createPlayButton()

// 创建返回按钮
let backButton = FlexButton.createBackButton()

// 创建头像按钮
let avatarButton = FlexButton.createAvatarButton(avatarSize: 32)

// 创建工具栏按钮
let toolbarButton = FlexButton.createToolbarButton(
    image: UIImage(systemName: "gear"),
    title: "设置"
)
```

### 振动反馈集成

```swift
// 设置振动反馈处理器
button.hapticFeedbackHandler = {
    // 集成你的振动反馈系统
    let generator = UIImpactFeedbackGenerator(style: .medium)
    generator.impactOccurred()
}
```

### UIButton 兼容性

```swift
// 熟悉的 UIButton 风格 API
button.setImage(image, for: .normal)
button.setTitle("标题", for: .normal)
button.setTitleColor(.blue, for: .normal)

// 获取当前值
let currentImage = button.image(for: .normal)
let currentTitle = button.title(for: .normal)
```

## 配置选项

### FlexButtonConfig

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `position` | `FlexButtonPosition` | `.imageTop` | 图文布局 |
| `spacing` | `CGFloat` | `0` | 图片与文字间距 |
| `imageSize` | `CGSize` | `24x24` | 图片尺寸 |
| `textFont` | `UIFont` | 系统 14 | 文字字体 |
| `textColor` | `UIColor` | `.white` | 正常文字颜色 |
| `animationType` | `FlexButtonAnimationType` | `.none` | 点击动画 |
| `animationTarget` | `FlexButtonAnimationTarget` | `.wholeButton` | 动画目标 |
| `animationDuration` | `TimeInterval` | `0.3` | 动画时长 |
| `backgroundStyle` | `FlexButtonBackgroundStyle` | `.color(.clear)` | 背景 |
| `cornerRadius` | `CGFloat` | `0` | 按钮圆角 |
| `contentAlignment` | `FlexContentAlignment` | `.center` | 内容位置 |
| `isImageCircular` | `Bool` | `false` | 使图片圆形 |

### 动画类型

| 类型 | 说明 |
|------|------|
| `.none` | 无动画 |
| `.scale` | 缩小后恢复 |
| `.bounce` | 弹性弹跳效果 |
| `.heartBeat` | 多阶段心跳 |
| `.rotation` | 180° 旋转 |
| `.shake` | 带缩放的抖动 |
| `.pulse` | 淡入淡出 |

### 位置模式

| 模式 | 说明 |
|------|------|
| `.imageTop` | 图片在文字上方 |
| `.imageBottom` | 图片在文字下方 |
| `.imageLeft` | 图片在文字左侧 |
| `.imageRight` | 图片在文字右侧 |
| `.imageOnly` | 仅图片，隐藏文字 |
| `.textOnly` | 仅文字，隐藏图片 |

## 线程安全

所有 FlexButton 操作使用 UIKit，应从主线程调用。

## 许可证

MIT License - 详见 [LICENSE](LICENSE)
