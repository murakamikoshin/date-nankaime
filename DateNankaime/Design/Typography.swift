import SwiftUI

// デザインルールの文字スタイル10種。すべて iOS 標準フォント。
// 明朝・セリフ体は「回数の数字」と「回」「回目」だけ。太さは W3 と W6 の2つ。

enum TypeStyle {
    /// ホームの回数。New York Semibold 112pt
    case countHome
    /// 再会演出の数字。New York Bold 140pt
    case countReunion
    /// ウィジェットとシェア画像プレビューの回数。New York Semibold 64pt
    case countWidget
    /// 一覧・詳細・ロック画面の回数。New York Semibold 28pt（色は ink）
    case countList
    /// 「回」「回目」。ヒラギノ明朝 W6 28pt
    case unit
    /// 一覧・ウィジェットの「回」「回目」。ヒラギノ明朝 W6 17pt
    case unitSmall
    /// 画面タイトル。ヒラギノ角ゴ W6 22pt
    case title
    /// 本文・メモ。W3 17pt
    case body
    /// ボタンの文字。W6 17pt
    case bodyStrong
    /// 補助情報、表の項目名。W3 15pt
    case sub
    /// 表の値。W6 15pt
    case subStrong
    /// 日付、添え書き、タブ、広告の表示。SF Pro Regular 13pt。これより小さい文字は作らない
    case caption
    /// 選択中のタブ。13pt W6
    case captionStrong

    /// 基準のサイズ（pt）
    var size: CGFloat {
        switch self {
        case .countHome: return 112
        case .countReunion: return 140
        case .countWidget: return 64
        case .countList, .unit: return 28
        case .title: return 22
        case .unitSmall, .body, .bodyStrong: return 17
        case .sub, .subStrong: return 15
        case .caption, .captionStrong: return 13
        }
    }

    /// 字間。回数の大きい数字だけ -0.02em 詰める。
    var tracking: CGFloat {
        switch self {
        case .countHome, .countReunion, .countWidget: return size * -0.02
        default: return 0
        }
    }

    /// 行間（追加分）。日本語の本文は行の高さを文字サイズの1.6倍にする。
    /// SwiftUI の lineSpacing は「足す分」なので、実機で見て調整する前提の目安値。
    var lineSpacing: CGFloat {
        switch self {
        case .body, .bodyStrong, .sub, .subStrong: return size * 0.4
        case .title: return size * 0.2
        default: return 0
        }
    }

    /// 大きい回数は Dynamic Type で自動拡大しない。
    /// 部品側で @ScaledMetric と画面幅から上限を決めて拡大する（「100回」が1行に入るまで）。
    var scalesAutomatically: Bool {
        switch self {
        case .countHome, .countReunion, .countWidget: return false
        default: return true
        }
    }

    private var textStyle: Font.TextStyle {
        switch self {
        case .countHome, .countReunion, .countWidget: return .largeTitle
        case .countList, .unit: return .title
        case .title: return .title2
        case .unitSmall, .body, .bodyStrong: return .body
        case .sub, .subStrong: return .subheadline
        case .caption, .captionStrong: return .footnote
        }
    }

    /// size を変えて作る。回数の部品が上限つきで拡大するときに使う。
    func font(size: CGFloat) -> Font {
        switch self {
        case .countHome, .countWidget, .countList:
            return .system(size: size, weight: .semibold, design: .serif)
        case .countReunion:
            return .system(size: size, weight: .bold, design: .serif)
        case .unit, .unitSmall:
            return custom(FontName.minchoW6, size: size)
        case .title, .bodyStrong, .subStrong, .captionStrong:
            return custom(FontName.gothicW6, size: size)
        case .body, .sub:
            return custom(FontName.gothicW3, size: size)
        case .caption:
            return .system(size: size, weight: .regular)
        }
    }

    var font: Font {
        switch self {
        case .caption: return .system(.footnote, design: .default, weight: .regular)
        case .countList: return .system(.title, design: .serif, weight: .semibold)
        default: return font(size: size)
        }
    }

    private func custom(_ name: String, size: CGFloat) -> Font {
        scalesAutomatically
            ? .custom(name, size: size, relativeTo: textStyle)
            : .custom(name, fixedSize: size)
    }
}

/// iOS に最初から入っているフォントの名前。
private enum FontName {
    static let minchoW6 = "HiraMinProN-W6"
    static let gothicW3 = "HiraginoSans-W3"
    static let gothicW6 = "HiraginoSans-W6"
}

extension View {
    /// 文字スタイルを当てる。数字は等幅にして、増える演出でも桁が揺れないようにする。
    func typeStyle(_ style: TypeStyle) -> some View {
        self
            .font(style.font)
            .monospacedDigit()
            .tracking(style.tracking)
            .lineSpacing(style.lineSpacing)
    }
}
