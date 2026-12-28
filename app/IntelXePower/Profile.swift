import Foundation

enum PowerProfile: String, CaseIterable, Identifiable {
    case cool, balanced, performance
    var id: String { rawValue }
    var title: String {
        switch self {
        case .cool: return "Cool（办公省电）"
        case .balanced: return "Balanced（默认）"
        case .performance: return "Performance（性能）"
        }
    }
    var shortTitle: String {
        switch self {
        case .cool: return "Cool"
        case .balanced: return "Balanced"
        case .performance: return "Performance"
        }
    }
    var icon: String {
        switch self {
        case .cool: return "snowflake"
        case .balanced: return "bolt.fill"
        case .performance: return "flame.fill"
        }
    }
}

enum ProfileStore {
    static let path = "/Library/Application Support/IntelXePower/profile"
    static var current: PowerProfile {
        if let s = try? String(contentsOfFile: path, encoding: .utf8).trimmingCharacters(in: .whitespacesAndNewlines),
           let p = PowerProfile(rawValue: s) { return p }
        return .cool
    }
    static func set(_ p: PowerProfile) {
        let data = Data((p.rawValue + "\n").utf8)
        if let fh = FileHandle(forWritingAtPath: path) {
            fh.truncateFile(atOffset: 0)
            fh.write(data)
            fh.closeFile()
        } else {
            try? data.write(to: URL(fileURLWithPath: path))
        }
    }
}
