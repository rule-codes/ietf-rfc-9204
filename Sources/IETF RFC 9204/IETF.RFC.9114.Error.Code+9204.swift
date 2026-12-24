public import IETF_RFC
public import IETF_RFC_9114

extension IETF.RFC.`9114`.Error.Code {

    public static var qpackDecompressionFailed: Self { Self(rawValue: 0x0200) }

    public static var qpackEncoderStream: Self { Self(rawValue: 0x0201) }

    public static var qpackDecoderStream: Self { Self(rawValue: 0x0202) }
}
