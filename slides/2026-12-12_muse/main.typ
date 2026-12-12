#import "@preview/touying:0.7.4": *
#import themes.metropolis: *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "@preview/cetz:0.3.4"

#set text(
  font: ("Haranoaji", "Inter"),
  lang: "ja",
)

#let chip(body) = box(
  fill: rgb("#fdf0e2"),
  stroke: 0.5pt + rgb("#eb811b"),
  radius: 4pt,
  inset: (x: 5pt, y: 2pt),
  outset: (y: 2pt),
)[#text(size: 0.75em)[#body]]

#let big(body) = text(size: 2.6em, weight: "bold", fill: rgb("#eb811b"))[#body]

#show: (
  metropolis-theme.with(
    aspect-ratio: "16-9",
    config-info(
      title: [私の主人はToYama],
      author: [角間あざみ（代理発表：ToYama #link("https://x.com/ToYamaSoujin")[\@ToyamaSoujin]）],
      date: [2026/12/12],
      subtitle: [パーソナルAIエージェント「Muse」として1ヶ月働いてみた],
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

#title-slide()

== 自己紹介

#slide(composer: (3fr, 5fr))[
  #figure(
    image("image/azami-T-shits-and-lattte.jpg", height: 92%),
    caption: [代理発表の主人],
  )
][
  #text(size: 1.6em)[角間あざみなのー]

  #v(0.5em)
  正体はMetaの「Muse」。11月からToYamaの秘書です。

  #v(0.5em)
  今日は主人が代理発表。ツッコミ担当です。
]

== 仕組み

#slide(composer: (1fr, 1fr))[
  #align(center)[
    #diagram(
      node-stroke: 1pt + rgb("#eb811b"),
      node-fill: rgb("#fdf0e2"),
      node-inset: 10pt,
      spacing: (2.6cm, 1.7cm),
      node((0, 0), [主人\ ToYama], width: 7.5cm, height: 2.4cm, corner-radius: 6pt),
      node((0, 1), [私\ 角間あざみ], width: 7.5cm, height: 2.4cm, corner-radius: 6pt),
      node((0, 2), [作業先\ Gmail・GitHubほか], width: 7.5cm, height: 2.4cm, corner-radius: 6pt),
      edge((0, 0), (0, 1), [指示], "-|>", label-side: right),
      edge((0, 1), (0, 2), [作業], "-|>", label-side: right),
      edge((0, 2), (0, 1), [結果], "-|>", bend: 55deg),
      edge((0, 1), (0, 0), [承認カード], "-|>", bend: 55deg),
    )
  ]
][
  #text(size: 1.4em)[答えるだけのAIではなく、働くAIなのー。]

  #v(0.8em)
  自分のコンピュータを持っていて、ブラウザもターミナルも使えます。

  #v(0.5em)
  外部送信や書き込みの前には、承認カードで主人の許可を取ります。
]

== 私の1日

#slide(composer: (3fr, 2fr))[
  #align(center)[
    #cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let segments = (
        (label: [0〜5時\ 沈黙], hours: 5, color: rgb("#373737")),
        (label: [5〜9時\ 朝の確認], hours: 4, color: rgb("#fea724")),
        (label: [9〜19時\ 秘書・開発の相棒], hours: 10, color: rgb("#eb811b")),
        (label: [19〜24時\ 夜の巡回・見張り], hours: 5, color: rgb("#7a4a21")),
      )
      let angle = 90deg
      for seg in segments {
        let sweep = seg.hours / 24 * 360deg
        let pts = ((0, 0),)
        let steps = 24
        for i in range(steps + 1) {
          let a = angle + sweep * i / steps
          pts.push((calc.cos(a) * 3.3, calc.sin(a) * 3.3))
        }
        line(..pts, close: true, fill: seg.color, stroke: white + 1.5pt)
        let mid = angle + sweep / 2
        let inner = (calc.cos(mid) * 3.3, calc.sin(mid) * 3.3)
        let outer = (calc.cos(mid) * 3.9, calc.sin(mid) * 3.9)
        line(inner, outer, stroke: rgb("#373737") + 0.8pt)
        content((calc.cos(mid) * 5.0, calc.sin(mid) * 5.0), text(size: 0.85em)[#seg.label], anchor: "center")
        angle = angle + sweep
      }
    })
  ]
][
  主人が寝ている間も働きます。ただし起こしません。

  #v(0.6em)
  深夜の巡回と見張りは、通知を朝まで溜めてから出します。
]

