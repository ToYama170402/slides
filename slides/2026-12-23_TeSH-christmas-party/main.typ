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
      title: [TeSHクリスマスパーティー2026近況報告],
      author: [ToYama #link("https://x.com/ToYamaSoujin")[\@ToyamaSoujin]],
      date: [2026/12/23],
      logo: image("image/icon2.png"),
    ),
    config-colors(
      primary: rgb("#eb811b"),
      primary-light: rgb("#fea724ff"),
      secondary: rgb("#373737ff"),
      neutral-light: rgb("#fafafa"),
      neutral-dark: rgb("#373737ff"),
    ),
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
  - 12月からTeSH学生運営メンバーとして活動中
  - スパガレgeek担当(自称)
]

== 融合学域デザインガイドライン完成！

- 2025年12月辺りから制作
- 2026年12月に完成・公開
- 融合生の人は誰でも使える

== 就活の本格化

- 早期選考が始まった
- 思ったより調子が良い
- とりあえず始めることの大切さを痛感

== ポッドキャストを始めた(ToYamaとTomiHaruのPodcast)

#slide(composer: (3fr, 5fr))[
  - 昔からの友人TomiHaruと
  - YouTubeで配信
  - Azbelチャンネルの配信を切り抜き
  - 互いに興味のある内容を適当におしゃべり
  - 不定期投稿
][
  #image("image/podcast-screenshot.png", width: 100%)
]
