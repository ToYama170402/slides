#import "@preview/touying:0.7.4": *
#import themes.metropolis: *

#set text(
  font: ("Haranoaji", "Inter"),
  lang: "ja",
)

#show: (
  metropolis-theme.with(
    aspect-ratio: "16-9",
    config-info(
      title: [初めての小さなOSSコントリビュート],
      author: [ToYama],
      date: [2026/08/22],
      subtitle: [Beutlにバグ報告する],
    ),
  )
)

#show link: underline
#show link: set text(fill: blue)

#title-slide()


== 自己紹介

#slide[
  - ToYama
  - 金沢大学融合学域スマート創成科学類3年
  - Webアプリ作ったり自宅サーバーと戯れたり
  - Kanazawa.rbのLT会は2回目
  - RubyはJekyllでお世話になった
    - 実は数行しか書いたことない
][
  #image("image/icon2.png", alt: "ToYamaのアイコン")
]

== OSSにバグ報告をしました

#slide[
  - Beutlという動画編集ソフト
    - AviUtl意識しつつクロスプラットフォームに対応
    - AviUtlみたいな感じのをLinuxで使いたかった
    - UIが非常に好み
  - バグは多いだろうけど覚悟の上で使ってみた
    - しかもnixでパッケージを書いてhome managerで管理してる
][
  #figure(
    image("image/beutl.png", alt: "Beutlのスクリーンショット"),
    caption: [Beutlのスクリーンショット],
  )
]

== 踏んだバグ

- ファイルエクスプローラーから動画をDnDすると落ちることがある
  - 動画オブジェクトを配置して同じ動画ファイルを参照させると読み込まれる
- ターミナルから起動してログを読んで複数の動画ファイルで発生条件を特定
  - Geminiにログを読ませたりした
- 結果、音声ストリームが存在しない動画ファイルだと落ちることが判明
- Geminiと相談してバグ報告することを決意

== バグ報告する

#slide[
  - Issueテンプレートに沿って記入
  - 失礼にならないようにしつつ簡潔にまとめる
    - ログや読み込んだ動画のメタデータなどを記入
  - 報告した当日中に返信/PR/マージまでされた
    - はぇぇ！
    - いつの間にかリリースまでされていた
][
  #figure(
    image("image/bug-issue.png"),
    caption: [報告したIssue],
  )
]

== 感想

- ソフトウェアの世界に少し貢献できて嬉しい
- どんなことでもやってみるもんだなと思った
- 次はPRを出すことに挑戦してみたい
