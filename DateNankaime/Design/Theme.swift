import SwiftUI

// デザインルールの tokens.json と themes.md を起こしたもの。
// 色は必ず Palette 経由で使う。画面や部品に色を直書きしない（テーマ切り替えのため）。

/// 1テーマ分の色。8つのトークンだけで画面を組む。
struct Palette: Equatable {
    /// 画面の背景
    let ground: Color
    /// 地より一段手前の面（シート、入力欄、シェア画像の台紙）
    let paper: Color
    /// 本文、見出し、表の値、「回」「回目」
    let ink: Color
    /// 日付、キャプション、選んでいないタブ、停止中の回数
    let inkSub: Color
    /// 1ptの罫線だけ。文字には使わない
    let line: Color
    /// 写真がまだない枠の面
    let photoBlank: Color
    /// 唯一のアクセント。回数の数字と主要ボタンの面だけ
    let coral: Color
    /// 主要ボタン（coral の面）の上の文字
    let onCoral: Color

    init(ground: UInt32, paper: UInt32, ink: UInt32, inkSub: UInt32,
         line: UInt32, photoBlank: UInt32, coral: UInt32, onCoral: UInt32) {
        self.ground = Color(hex: ground)
        self.paper = Color(hex: paper)
        self.ink = Color(hex: ink)
        self.inkSub = Color(hex: inkSub)
        self.line = Color(hex: line)
        self.photoBlank = Color(hex: photoBlank)
        self.coral = Color(hex: coral)
        self.onCoral = Color(hex: onCoral)
    }
}

extension Palette {
    // 標準「生成り」（無料）
    static let kinariLight = Palette(ground: 0xF5F0E6, paper: 0xFFFDF8, ink: 0x2B2927, inkSub: 0x625E59,
                                     line: 0xDDD6C9, photoBlank: 0xD8CDBD, coral: 0xD1432B, onCoral: 0xFFFDF8)
    static let kinariDark = Palette(ground: 0x1E1A17, paper: 0x29241F, ink: 0xEDE6DA, inkSub: 0xA89F93,
                                    line: 0x3A342E, photoBlank: 0x3B332C, coral: 0xEE6A4E, onCoral: 0x1E1A17)

    // 課金テーマ10種
    static let sakura = Palette(ground: 0xF8ECEA, paper: 0xFFF8F6, ink: 0x3A2A2C, inkSub: 0x6E5A5C,
                                line: 0xE8D4D2, photoBlank: 0xE5C9C8, coral: 0xA8324A, onCoral: 0xFFF8F6)
    static let fuji = Palette(ground: 0xF1EDF5, paper: 0xFBF9FD, ink: 0x2B2633, inkSub: 0x5F5969,
                              line: 0xDDD6E4, photoBlank: 0xCFC5DA, coral: 0x6B3FA0, onCoral: 0xFBF9FD)
    static let ai = Palette(ground: 0xEEF0F2, paper: 0xFAFBFC, ink: 0x1F2A3A, inkSub: 0x56606E,
                            line: 0xD5DAE0, photoBlank: 0xC5CDD6, coral: 0x23508F, onCoral: 0xFAFBFC)
    static let umi = Palette(ground: 0xE8F1F0, paper: 0xF6FBFA, ink: 0x1E2E2E, inkSub: 0x536464,
                             line: 0xCFDDDB, photoBlank: 0xBDD0CE, coral: 0x0F6E6E, onCoral: 0xF6FBFA)
    static let wakaba = Palette(ground: 0xF0F2E6, paper: 0xFBFCF4, ink: 0x2A2E22, inkSub: 0x5C6152,
                                line: 0xD9DDC8, photoBlank: 0xC9D0B4, coral: 0x2F6B3F, onCoral: 0xFBFCF4)
    static let lemon = Palette(ground: 0xF8F3DC, paper: 0xFFFCEC, ink: 0x2E2A1C, inkSub: 0x63604C,
                               line: 0xE4DCB8, photoBlank: 0xDDD3A4, coral: 0xB4500F, onCoral: 0xFFFCEC)
    static let coffee = Palette(ground: 0xEFE6DA, paper: 0xF9F3EA, ink: 0x33261C, inkSub: 0x66574A,
                                line: 0xDBCDBB, photoBlank: 0xCDB9A2, coral: 0x9C3D1F, onCoral: 0xF9F3EA)
    static let sumi = Palette(ground: 0xF2F2F0, paper: 0xFCFCFA, ink: 0x1C1C1C, inkSub: 0x5C5C5A,
                              line: 0xD9D9D5, photoBlank: 0xC9C9C5, coral: 0x1C1C1C, onCoral: 0xFCFCFA)
    static let yozakura = Palette(ground: 0x1F181B, paper: 0x2A2125, ink: 0xF0E4E6, inkSub: 0xAD9CA0,
                                  line: 0x3D3035, photoBlank: 0x40323A, coral: 0xF08CA0, onCoral: 0x1F181B)
    static let shinkai = Palette(ground: 0x131A24, paper: 0x1C2531, ink: 0xE4E9F0, inkSub: 0x98A3B3,
                                 line: 0x2B3646, photoBlank: 0x2E3B4D, coral: 0x6FB4F0, onCoral: 0x131A24)
}

