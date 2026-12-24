public import IETF_RFC
public import IETF_RFC_9114

extension IETF.RFC {
    @frozen public enum `9204` {}
}

extension IETF.RFC.`9204` {

    public static var codes: [IETF.RFC.`9114`.Error.Code] {
        [.qpackDecompressionFailed, .qpackEncoderStream, .qpackDecoderStream]
    }

    public static func name(for code: IETF.RFC.`9114`.Error.Code) -> String? {
        switch code {
        case .qpackDecompressionFailed: "QPACK_DECOMPRESSION_FAILED"
        case .qpackEncoderStream: "QPACK_ENCODER_STREAM_ERROR"
        case .qpackDecoderStream: "QPACK_DECODER_STREAM_ERROR"
        default: nil
        }
    }
}
