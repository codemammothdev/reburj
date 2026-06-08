import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()

    // Burj presents the 320 x 480 logical play area at 2x (640 x 960), fixed 2:3
    // aspect, non-resizable. The content size is set; the window grows to fit
    // its title bar.
    let contentSize = NSSize(width: 640, height: 960)
    self.contentViewController = flutterViewController
    self.setContentSize(contentSize)

    // Lock the window: no resizing, no zoom/fullscreen.
    self.styleMask.remove(.resizable)
    self.collectionBehavior.remove(.fullScreenPrimary)
    if let zoomButton = self.standardWindowButton(.zoomButton) {
      zoomButton.isEnabled = false
    }
    self.center()

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
