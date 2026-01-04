import XCTest
@testable import FlexButton

final class FlexButtonTests: XCTestCase {

    // MARK: - Configuration Tests

    func testDefaultConfiguration() {
        let config = FlexButtonConfig.default

        XCTAssertEqual(config.position, .imageTop)
        XCTAssertEqual(config.spacing, 0)
        XCTAssertEqual(config.imageSize, CGSize(width: 24, height: 24))
        XCTAssertEqual(config.cornerRadius, 0)
        XCTAssertEqual(config.animationType, .none)
        XCTAssertEqual(config.animationTarget, .wholeButton)
        XCTAssertFalse(config.isImageCircular)
        XCTAssertFalse(config.showCircularBorder)
    }

    func testHeartBeatLikeConfiguration() {
        let config = FlexButtonConfig.heartBeatLike

        XCTAssertEqual(config.position, .imageOnly)
        XCTAssertEqual(config.animationType, .heartBeat)
        XCTAssertEqual(config.animationTarget, .imageOnly)
        XCTAssertEqual(config.animationDuration, 0.6)
    }

    func testShakeLikeConfiguration() {
        let config = FlexButtonConfig.shakeLike

        XCTAssertEqual(config.position, .imageTop)
        XCTAssertEqual(config.animationType, .shake)
        XCTAssertEqual(config.animationTarget, .imageOnly)
        XCTAssertEqual(config.selectedImageSize, CGSize(width: 28, height: 28))
    }

    func testCircularImageConfiguration() {
        let config = FlexButtonConfig.circularImage(size: CGSize(width: 40, height: 40))

        XCTAssertEqual(config.imageSize, CGSize(width: 40, height: 40))
        XCTAssertTrue(config.isImageCircular)
    }

    func testRoundedImageConfiguration() {
        let config = FlexButtonConfig.roundedImage(
            size: CGSize(width: 50, height: 50),
            cornerRadius: 12
        )

        XCTAssertEqual(config.imageSize, CGSize(width: 50, height: 50))
        XCTAssertEqual(config.imageCornerRadius, 12)
    }

    func testAvatarButtonConfiguration() {
        let config = FlexButtonConfig.avatarButton(
            avatarSize: 48,
            spacing: 16,
            leftMargin: 10
        )

        XCTAssertEqual(config.position, .imageLeft)
        XCTAssertEqual(config.spacing, 16)
        XCTAssertEqual(config.imageSize, CGSize(width: 48, height: 48))
        XCTAssertTrue(config.isImageCircular)
        XCTAssertEqual(config.animationType, .scale)
    }

    // MARK: - State Value Tests

    func testCurrentPositionForState() {
        var config = FlexButtonConfig()
        config.position = .imageTop
        config.selectedPosition = .imageLeft

        XCTAssertEqual(config.currentPosition(isSelected: false), .imageTop)
        XCTAssertEqual(config.currentPosition(isSelected: true), .imageLeft)
    }

    func testCurrentSpacingForState() {
        var config = FlexButtonConfig()
        config.spacing = 8
        config.selectedSpacing = 12

        XCTAssertEqual(config.currentSpacing(isSelected: false), 8)
        XCTAssertEqual(config.currentSpacing(isSelected: true), 12)
    }

    func testCurrentImageSizeForState() {
        var config = FlexButtonConfig()
        config.imageSize = CGSize(width: 24, height: 24)
        config.selectedImageSize = CGSize(width: 32, height: 32)

        XCTAssertEqual(config.currentImageSize(isSelected: false), CGSize(width: 24, height: 24))
        XCTAssertEqual(config.currentImageSize(isSelected: true), CGSize(width: 32, height: 32))
    }

    func testCurrentTextColorForState() {
        var config = FlexButtonConfig()
        config.textColor = .white
        config.selectedTextColor = .red

        XCTAssertEqual(config.currentTextColor(isSelected: false), .white)
        XCTAssertEqual(config.currentTextColor(isSelected: true), .red)
    }

    func testFallbackToNormalStateWhenSelectedNotSet() {
        var config = FlexButtonConfig()
        config.spacing = 10
        // selectedSpacing not set

        XCTAssertEqual(config.currentSpacing(isSelected: false), 10)
        XCTAssertEqual(config.currentSpacing(isSelected: true), 10) // Falls back to normal
    }

    // MARK: - Background Style Tests

    func testSetBackgroundColor() {
        var config = FlexButtonConfig()
        config.setBackgroundColor(.blue)

        if case .color(let color) = config.backgroundStyle {
            XCTAssertEqual(color, .blue)
        } else {
            XCTFail("Expected color background style")
        }
    }

