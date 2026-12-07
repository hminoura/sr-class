% 特別研究論文用クラス
% 作成者：箕浦　弘人
% 2026年度版 v1.0 初版

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{srpaper}[2026年度 v1.0 特別研究論文用クラス]

\RequirePackage{iftex}
\RequirePackage{ifptex}

% エンジンに応じて基底クラスと出力ドライバーを選ぶ。
% platex でも e-upTeX が使われるため、\ucs の有無では判定しない。
\ifLuaTeX
  \LoadClass[a4paper,12pt,oneside]{ltjarticle}
  \RequirePackage{geometry}
\else
  \ifporuplatex
    \ifstrictuplatex
      \LoadClass[a4paper,12pt,oneside]{ujarticle}
    \else
      \LoadClass[a4paper,12pt,oneside]{jarticle}
    \fi
    \PassOptionsToPackage{dvipdfmx}{graphicx}
    \PassOptionsToPackage{dvipdfmx}{color}
    \RequirePackage[dvipdfmx]{geometry}
  \else
    \ClassError{srpaper}
      {Unsupported TeX engine}
      {Use LuaLaTeX, pLaTeX, or upLaTeX.}
  \fi
\fi

\RequirePackage{eso-pic}
\ifLuaTeX
  \RequirePackage{fontspec}
  \setmainfont{TeX Gyre Termes}
\else
  \RequirePackage{tgtermes}
\fi

% 本文：10.5 pt、行送り 8.5 mm。
\let\srp@original@normalsize\normalsize
\renewcommand{\normalsize}{%
  \srp@original@normalsize
  \@setfontsize\normalsize{10.5pt}{8.5mm}%
}
\normalfont\normalsize

% 本文書体の全角1字幅を取得する。
\newlength{\srp@fullwidth}
\ifLuaTeX
  \setlength{\srp@fullwidth}{1\zw}
\else
  \setlength{\srp@fullwidth}{1zw}
\fi

\setlength{\topskip}{12pt}

\geometry{%
  a4paper,
  top=20mm,
  bottom=20mm,
  left=25mm,
  right=25mm
}
\newlength{\srp@letterspacing}
\setlength{\srp@letterspacing}{\dimexpr\textwidth-40\srp@fullwidth-0.01pt\relax}
\divide\srp@letterspacing by 39\relax
\ifLuaTeX
  \ltjsetparameter{kanjiskip=\the\srp@letterspacing\space plus 0.01pt}
\else
  \kanjiskip=\the\srp@letterspacing\space plus 0.01pt\relax
\fi
\setlength{\parindent}{\srp@fullwidth}
\setlength{\parskip}{0pt}
\raggedbottom

% 表紙の記入欄。和文標題・氏名・提出日は
% 標準の \title、\author、\date を使う。
\newcommand{\srp@englishtitle}{}
\newcommand{\srp@studentid}{}
\newcommand{\srp@supervisor}{}
\newcommand{\srp@college}{鈴鹿工業高等専門学校専攻科}
\newcommand{\srp@department}{総合イノベーション工学専攻}

\newcommand{\englishtitle}[1]{\gdef\srp@englishtitle{#1}}
\newcommand{\studentid}[1]{\gdef\srp@studentid{#1}}
\newcommand{\supervisor}[1]{\gdef\srp@supervisor{#1}}
\newcommand{\college}[1]{\gdef\srp@college{#1}}
\newcommand{\department}[1]{\gdef\srp@department{#1}}

% 標題の幅を測り、1行に収まらなければ折り返す。
% 最終行の基線を固定し、2行になるときは1行上から組む。
% 3行以上の標題には対応せず、警告を出す。
\newsavebox{\srp@titlebox}
\newlength{\srp@titlewidth}
\setlength{\srp@titlewidth}{148mm}

\newcommand{\srp@fittitle}[2]{%
  \sbox{\srp@titlebox}{\strut#2\strut}%
  \ifdim\wd\srp@titlebox>\srp@titlewidth
    \vbox{%
      \hsize=\srp@titlewidth
      \parindent=0pt
      \parskip=0pt
      \raggedright
      \noindent\strut#2\strut\par
      \ifnum\prevgraf>2\relax
        \ClassWarningNoLine{srpaper}{%
          #1 title exceeds two lines.\MessageBreak
          Shorten it to fit the cover}%
      \fi
    }%
  \else
    \usebox{\srp@titlebox}%
  \fi
}

% 用紙左上を原点とする。単位は mm、縦座標は文字の基線。
\newcommand{\srp@at}[3]{%
  \put(\LenToUnit{#1mm},\LenToUnit{-#2mm}){%
    \makebox[0pt][l]{#3}}%
}
\newcommand{\srp@centerat}[2]{%
  \put(\LenToUnit{105mm},\LenToUnit{-#1mm}){%
    \makebox[0pt][c]{#2}}%
}

\newcommand{\srp@large}{\normalfont\fontsize{16pt}{7mm}\selectfont}
\newcommand{\srp@small}{\normalfont\fontsize{10.5pt}{6.4mm}\selectfont}

\newcommand{\srp@cover}{%
  \AtPageUpperLeft{%
    \begingroup
    \ifLuaTeX
      \ltjsetparameter{kanjiskip=0pt}%
    \else
      \kanjiskip=0pt\relax
    \fi
    \srp@centerat{47}{\srp@large 特別研究論文}%
    %
    \srp@at{25}{67}{\srp@large 標題}%
    \srp@at{39}{67}{\srp@large\srp@fittitle{Japanese}{\@title}}%
    \srp@at{25}{69}{\rule{162mm}{0.3pt}}%
    %
    \srp@at{25}{81.5}{\srp@large 英文}%
    \srp@at{25}{88.5}{\srp@large 標題}%
    \srp@at{39}{88.5}{%
      \srp@large\srp@fittitle{English}{\srp@englishtitle}}%
    \srp@at{25}{90.5}{\rule{162mm}{0.3pt}}%
    %
    \srp@at{118}{167}{\srp@small\srp@college}%
    \srp@at{118}{173.4}{\srp@small\srp@department}%
    \srp@at{118}{179.8}{\srp@small\srp@studentid}%
    \srp@at{146}{179.8}{\srp@small 氏名\quad\@author}%
    \srp@at{118}{186.2}{\srp@small 指導教員\quad\srp@supervisor}%
    %
    \srp@centerat{250}{\srp@small 提出日\quad\@date}%
    \endgroup
  }%
}

% 表紙にはページ番号を出さず、次のページから本文の1ページ目とする。
\renewcommand{\maketitle}{%
  \clearpage
  \thispagestyle{empty}%
  \AddToShipoutPictureFG*{\srp@cover}%
  \null
  \clearpage
  \pagenumbering{arabic}%
}

% 図表のキャプション名と一覧の見出し。
\renewcommand{\figurename}{図}
\renewcommand{\tablename}{表}
\renewcommand{\listfigurename}{図一覧}
\renewcommand{\listtablename}{表一覧}

\endinput