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

    // Set initial adapted window size (e.g. 1200x800 centered on screen)
    if let screen = NSScreen.main {
      let screenRect = screen.visibleFrame
      let windowWidth: CGFloat = 1200
      let windowHeight: CGFloat = 800
      let originX = screenRect.origin.x + (screenRect.width - windowWidth) / 2
      let originY = screenRect.origin.y + (screenRect.height - windowHeight) / 2
      let customRect = NSRect(x: originX, y: originY, width: windowWidth, height: windowHeight)
      self.setFrame(customRect, display: true)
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
