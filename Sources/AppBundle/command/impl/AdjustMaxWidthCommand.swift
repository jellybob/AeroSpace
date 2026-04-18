import AppKit
import Common

struct AdjustMaxWidthCommand: Command {
    let args: AdjustMaxWidthCmdArgs
    /*conforms*/ let shouldResetClosedWindowsCache = false

    func run(_ env: CmdEnv, _ io: CmdIo) async throws -> BinaryExitCode {
        guard let target = args.resolveTargetOrReportError(env, io) else { return .fail }
        let workspace = target.workspace
        let monitor = workspace.workspaceMonitor

        let current = config.workspaceMaxWidth[workspace.name]?.getValue(for: monitor) ?? 0
        let newValue: Int = switch args.pixels.val {
            case .set(let n): n
            case .add(let n): current + n
            case .subtract(let n): max(0, current - n)
        }

        config.workspaceMaxWidth[workspace.name] = .constant(newValue)
        return .succ
    }
}
