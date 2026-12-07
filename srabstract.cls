\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{srabstract}[2026年度 v1.0 特別研究論文要旨用クラス]

\RequirePackage{iftex}
\RequirePackage{ifptex}

\ifLuaTeX
  \LoadClass[a4paper,12pt,oneside]{ltjarticle}
  \RequirePackage{fontspec}
  \setmainfont{TeX Gyre Termes}
  \RequirePackage{geometry}
\else
  \ifporuplatex
    \ifstrictuplatex
      \LoadClass[a4paper,12pt,oneside]{ujarticle}
    \else
      \LoadClass[a4paper,12pt,oneside]{jarticle}
    \fi
    \RequirePackage{tgtermes}
    \RequirePackage[dvipdfmx]{geometry}
  \else
    \ClassError{srabstract}
      {Unsupported TeX engine}
      {Use LuaLaTeX, pLaTeX, or upLaTeX.}
  \fi
\fi

\geometry{a4paper,top=20mm,bottom=20mm,left=25mm,right=25mm}
\newlength{\sra@lineheight}
\setlength{\sra@lineheight}{\textheight}
\divide\sra@lineheight by 40\relax
\newcommand{\sra@normalbaselineskip}{\sra@lineheight}
\let\sra@original@normalsize\normalsize
\renewcommand{\normalsize}{%
  \sra@original@normalsize
  \@setfontsize\normalsize{10.5pt}{\sra@normalbaselineskip}%
}
\normalfont\normalsize
\settoheight{\topskip}{\strut}
\newlength{\sra@fullwidth}
\ifLuaTeX
  \setlength{\sra@fullwidth}{1\zw}
\else
  \setlength{\sra@fullwidth}{1zw}
\fi
\newlength{\sra@letterspacing}
\setlength{\sra@letterspacing}{\dimexpr\textwidth-43\sra@fullwidth-0.01pt\relax}
\divide\sra@letterspacing by 42\relax
\ifLuaTeX
  \ltjsetparameter{kanjiskip=\the\sra@letterspacing\space plus 0.01pt}
\else
  \kanjiskip=\the\sra@letterspacing\space plus 0.01pt\relax
\fi
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\pagestyle{empty}
\raggedbottom

\newcommand{\sra@englishtitle}{}
\newcommand{\sra@studentid}{}
\newcommand{\sra@supervisor}{}
\newcommand{\sra@college}{鈴鹿工業高等専門学校専攻科}
\newcommand{\sra@department}{総合イノベーション工学専攻}
\date{}

\newcommand{\englishtitle}[1]{\gdef\sra@englishtitle{#1}}
\newcommand{\studentid}[1]{\gdef\sra@studentid{#1}}
\newcommand{\supervisor}[1]{\gdef\sra@supervisor{#1}}
\newcommand{\college}[1]{\gdef\sra@college{#1}}
\newcommand{\department}[1]{\gdef\sra@department{#1}}

\newcommand{\sra@titlefield}[2]{%
  \vbox{%
    \normalfont\normalsize
    \lineskiplimit=0pt
    \raggedright
    \settowidth{\hangindent}{#1\quad}%
    \noindent\strut#1\quad#2\strut\par
  }%
  \kern-0.7mm
  \hrule height 0.3pt
  \kern\dimexpr0.7mm-0.3pt\relax
}

\renewcommand{\maketitle}{%
  \par
  \thispagestyle{empty}%
  \vbox{%
    \renewcommand{\sra@normalbaselineskip}{\sra@lineheight}%
    \normalfont\normalsize
    \offinterlineskip
    \kern7mm
    \hbox to \textwidth{\hfil\strut 特\enspace 別\enspace 研\enspace 究\enspace 論\enspace 文\enspace 要\enspace 旨\hfil}%
    \vskip\sra@lineheight
    \sra@titlefield{標題}{\@title}%
    \vskip\sra@lineheight
    \sra@titlefield{英文標題}{\sra@englishtitle}%
    \vskip\sra@lineheight
    \hbox{\strut\sra@college\quad\sra@department
      \ifx\@date\@empty\else\qquad\@date 修了\fi}%
    \hbox{\strut\hspace{67mm}\makebox[29mm][l]{\sra@studentid}氏名\quad\@author}%
    \hbox{\strut 指導教員\quad\sra@supervisor}%
  }%
  \nobreak\vskip\sra@lineheight
  \renewcommand{\sra@normalbaselineskip}{18pt}%
  \normalsize
  \@afterheading
}

\renewcommand{\figurename}{図}
\renewcommand{\tablename}{表}

\endinput