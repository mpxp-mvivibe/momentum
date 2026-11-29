import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    
    // Ensure the Flutter view controller background is also clear for true transparency
    flutterViewController.backgroundColor = NSColor.clear
    
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    // Set initial window size to near-fullscreen (largest comfortable desktop window size based on visibleFrame)
    if let screen = NSScreen.main {
      self.setFrame(screen.visibleFrame, display: true)
    }

    // Make window native macOS style (translucent titlebar, full size content, transparent window background)
    self.titlebarAppearsTransparent = true
    self.titleVisibility = .hidden
    self.styleMask.insert(.fullSizeContentView)
    self.isMovableByWindowBackground = true
    
    // True macOS frosted glass / translucent background support
    self.backgroundColor = NSColor.clear
    self.isOpaque = false

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
