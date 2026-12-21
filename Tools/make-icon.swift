import AppKit

let size = 1024
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)

let body = NSRect(x: 100, y: 100, width: 824, height: 824)
let shape = NSBezierPath(roundedRect: body, xRadius: 185, yRadius: 185)
NSGradient(colors: [NSColor(red: 0.03, green: 0.24, blue: 0.22, alpha: 1), NSColor(red: 0.02, green: 0.10, blue: 0.16, alpha: 1)])!.draw(in: shape, angle: -60)

let gold = NSColor(red: 0.95, green: 0.78, blue: 0.40, alpha: 1)
let moon = NSBezierPath()
moon.windingRule = .evenOdd
moon.appendOval(in: NSRect(x: 292, y: 292, width: 440, height: 440))
moon.appendOval(in: NSRect(x: 392, y: 332, width: 400, height: 400))
gold.setFill()
NSGraphicsContext.current!.saveGraphicsState()
shape.addClip()
let crescent = NSBezierPath()
crescent.appendOval(in: NSRect(x: 292, y: 292, width: 440, height: 440))
crescent.addClip()
moon.fill()
NSGraphicsContext.current!.restoreGraphicsState()

let star = NSBezierPath()
let center = NSPoint(x: 668, y: 640)
for i in 0..<10 {
    let angle = Double.pi / 2 + Double(i) * Double.pi / 5
    let r = i % 2 == 0 ? 62.0 : 26.0
    let p = NSPoint(x: center.x + CGFloat(cos(angle) * r), y: center.y + CGFloat(sin(angle) * r))
    i == 0 ? star.move(to: p) : star.line(to: p)
}
star.close()
gold.setFill()
star.fill()
NSGraphicsContext.restoreGraphicsState()

let out = CommandLine.arguments[1]
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: out))