    func testSetGradientBackground() {
        var config = FlexButtonConfig()
        config.setGradientBackground(colors: [.red, .orange], direction: .leftToRight, alpha: 0.8)

        if case .gradient(let colors, let direction, let alpha) = config.backgroundStyle {
            XCTAssertEqual(colors.count, 2)
            XCTAssertEqual(direction, .leftToRight)
            XCTAssertEqual(alpha, 0.8)
        } else {
            XCTFail("Expected gradient background style")
        }
    }

    func testBackwardCompatibleBackgroundColor() {
        var config = FlexButtonConfig()
        config.backgroundColor = .green

        XCTAssertEqual(config.backgroundColor, .green)
    }

    // MARK: - Gradient Direction Tests

    func testGradientDirectionPoints() {
        let topToBottom = FlexGradientDirection.topToBottom.gradientPoints
        XCTAssertEqual(topToBottom.start, CGPoint(x: 0.5, y: 0))
        XCTAssertEqual(topToBottom.end, CGPoint(x: 0.5, y: 1))

        let leftToRight = FlexGradientDirection.leftToRight.gradientPoints
        XCTAssertEqual(leftToRight.start, CGPoint(x: 0, y: 0.5))
        XCTAssertEqual(leftToRight.end, CGPoint(x: 1, y: 0.5))

        let diagonal = FlexGradientDirection.topLeftToBottomRight.gradientPoints
        XCTAssertEqual(diagonal.start, CGPoint(x: 0, y: 0))
        XCTAssertEqual(diagonal.end, CGPoint(x: 1, y: 1))
    }

    // MARK: - Image Corner Radius Tests

    func testSetImageCircular() {
        var config = FlexButtonConfig()
        config.setImageCircular(true)

        XCTAssertTrue(config.isImageCircular)
        XCTAssertNil(config.imageCornerRadius)
    }

    func testSetImageCornerRadius() {
        var config = FlexButtonConfig()
        config.setImageCornerRadius(8)

        XCTAssertEqual(config.imageCornerRadius, 8)
        XCTAssertFalse(config.isImageCircular)
    }

    // MARK: - Circular Border Tests

    func testSetCircularBorder() {
        var config = FlexButtonConfig()
        config.setCircularBorder(show: true, size: 40, width: 2, color: .white)

        XCTAssertTrue(config.showCircularBorder)
        XCTAssertEqual(config.circularBorderSize, 40)
        XCTAssertEqual(config.circularBorderWidth, 2)
        XCTAssertEqual(config.circularBorderColor, .white)
    }

    func testHideCircularBorder() {
        var config = FlexButtonConfig()
        config.showCircularBorder = true
        config.hideCircularBorder()

        XCTAssertFalse(config.showCircularBorder)
    }

    // MARK: - Offset Tests

    func testSetImageOffset() {
        var config = FlexButtonConfig()
        config.setImageOffset(x: 5, y: -3)

        XCTAssertEqual(config.imageOffset, CGPoint(x: 5, y: -3))
    }

    func testSetTextOffset() {
        var config = FlexButtonConfig()
        config.setTextOffset(x: -2, y: 4)

        XCTAssertEqual(config.textOffset, CGPoint(x: -2, y: 4))
    }

    // MARK: - FlexButton Tests

    func testButtonInitialization() {
        let button = FlexButton()

        XCTAssertNotNil(button.imageView)
        XCTAssertNotNil(button.textLabel)
        XCTAssertFalse(button.isSelected)
        XCTAssertTrue(button.isEnabled)
    }

    func testButtonWithConfig() {
        var config = FlexButtonConfig()
        config.position = .imageLeft
        config.spacing = 10

        let button = FlexButton(config: config)

        XCTAssertEqual(button.config.position, .imageLeft)
        XCTAssertEqual(button.config.spacing, 10)
    }

    func testSetImage() {
        let button = FlexButton()
        let image = UIImage(systemName: "star")

        button.setImage(image, for: .normal)
        XCTAssertEqual(button.normalImage, image)

        let selectedImage = UIImage(systemName: "star.fill")
        button.setImage(selectedImage, for: .selected)
        XCTAssertEqual(button.selectedImage, selectedImage)
    }

    func testSetTitle() {
        let button = FlexButton()

        button.setTitle("Normal", for: .normal)
        XCTAssertEqual(button.normalText, "Normal")

        button.setTitle("Selected", for: .selected)
        XCTAssertEqual(button.selectedText, "Selected")
    }

    func testToggleSelected() {
        let button = FlexButton()
        XCTAssertFalse(button.isSelected)

        button.toggleSelected()
        XCTAssertTrue(button.isSelected)

        button.toggleSelected()
        XCTAssertFalse(button.isSelected)
    }

