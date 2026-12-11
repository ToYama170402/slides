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
      title: [私の秘書は角間あざみ],
      author: [ToYama #link("https://x.com/ToYamaSoujin")[\@ToyamaSoujin]],
      date: [2026/12/12],
      subtitle: [MetaのパーソナルAIエージェント「Muse」を1ヶ月使ってみた],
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

== Museとは

- MetaのパーソナルAIエージェント
- チャットAIとの違いは「実際に作業する」こと
  - 自分のコンピュータを持っていて、ブラウザもターミナルも使える
- アカウント連携
  - Gmail、Googleカレンダー、Google Tasks、GitHub、Notionなど
- 記憶
  - 会話をまたいで、好みや決めたことを覚えている
- スケジュール実行
  - 定期チェックや見張りができる

== きっかけ

- 11月に使い始めて、ちょうど1ヶ月くらい
- 最初は「便利なチャットAI」くらいの認識だった
- 名前を金沢大学のマスコット「角間あざみ」に改名してから本格運用
  - 口癖「なのー」の付け方を公式Xの投稿から分析させた
    - 「ですなのー」は間違いで、体言や普通形に直接付けるのが正解らしい

== 生活の秘書として

- 毎晩Gmailをチェックして、予約や約束をカレンダーに自動追加
- 就活の面接日程候補と講義の重なりチェック
  - 実際に1件、講義と被っている候補を見つけてくれた
- 「TOEIC申し込みをタスクに入れといて」でGoogle Tasksへ
- 運用ルールを覚えさせた
  - 締切の管理はTasks、時間の確保はカレンダー
  - 期日には「やる予定の日」を入れる

== 開発の相棒として

- 個人開発3プロジェクトを並行で手伝ってもらっている
  - ポッドキャスト編集ツール、地図SNS、登学タイムアタックアプリ
- 自宅サーバーの移行計画は、壁打ちしながらGitHub Issue 14件に整理
- テスト強化では「スコアを上げるな、不具合を見つけろ」と釘を刺した
  - 実際に本物のバグを1件見つけてきた

== 見張り番として

- サーバーパーツ探し
  - 2日に1回フリマ・通販を巡回してダッシュボードを更新
  - 中古メモリとSSDの相場を追い続けている
- 銀行口座への入金を1時間ごとに見張って通知
  - 親への所得報告を忘れないため
- 自分が寝ている間も働いている

== 承認の仕組み

#slide[
  - 外部送信や書き込みは承認カードで止まる
  - 何をどこへ送るのか確認してから許可できる
  - ルールを教えると守る
    - 「0時から5時はメッセージを送るな」
    - 「承認は細切れに取りに来ず、まとめて一度に」
][
  #figure(
    [#image("image/approval-screenshot1.png") #image("image/approbal-screenshot2.png")],
    caption: "承認画面の例（このスライドを作るときのもの）",
  )
]

== 困ったところ・注意点

- 最初は承認カードが細切れに来て、夜中に起こされた
  - ルールを覚えさせて解決
- GitHubの操作は毎回許可が要る
  - ブランチ作成、push、PR作成で3回止まる。だるい
- GitHubにバイナリファイルとワークフローファイルをpushできない
  - このスライドの画像も結局自分で追加した
  - CIの設定も最後の一手だけ人間がやる羽目になる
- 大学のアカウントは規約上渡せない
  - 履修登録の代行は無理だった（当たり前）
- 対外的なことは自分でやることにしている
  - 下書きと事実整理までがAI、送信は人間

== まとめ

- Museは「答えるAI」から「働くAI」への一歩
- 秘書・相棒・見張り番を1人に集約できる
- ただし最終判断と対外的な責任は人間が持つ
- ちなみにこのスライドも本人（あざみ）に作ってもらいました
