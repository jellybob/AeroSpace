public struct AdjustMaxWidthCmdArgs: CmdArgs {
    /*conforms*/ public var commonState: CmdArgsCommonState
    fileprivate init(rawArgs: StrArrSlice) { self.commonState = .init(rawArgs) }
    public static let parser: CmdParser<Self> = .init(
        kind: .adjustMaxWidth,
        allowInConfig: true,
        help: adjust_max_width_help_generated,
        flags: [
            "--workspace": workspaceSubArgParser(),
        ],
        posArgs: [
            newMandatoryPosArgParser(\.pixels, parsePixels, placeholder: "[+|-]<pixels>"),
        ],
    )

    public var pixels: Lateinit<AdjustMaxWidthCmdArgs.Pixels> = .uninitialized

    public enum Pixels: Equatable, Sendable {
        case set(Int)
        case add(Int)
        case subtract(Int)
    }
}

func parseAdjustMaxWidthCmdArgs(_ args: StrArrSlice) -> ParsedCmd<AdjustMaxWidthCmdArgs> {
    parseSpecificCmdArgs(AdjustMaxWidthCmdArgs(rawArgs: args), args)
}

private func parsePixels(i: PosArgParserInput) -> ParsedCliArgs<AdjustMaxWidthCmdArgs.Pixels> {
    let raw = i.arg
    let stripped = raw.removePrefix("+").removePrefix("-")
    guard let number = Int(stripped), number >= 0 else {
        return .fail("<pixels> must be a non-negative integer", advanceBy: 1)
    }
    return switch true {
        case raw.starts(with: "+"): .succ(.add(number), advanceBy: 1)
        case raw.starts(with: "-"): .succ(.subtract(number), advanceBy: 1)
        default: .succ(.set(number), advanceBy: 1)
    }
}
