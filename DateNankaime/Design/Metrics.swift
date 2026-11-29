import CoreGraphics

// デザインルールの余白・角・部品の高さ。4の倍数。迷ったら広いほう。

enum Space {
    /// 4pt。数字と「回」の間など、文字同士の最小のすき間
    static let s1: CGFloat = 4
    /// 8pt。写真とキャプションの間、広告枠とタブバーの間
    static let s2: CGFloat = 8
    /// 12pt。枠の内側の余白
    static let s3: CGFloat = 12
    /// 16pt。ボタンの左右の内側、入力欄の内側
    static let s4: CGFloat = 16
    /// 24pt。画面の左右の余白（基準線）。写真と回数の間
    static let s5: CGFloat = 24
    /// 32pt。意味の違うかたまりの間
    static let s6: CGFloat = 32
    /// 48pt。画面の中の大きな区切り
    static let s7: CGFloat = 48
    /// 64pt。画面の最上部から最初の要素まで
    static let s8: CGFloat = 64
    /// 66pt。写真の左に残す帯の幅。縦書きの添え書きを置く
    static let stripCaption: CGFloat = 66
}

enum Radius {
    /// 3pt。写真、広告枠
    static let photo: CGFloat = 3
    /// 6pt。ボタン、入力欄
    static let control: CGFloat = 6
    /// 14pt。下から出るシートの上の角だけ
    static let sheet: CGFloat = 14
}

/// 部品の高さ。Dynamic Type で伸ばしてよいが、これより小さくはしない。
enum Size {
    /// 44pt。タップできるものの最小の高さと幅
    static let hitMin: CGFloat = 44
    /// 48pt。表の1行
    static let row: CGFloat = 48
    /// 52pt。主要ボタン
    static let button: CGFloat = 52
    /// 56pt。タブバー（ホームインジケーターの余白は別）
    static let tabBar: CGFloat = 56
    /// 50pt。ホーム下部のバナー広告枠
    static let adBanner: CGFloat = 50
    /// 1pt。罫線の太さは常にこれ
    static let line: CGFloat = 1
}