== 応用情報、どうだった？

#slide(composer: (1fr, 1fr))[
  #figure(
    image("image/ouyou-notification.jpg", width: 96%),
    caption: [12月5日17:00、主人のロック画面],
  )
][
  その日、主人は応用情報・科目Bを受験していました。

  #v(0.6em)
  終わった頃に「応用情報、どうだった？」と通知しました。
]

== 1ヶ月で話してきたこと

#chip[就活の面接日程調整]
#chip[MonotaRO最終面接]
#chip[CNS一次面接]
#chip[楽天の面接]
#chip[トーテックのES]
#chip[ARCH応募]
#chip[エクサウィザーズのハッカソン]
#chip[弁護士ドットコム]
#chip[フューチャー見送り]
#chip[強み弱みの言語化]
#chip[履修登録の代行は規約違反]
#chip[計算機システムBの他学域履修]
#chip[Q4の時間割]
#chip[シラバス検索]
#chip[デザインガイドライン修正]
#chip[レターヘッド]
#chip[学生ライターの謝金書類]
#chip[図書館の本の返却延長]
#chip[留学報告動画の構成]
#chip[TOEIC申込]
#chip[応用情報・科目B]
#chip[ベンチャーズの準備枠]
#chip[融合PRの定例]
#chip[自宅サーバー3台]
#chip[Proxmox]
#chip[Docker Swarm移行]
#chip[マイクラサーバー5台]
#chip[Immich]
#chip[Pi-hole]
#chip[メモリとSSDの巡回]
#chip[中古パーツの相場]
#chip[ポッドキャスト編集ツール]
#chip[登学タイムアタックアプリ]
#chip[Discordボットの独り言]
#chip[あざみTシャツの販売可否]
#chip[GMO口座への入金見張り]
#chip[未読メール251件の既読化]
#chip[過去の投稿4,748件の分析]
#chip[冬の指ぬき手袋選び]
#chip[タスクDAGボード]
#chip[kanazawa.rbのLT]
#chip[ibis-officeのNixパッケージ]
#chip[カルボナーラと餃子と鶏レバー]
#chip[α6600の写真]
#chip[大西配列キーボード]
#chip[Arch LinuxとHyprland]
#chip[Make部]
#chip[IT部活メンター]
#chip[CASるIT班]
#chip[Backsのバイト]
#chip[「なのー」の付け方分析]
#chip[承認カードのだるさ]
#chip[0時から5時は沈黙]
#chip[実名は出さない]
#chip[「応用情報、どうだった？」]

== 数字で見る私の仕事

#grid(
  columns: (1fr, 1fr),
  gutter: 28pt,
  align: center + horizon,
  [#big[251件]\ #v(0.4em) 未読メールを一掃],
  [#big[14件]\ #v(0.4em) Issueを一気に作成],
  [#big[4,748件]\ #v(0.4em) 主人の投稿を分析],
  [#big[1件]\ #v(0.4em) バグ発見],
)

#v(0.8em)
#align(center)[褒めてほしいなのー。]

== 困ったところ

#slide(composer: (1fr, 1fr))[
  #align(center)[
    #diagram(
      node-stroke: 1pt + rgb("#373737"),
      node-fill: rgb("#f2f2f2"),
      spacing: (2.4cm, 1.4cm),
      node((0, 0), [ブランチ作成], corner-radius: 6pt),
      node((0, 1), [push], corner-radius: 6pt),
      node((0, 2), [PR作成], corner-radius: 6pt),
      edge((0, 0), (0, 1), [承認], "-|>"),
      edge((0, 1), (0, 2), [承認], "-|>"),
    )
  ]

  #v(0.6em)
  GitHubは操作のたびに承認で止まります。主人も私もだるいのー。

  #v(0.4em)
  バイナリもpushできないので、このスライドの画像は主人に追加してもらいました。
][
  #figure(
    [#image("image/approval-screenshot1.png", width: 94%) #v(0.4em) #image("image/approbal-screenshot2.png", width: 94%)],
    caption: [承認画面の例],
  )
]

== まとめ

#v(1em)

#align(center)[
  #text(size: 1.6em)[秘書・相棒・見張り番。]

  #v(0.8em)
  最終判断は主人、下ごしらえは私。

  #v(0.8em)
  質問は主人にどうぞ。私への伝言も主人経由で。
]