/// ユーザーが選ぶテーマ。kinari だけ無料。
enum ThemeID: String, CaseIterable, Identifiable {
    case kinari, sakura, fuji, ai, umi, wakaba, lemon, coffee, sumi, yozakura, shinkai

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .kinari: return "生成り"
        case .sakura: return "桜"
        case .fuji: return "藤"
        case .ai: return "藍"
        case .umi: return "海"
        case .wakaba: return "若葉"
        case .lemon: return "檸檬"
        case .coffee: return "珈琲"
        case .sumi: return "墨"
        case .yozakura: return "夜桜"
        case .shinkai: return "深海"
        }
    }

    var isPremium: Bool { self != .kinari }

    /// 夜のテーマ。端末のダークモードに関係なく、選んだらその色で固定する。
    var isNight: Bool { self == .yozakura || self == .shinkai }

    private var ownPalette: Palette {
        switch self {
        case .kinari: return .kinariLight
        case .sakura: return .sakura
        case .fuji: return .fuji
        case .ai: return .ai
        case .umi: return .umi
        case .wakaba: return .wakaba
        case .lemon: return .lemon
        case .coffee: return .coffee
        case .sumi: return .sumi
        case .yozakura: return .yozakura
        case .shinkai: return .shinkai
        }
    }

    /// 実際に画面へ出す色を決める。
    /// - 有料プランでなければ、何を選んでいても「生成り」に戻す
    /// - 夜のテーマは端末の設定に関係なく固定
    /// - 明るいテーマを選んでいる間に端末がダークになったら、標準のダークに切り替える
    func palette(colorScheme: ColorScheme, hasPremium: Bool) -> Palette {
        let standard: Palette = colorScheme == .dark ? .kinariDark : .kinariLight
        guard hasPremium, isPremium else { return standard }
        if isNight { return ownPalette }
        return colorScheme == .dark ? .kinariDark : ownPalette
    }

    /// 夜のテーマのときはステータスバーなどもダークに合わせる。nil は端末の設定に従う。
    func preferredColorScheme(hasPremium: Bool) -> ColorScheme? {
        hasPremium && isNight ? .dark : nil
    }
}

// MARK: - Environment

private struct PaletteKey: EnvironmentKey {
    static let defaultValue: Palette = .kinariLight
}

extension EnvironmentValues {
    /// 画面と部品はここから色を取る。`@Environment(\.palette) private var palette`
    var palette: Palette {
        get { self[PaletteKey.self] }
        set { self[PaletteKey.self] = newValue }
    }
}

/// アプリの根元に1回だけ付ける。選んだテーマと端末の明暗から Palette を決めて流す。
struct ThemedRoot: ViewModifier {
    let theme: ThemeID
    let hasPremium: Bool
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        let palette = theme.palette(colorScheme: colorScheme, hasPremium: hasPremium)
        content
            .environment(\.palette, palette)
            .background(palette.ground.ignoresSafeArea())
            .preferredColorScheme(theme.preferredColorScheme(hasPremium: hasPremium))
    }
}

extension View {
    func themed(_ theme: ThemeID, hasPremium: Bool) -> some View {
        modifier(ThemedRoot(theme: theme, hasPremium: hasPremium))
    }
}

// MARK: - Hex

extension Color {
    /// 0xRRGGBB から作る。このファイルの外では使わない（色の直書きを防ぐ）。
    fileprivate init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }
}
