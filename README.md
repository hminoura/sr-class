# 特別研究用 LaTeX クラス

## LaTeX クラス
### 特別研究論文 `srpaper`

鈴鹿工業高等専門学校専攻科の特別研究論文向けの LaTeX クラスです（2026 年度版 v1.0）。

[srpaper.cls](srpaper.cls) を原稿と同じフォルダーに置き、原稿を UTF-8 で保存してください。[sample-paper.tex](sample-paper.tex) をひな形にするか、次の最小例から始めてください。

```latex
\documentclass{srpaper}

\title{特別研究論文の標題}
\englishtitle{Title of the Special Research Paper}
\studentid{2A00}
\author{鈴鹿 太郎}
\supervisor{三重 花子 教授}
\date{令和9年1月22日}

\begin{document}
\maketitle

ここに本文を書く。
\end{document}
```

`\date` には行事予定表に書かれている特別研究論文提出日を指定してください。表紙の所属は、既定で「鈴鹿工業高等専門学校専攻科」「総合イノベーション工学専攻」です。変更する場合は `\begin{document}` の前で `\college{学校名}` と `\department{専攻名}` を指定してください。和文・英文の標題は必要に応じて自動で折り返されます。3 行以上になると警告が出るので、2 行以内に収まるよう短くしてください。

用紙は A4、本文の余白は上下 20 mm・左右 25 mm、文字サイズは 10.5 pt、行送りは 8.5 mm です。`srpaper` は段落字下げのない本文行に全角 40 字が入るよう、和文の字間を調整します。表紙にページ番号は付かず、本文は 1 ページ目から始まります。

### 特別研究論文要旨 `srabstract`

鈴鹿工業高等専門学校専攻科の特別研究論文要旨向けの LaTeX クラスです（2026 年度版 v1.0）。

[srabstract.cls](srabstract.cls) を原稿と同じフォルダーに置き、原稿を UTF-8 で保存してください。[sample-abstract.tex](sample-abstract.tex) をひな形にするか、次の最小例から始めて、200 語 (200 words) 程度で英文要旨 (Abstract) を書いてください。

```latex
\documentclass{srabstract}

\title{特別研究論文の標題}
\englishtitle{Title of the Special Research Paper}
\studentid{2A00}
\author{鈴鹿 太郎}
\supervisor{三重 花子 教授}
\date{令和9年3月}

\begin{document}
\maketitle

Write your abstract in English in approximately 200 words.
\end{document}
```

所属の既定値は `srpaper` と同じです。`\date` には修了年月を指定してください（「修了」は自動で付きます）。`\maketitle` の直後に、200 語程度の英文要旨を通常の本文として書いてください。

用紙は A4、余白は上下 20 mm・左右 25 mm、文字サイズは 10.5 pt、本文の行送りは 18 pt です。和文は 1 行全角 43 字です。標題欄は版面上端から 7 mm 下で、約 6.43 mm の行送りで配置されます。指導教員欄の下には空行が 1 行あり、和文・英文の標題がそれぞれ 1 行の場合は、1 ページ目に要旨本文が 29 行入ります。ページ番号は付きません。

## PDF の作成

日本語組版に対応した TeX Live などを用意してください。クラスは欧文に TeX Gyre Termes を使用しています。LuaLaTeX には LuaTeX-ja と `fontspec`、pLaTeX・upLaTeX には PDF 変換用の `dvipdfmx` が必要です。サンプルを組版する場合は `float` と `fancyvrb` も必要です。

### 個別コマンドで作成

原稿のあるフォルダーで、いずれかの処理系を選んで次の手順を実行してください。[sample-paper.tex](sample-paper.tex) の場合、出力は `sample-paper.pdf` です。要旨の場合は、表の `sample-paper` を `sample-abstract` に置き換えてください。

| 処理系 | 組版 | 組版後の PDF 変換 |
| --- | --- | --- |
| LuaLaTeX | `lualatex sample-paper.tex` | 不要 |
| pLaTeX | `platex sample-paper.tex` | `dvipdfmx sample-paper.dvi` |
| upLaTeX | `uplatex sample-paper.tex` | `dvipdfmx sample-paper.dvi` |

最近の TeX Live など、UTF-8 の原稿をそのまま読める環境では、文字コードの指定は不要です。pLaTeX・upLaTeX で指定が必要な場合は、原稿と環境に合わせて次のオプションを使ってください。

- `-kanji=utf8`: UTF-8 の原稿で、入力文字コードを明示する必要がある場合。
- `-kanji=sjis`: 既存の Shift_JIS 原稿で、入力文字コードを明示する場合。
- `-guess-input-enc`: 入力文字コードの自動判定を有効にする場合。

論文のサンプルは、図表の相互参照や一覧を確定するために同じ処理系で 2 回組版してください。要旨のサンプルは 1 回で組版できます。処理系によって、和文と欧文が混在する行などの折り返しや改ページが異なる場合があります。

### latexmk で作成

このフォルダーで、組版する原稿に対応するコマンドを実行してください。`latexmk` は [.latexmkrc](.latexmkrc) の設定に従い、LuaLaTeX で必要な回数だけ自動で組版します。

- 論文：`latexmk sample-paper.tex`
- 要旨：`latexmk sample-abstract.tex`

## 同梱ファイル

- [srpaper.cls](srpaper.cls): 表紙と本文の書式を定義するクラスファイル。
- [srabstract.cls](srabstract.cls): 特別研究論文要旨の書式を定義するクラスファイル。
- [sample-paper.tex](sample-paper.tex): 表紙、本文、図表、相互参照を含むサンプル原稿。
- [sample-abstract.tex](sample-abstract.tex): 英文要旨のひな形。
- [formattest-paper.tex](formattest-paper.tex): 標題の 1 行・2 行の配置と、本文の版面・行送りを確認する原稿。上記コマンドの `sample-paper` を `formattest-paper` に置き換えてビルドできます。
- [formattest-abstract.tex](formattest-abstract.tex): 枠線で要旨の版面を確認する原稿。1～2ページ目は標題欄と本文29行の境界、3～4ページ目は本文40行の境界、5ページ目は長い和文・英文標題の折り返しを確認できます。上記コマンドの `sample-paper` を `formattest-abstract` に置き換えてください。組版は 1 回で済みます。
