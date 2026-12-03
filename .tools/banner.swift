import AppKit
// swift banner.swift <out.png>
let W: CGFloat = 1600, H: CGFloat = 420
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(W*2), pixelsHigh: Int(H*2), bitsPerSample: 8, samplesPerPixel: 4,
                           hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
rep.size = NSSize(width: W, height: H)
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
func c(_ h: UInt32, _ a: CGFloat = 1) -> NSColor { NSColor(srgbRed: CGFloat((h>>16)&255)/255, green: CGFloat((h>>8)&255)/255, blue: CGFloat(h&255)/255, alpha: a) }
func blob(_ col: NSColor, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat) {
  NSGradient(colors: [col, col.withAlphaComponent(0)])!.draw(fromCenter: NSPoint(x: x, y: y), radius: 0, toCenter: NSPoint(x: x, y: y), radius: r, options: [])
}
let card = NSBezierPath(roundedRect: NSRect(x: 0, y: 0, width: W, height: H), xRadius: 28, yRadius: 28)
card.addClip()
NSGradient(colors: [c(0x0B1030), c(0x1A0F3D), c(0x0A2440)])!.draw(in: NSRect(x: 0, y: 0, width: W, height: H), angle: -20)
blob(c(0x7B3FF2, 0.85), 330, 330, 560)
blob(c(0xFF4FA0, 0.45), 820, 440, 380)
blob(c(0x1FC8F0, 0.7), 1350, 80, 520)
blob(c(0x3D5BFF, 0.5), 1150, 300, 360)

// neural network (right)
let layers: [[CGFloat]] = [[110, 210, 310], [70, 160, 250, 340], [110, 210, 310], [160, 260]]
let xs: [CGFloat] = [1060, 1190, 1320, 1450]
var pts: [[NSPoint]] = []
for (i, ys) in layers.enumerated() { pts.append(ys.map { NSPoint(x: xs[i], y: $0) }) }
for i in 0..<(pts.count-1) { for a in pts[i] { for b in pts[i+1] {
  let p = NSBezierPath(); p.move(to: a); p.line(to: b); p.lineWidth = 1.6
  NSColor.white.withAlphaComponent(0.16).setStroke(); p.stroke() } } }
// highlighted path
let path = [pts[0][1], pts[1][2], pts[2][1], pts[3][0]]
for k in 0..<(path.count-1) {
  let p = NSBezierPath(); p.move(to: path[k]); p.line(to: path[k+1]); p.lineWidth = 3.5; p.lineCapStyle = .round
  c(0x9FD8FF, 0.9).setStroke(); p.stroke() }
for layer in pts { for p in layer {
  blob(c(0x9FD8FF, 0.45), p.x, p.y, 26)
  let r: CGFloat = 13
  let o = NSBezierPath(ovalIn: NSRect(x: p.x-r, y: p.y-r, width: 2*r, height: 2*r))
  NSColor.white.withAlphaComponent(0.22).setFill(); o.fill()
  o.lineWidth = 2; NSColor.white.withAlphaComponent(0.85).setStroke(); o.stroke()
}}
for p in path { let o = NSBezierPath(ovalIn: NSRect(x: p.x-8, y: p.y-8, width: 16, height: 16)); c(0xE9F8FF).setFill(); o.fill() }

// text (left)
func text(_ s: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ w: NSFont.Weight, _ col: NSColor) {
  NSAttributedString(string: s, attributes: [.font: NSFont.systemFont(ofSize: size, weight: w), .foregroundColor: col]).draw(at: NSPoint(x: x, y: y))
}
text("Hi, I'm Aleksander 👋", 90, 235, 68, .bold, .white)
text("ML / LLM developer", 92, 168, 38, .semibold, c(0xBFE9FF))
text("🎓 Studying Machine Learning · LLM agents · AI products", 92, 118, 24, .regular, NSColor.white.withAlphaComponent(0.75))
// pill
let pill = NSBezierPath(roundedRect: NSRect(x: 92, y: 58, width: 330, height: 40), xRadius: 20, yRadius: 20)
NSColor.white.withAlphaComponent(0.14).setFill(); pill.fill()
pill.lineWidth = 1; NSColor.white.withAlphaComponent(0.35).setStroke(); pill.stroke()
text("💧  Building Polka for macOS", 112, 66, 19, .medium, .white)
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
