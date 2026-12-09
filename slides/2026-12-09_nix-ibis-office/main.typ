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
      title: [世界最速でibis-officeのNixパッケージを作った話],
      author: [ToYama #link("https://x.com/ToYamaSoujin")[\@ToyamaSoujin]],
      date: [2026/12/12],
      logo: image("image/icon2.png"),
    ),
    config-colors(
      primary: rgb("#eb811b"),
      primary-light: rgb("#fea724ff"),
      secondary: rgb("#373737ff"),
      neutral-light: rgb("#fafafa"),
      neutral-dark: rgb("#373737ff"),
    )
  )
)

#show link: underline
#show link: set text(fill: blue)

#title-slide()

#outline-slide(title: [目次])

== 自己紹介

#slide(composer: (3fr, 5fr))[
  #image("image/icon2.png", width: 100%)
][
  - ToYama (#link("https://x.com/ToYamaSoujin")[\@ToyamaSoujin])
  - 金沢大学融合学域スマート創成科学類3年
  - Webアプリ作ったり自宅サーバーと戯れたり
  - 絶賛就活中/IT系技術職志望中
  - Kanazawa.rbのLT会は3回目(↓過去スライド)
    - #link(
        "https://docs.google.com/presentation/d/1bKPE91aGctsrubQqrQLrXBhifz0pxybVT4tPHIhHnYg/edit?usp=sharing",
      )[Webカメラ+骨格推定で棒人間を動かしたらウケが良かった件]
    - #link(
        "https://github.com/ToYama170402/slides/releases/tag/commit-89119ca",
      )[初めての小さなOSSコントリビュート]
    - #link(
        "https://github.com/ToYama170402/slides/releases/tag/commit-d1254d7",
      )[個人的開発環境の変遷]
  - RubyはJekyllでお世話になった
]

== ibis-officeをnix flakeにした

#slide[
  - nixでビルド/インストール出来るようにした
  - 恐らく世界で最初
  - Geminiと話しながらのんびりと実装
  - eachDefaultSystem使ってるけどLinuxでしか試してない
  - #link(
      "https://github.com/ToYama170402/nix-ibis-office",
    )[ToYama170402/nix-ibis-office]
][
  #figure(
    image("image/nix-ibis-office-readme-screenshot.png"),
    caption: "nix-ibis-officeのリポジトリ",
  )
]

== そもそもibisOfficeとは？

#slide[
  - ibisPaintを作ってる会社が作ったOfficeスイート
  - 2026/10/12公開
  - Rust / GPUI で高速
  - Windows / MacOS / Linux / Web
  - Twitterでニュースになってた
  - AGPL-3.0 / Commercial license
  - #link("https://github.com/ibisjp/ibis-office")[ibisjp/ibis-office]
][
  #figure(
    image("image/ibis-office-readme-screenshot.png"),
    caption: "ibisOfficeのREADME",
  )
]

== どうしてnixで？

#slide[
  - 発表当時Linux向けビルドが公式で配布されてなかった
    - どうしてもLinuxで動かしたい！
  - せっかくなら再現性高くビルドできたら良いじゃん
  - Rustなら結構簡単にLinux向けビルド作れるのでは？
  - nixでやってみたかった
    - 出来たら一応*世界初*じゃね？
    - ちなみにLinux対応はforkで既出
][
  #figure(
    image("image/nix-ibis-office-twitter-screenshot.png", width: 80%),
    caption: "Twitterでの投稿",
  )
]

== 躓いたこと

#slide[
  - 途中までビルドが進んで落ちる
  - どうやらversion.txtにlinuxの行がないらしい
  - それでも落ちる
  - ちゃんとパッチは当たってるのか？当てるタイミングは合ってるのか？改行コードは？
  - どうやらカスタムビルドコマンドにLinuxの定義がないらしい
  - パッチを書いてみよう！
  - 本家をcloneして修正してgit diffしてflakesにパッチ処理入れて
  - 無事にビルド成功
][
  #figure(
    image("image/gemini-chat-screenshot.png", width: 90%),
    caption: "無限にversion.txtの書き方が原因だというGemini",
  )
]

== その後

#slide(composer: (5fr, 4fr))[
  - 表計算で遊ぶべくモンテカルロ法やろうとしたらrand関数が無作為じゃない
    - 原因不明 / 直ったんかな？
  - 作者からLinuxに対応したというリプが付いた
    - 確認しますと言っておきながら12月まで放置
  - 0.8.3でLinux対応(2026/10/18)
  - 0.8.11で`flake.nix`が生える
    - ざっと見た感じリリースノートには載ってなさそう
    - NixOS対応でflatpakとAppimageに対応したとは書いてあった
][
  #figure(
    image("image/twitter-reply-from-author.png", height: 90%),
    caption: "作者からLinux対応のリプ",
  )
]
== まとめ

- (恐らく)世界最速でibisOfficeをnix flakesでビルドした
- その後公式でLinux対応している
- よくわからんけど`flake.nix`が生えてる

== おまけ

- Geminiとの会話ログ
  - https://share.gemini.google/x3xhVWOcLvOV (最初から)
  - https://share.gemini.google/BEAyM8d89SFt (途中で会話を切り替え)
  - https://share.gemini.google/S712lMLrOxN8 (パッチの当て方を試行錯誤)
