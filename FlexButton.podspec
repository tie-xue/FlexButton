Pod::Spec.new do |s|
  s.name             = 'FlexButton'
  s.version          = '1.0.0'
  s.summary          = 'A flexible image-text button component with rich animations for iOS.'
  s.description      = <<-DESC
    FlexButton is a highly customizable button component for iOS that supports:

    - 6 layout modes: imageTop, imageBottom, imageLeft, imageRight, imageOnly, textOnly
    - 7 tap animations: scale, bounce, heartBeat, rotation, shake, pulse, none
    - Gradient backgrounds with 8 direction options
    - Full selected state support with independent styling
    - Content alignment options (center, left, right, corners, custom)
    - Circular image support with configurable borders
    - UIButton API compatibility
    - Zero third-party dependencies
  DESC
  s.homepage         = 'https://github.com/tie-xue/FlexButton'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'tie-xue' => 'hotbloodre@gmail.com' }
  s.source           = { :git => 'https://github.com/tie-xue/FlexButton.git', :tag => s.version.to_s }
  s.ios.deployment_target = '13.0'
  s.swift_version    = '5.0'
  s.source_files     = 'Sources/FlexButton/**/*'
  s.frameworks       = 'UIKit'
end
