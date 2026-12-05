import Vision
import AppKit

let path = CommandLine.arguments[1]
guard let img = NSImage(contentsOfFile: path),
      let tiff = img.tiffRepresentation,
      let ci = CIImage(data: tiff) else { fatalError("bad image") }
let req = VNRecognizeTextRequest()
req.recognitionLanguages = ["ja-JP", "en-US"]
req.recognitionLevel = .accurate
req.usesLanguageCorrection = true
let handler = VNImageRequestHandler(ciImage: ci)
try handler.perform([req])
for obs in req.results ?? [] {
    guard let s = obs.topCandidates(1).first else { continue }
    let b = obs.boundingBox
    print(String(format: "%.3f %.3f %.3f %.3f\t%@", b.origin.x, b.origin.y, b.size.width, b.size.height, s.string))
}
