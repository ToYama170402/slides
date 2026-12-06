#import "@preview/touying:0.7.4": *
#import themes.metropolis: *
#import "@preview/note-me:0.6.0": *

#set text(
  font: ("Haranoaji", "Inter"),
  lang: "ja",
)

#show: (
  metropolis-theme.with(
    aspect-ratio: "16-9",
    config-info(
      title: [深セン滞在振り返り2週目],
      author: [ToYama],
      date: [2026/09/21],
    ),
  )
)

#show link: underline
#show link: set text(fill: blue)

#title-slide()

#outline-slide(title: [目次])

== 2週目の生活に関する雑感

#columns(2)[
  - 淘宝のショップやホテルとチャット
    - 話せなくてもなんとかなる
    - 爆速>>丁寧≒親切
    - 安心して買い物出来る
  - 自動運転を助手席にて観察
    - 不要な追い越しをたまにやってる気がする
      - 判断の原理が気になる
    - 運転技術自体はその辺のおっちゃんより丁寧な印象
    - 他の荒い運転の中安心できる運転をしている
      - 公道を走るだけなら日本よりむづかしいのでは？
      - 運転が荒くないところをエリアに指定してそう
  - コミュニケーション
    - 寝台列車で隣席のお兄ちゃん声を掛けられたり
    - お店でオーダーしたり
      - パターンではある
    - 場数が大事だと痛感
      - 自信がついた
    - よくある会話表現を身につけたい
]

== 全体プログラム以外でやったこと

#columns(2)[
  - 淘宝で買い物
    - ノートパソコンキーボード交換部品
    - 精密ドライバー
    - カスタムTシャツ
  - ノートパソコンのキーボード交換修理
  - カスタムTシャツのデザイン
  - スシローに行く
  - ウォルマートのパンとシャインマスカットを食べる
  - DJIのフラッグシップショップに行く
  - 华强電子世界をうろつく
  - 国際eコマースの展示会に行く
  - JLCの展示会に行く
  - 海口まで寝台列車で往復する
    - 車内食/食堂車
    - 硬座(普通座席)/硬卧(普通寝台)
    - 海上航送(列車連絡線)
    - 金沙海浜公園
]

#side-by-side(
  columns: 2,
  image("image/IMG_0656.PNG", height: 90%),
  image("image/IMG_0778.JPG", height: 90%),
)

== PocketJS

#columns(2)[
  - JLCの展示会で動作デモが展示されていた
  - 現代的Web開発の書き心地で様々なハードを開発したい！
    - 大量の最適化(スクリプト/スタイル/画像/フォントの焼き込み)
    - 軽量JS実行環境(QuickJS)によるスクリプト実行
      - イベント駆動で動作
    - Rust製コアが画面描画を担当
      - デバイスごとの抽象化層も提供
  #colbreak()
  - 個人的勘違い
    - UIコンポーネントの記述をsolid/vaper/octaneから選べる
      - octaneはReacから仮想DOMを引いたやつ
      - 三種の共通点は仮想DOMを持たないこと
    - jsランタイムは動かしている
      - DOMやCSSOMは使っていない(ブラウザ全体を動かさない)
      - 参照用の仮想DOMみたいなものは持ってる
]

参考：https://notebook.google.com/notebook/35836d8b-548b-4a3a-98bb-3dbd525495ad
// なんでsolid/vaper/octaneなのか
// openVelaとの関係を確認
