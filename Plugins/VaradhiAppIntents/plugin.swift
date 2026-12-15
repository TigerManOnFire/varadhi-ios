// Runs varadhi-appintents from the VaradhiTools binary with the arguments as given. Generated; do not edit.
import Foundation
import PackagePlugin

@main
struct VaradhiAppIntents: CommandPlugin {
    func performCommand(context: PluginContext, arguments: [String]) async throws {
        let process = Process()
        process.executableURL = try context.tool(named: "varadhi-appintents").url
        process.arguments = arguments
        try process.run()
        process.waitUntilExit()
        if process.terminationStatus != 0 { throw Failed(status: process.terminationStatus) }
    }
}

struct Failed: Error, CustomStringConvertible {
    let status: Int32
    var description: String { "varadhi-appintents exited with status \(status)" }
}
