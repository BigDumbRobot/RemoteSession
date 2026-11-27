// Copy the rendered Big Dumb Robot mark into this project's app and plug-in assets.
import Foundation

guard CommandLine.arguments.count == 3 else {
    FileHandle.standardError.write(Data("Usage: make_icons project-directory brand-master-directory\n".utf8))
    exit(1)
}
let project = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let brand = URL(fileURLWithPath: CommandLine.arguments[2], isDirectory: true)
let icons = project.appendingPathComponent("assets/icons", isDirectory: true)
let png = try Data(contentsOf: brand.appendingPathComponent("robot-1024.png"))
let icns = try Data(contentsOf: brand.appendingPathComponent("robot.icns"))

for name in ["app-icon.png", "plugin-icon.png"] {
    try png.write(to: icons.appendingPathComponent(name), options: .atomic)
}
try icns.write(to: icons.appendingPathComponent("robot.icns"), options: .atomic)
