import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()

    // Burj presents the 320 x 480 logical play area at 2x (640 x 960) by
    // default. The window is freely resizable; the Flutter layer letterboxes the
    // play area with black bars and never stretches it non-uniformly, so the
    // window itself can take any size/aspect.
    let contentSize = NSSize(width: 640, height: 960)
    self.contentViewController = flutterViewController
    self.setContentSize(contentSize)

    // Allow resizing; keep a minimum so the play area stays usable.
    self.styleMask.insert(.resizable)
    self.contentMinSize = NSSize(width: 320, height: 480)
    self.center()

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