    func testSetSelected() {
        let button = FlexButton()

        button.setSelected(true, animated: false)
        XCTAssertTrue(button.isSelected)

        button.setSelected(false, animated: false)
        XCTAssertFalse(button.isSelected)
    }

    func testIsEnabled() {
        let button = FlexButton()
        XCTAssertTrue(button.isEnabled)

        button.isEnabled = false
        XCTAssertFalse(button.isEnabled)
        XCTAssertEqual(button.alpha, 0.5)

        button.isEnabled = true
        XCTAssertTrue(button.isEnabled)
        XCTAssertEqual(button.alpha, 1.0)
    }

    func testOnTappedCallback() {
        let button = FlexButton()
        var tapped = false

        button.onTapped = {
            tapped = true
        }

        // Simulate tap (call the internal method via selector)
        button.perform(Selector(("handleTap")))

        XCTAssertTrue(tapped)
    }

    func testOnStateChangedCallback() {
        let button = FlexButton()
        var receivedState: Bool?

        button.onStateChanged = { isSelected in
            receivedState = isSelected
        }

        button.toggleSelected()
        XCTAssertEqual(receivedState, true)

        button.toggleSelected()
        XCTAssertEqual(receivedState, false)
    }

    // MARK: - UIButton Compatibility Tests

    func testSetTitleColor() {
        let button = FlexButton()

        button.setTitleColor(.blue, for: .normal)
        XCTAssertEqual(button.config.textColor, .blue)

        button.setTitleColor(.red, for: .selected)
        XCTAssertEqual(button.config.selectedTextColor, .red)
    }

    func testGetImage() {
        let button = FlexButton()
        let image = UIImage(systemName: "gear")

        button.setImage(image, for: .normal)
        XCTAssertEqual(button.image(for: .normal), image)
    }

    func testGetTitle() {
        let button = FlexButton()

        button.setTitle("Test", for: .normal)
        XCTAssertEqual(button.title(for: .normal), "Test")
    }

    func testGetTitleColor() {
        let button = FlexButton()
        button.config.textColor = .green

        XCTAssertEqual(button.titleColor(for: .normal), .green)
    }

    func testAutoAdjustPosition() {
        let button = FlexButton()

        // Image only
        button.setImage(UIImage(systemName: "star"), for: .normal)
        button.autoAdjustPosition()
        XCTAssertEqual(button.config.position, .imageOnly)

        // Image and text
        button.setTitle("Label", for: .normal)
        button.autoAdjustPosition()
        XCTAssertEqual(button.config.position, .imageLeft)

        // Text only
        button.normalImage = nil
        button.autoAdjustPosition()
        XCTAssertEqual(button.config.position, .textOnly)
    }

    // MARK: - Factory Method Tests

    func testCreatePlayButton() {
        let button = FlexButton.createPlayButton()

        XCTAssertEqual(button.config.position, .imageTop)
        XCTAssertEqual(button.config.animationType, .bounce)
        XCTAssertEqual(button.normalText, "Play")
    }

    func testCreateBackButton() {
        let button = FlexButton.createBackButton()

        XCTAssertEqual(button.config.position, .imageLeft)
        XCTAssertEqual(button.config.animationType, .scale)
        XCTAssertEqual(button.normalText, "Back")
    }

    func testCreateLeftAlignedButton() {
        let button = FlexButton.createLeftAlignedButton(title: "Left", margin: 16)

        if case .left(let margin) = button.config.contentAlignment {
            XCTAssertEqual(margin, 16)
        } else {
            XCTFail("Expected left alignment")
        }
    }

    func testCreateCircularImageButton() {
        let button = FlexButton.createCircularImageButton(size: 50)

        XCTAssertEqual(button.config.position, .imageOnly)
        XCTAssertTrue(button.config.isImageCircular)
        XCTAssertEqual(button.config.imageSize, CGSize(width: 50, height: 50))
    }

    func testCreateToolbarButton() {
        let button = FlexButton.createToolbarButton(title: "Settings")

        XCTAssertEqual(button.config.position, .imageTop)
        XCTAssertEqual(button.normalText, "Settings")
    }

    func testCreateLabelButton() {
        let button = FlexButton.createLabelButton(title: "Label", backgroundColor: .red)

        XCTAssertEqual(button.config.position, .textOnly)
        XCTAssertEqual(button.normalText, "Label")
    }

    // MARK: - Color Adaptation Tests

    func testAutoAdaptColor() {
        let button = FlexButton()
        XCTAssertFalse(button.autoAdaptColor)

        button.autoAdaptColor = true
        XCTAssertTrue(button.autoAdaptColor)
    }
}
