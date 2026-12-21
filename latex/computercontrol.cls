\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{computercontrol}[2026/12/21 v0.1 Editable Computer Control Technology third edition reconstruction]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax
\LoadClass[UTF8,scheme=plain,fontset=none,twoside,openany]{ctexbook}
\RequirePackage{iftex}\RequireXeTeX
\RequirePackage{geometry,etoolbox,amsmath,amssymb,graphicx,array,tabularx,booktabs,enumitem,pifont,multicol,tikz,xcolor,xparse}
\RequirePackage[hidelinks,bookmarksopen,bookmarksnumbered=false,unicode,pdfpagelabels]{hyperref}
\RequirePackage{bookmark}
\usetikzlibrary{calc,arrows.meta,positioning,shapes.misc,patterns,decorations.pathmorphing,backgrounds}
\geometry{paperwidth=184mm,paperheight=260mm,inner=10mm,outer=10mm,top=23.25mm,bottom=10.6mm}
\IfFontExistsTF{SimSun}{
 \setCJKmainfont[BoldFont=SimHei,ItalicFont=KaiTi]{SimSun}
 \setCJKsansfont{SimHei}\setCJKmonofont{SimSun}
 \newCJKfontfamily\ControlHeadingCJK{SimHei}
 \newCJKfontfamily\ControlStrongCJK[FakeBold=1.20]{SimHei}
 \newCJKfontfamily\ControlCoverTitleCJK[FakeBold=3.65]{SimHei}
 \newCJKfontfamily\ControlKaiCJK{KaiTi}
}{
 \setCJKmainfont[BoldFont=FandolSong-Bold.otf,ItalicFont=FandolKai-Regular.otf]{FandolSong-Regular.otf}
 \setCJKsansfont{FandolHei-Regular.otf}\setCJKmonofont{FandolFang-Regular.otf}
 \newCJKfontfamily\ControlHeadingCJK{FandolHei-Regular.otf}
 \newCJKfontfamily\ControlStrongCJK{FandolHei-Bold.otf}
 \newCJKfontfamily\ControlCoverTitleCJK{FandolHei-Bold.otf}
 \newCJKfontfamily\ControlKaiCJK{FandolKai-Regular.otf}
}
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\setmainfont{TeX Gyre Termes}}
\IfFontExistsTF{Arial}{\setsansfont{Arial}}{\setsansfont{TeX Gyre Heros}}
\IfFontExistsTF{Consolas}{\setmonofont{Consolas}}{\setmonofont{Latin Modern Mono}}
\IfFileExists{STIXTwoMath-Regular.otf}{\RequirePackage{unicode-math}\setmathfont{STIXTwoMath-Regular.otf}}{}
\definecolor{ControlRose}{HTML}{C95562}
\definecolor{ControlRoseSoft}{HTML}{C9747D}
\definecolor{ControlRule}{HTML}{CA7D87}
\definecolor{ControlPetal}{HTML}{E9A0A3}
\definecolor{ControlFaint}{HTML}{F4D8DA}
\definecolor{ControlPale}{HTML}{FBECEE}
\definecolor{ControlInk}{HTML}{292929}
\definecolor{ControlGraph}{HTML}{252525}
\hypersetup{pdftitle={计算机控制技术（第3版）},pdfauthor={于海生等},bookmarksdepth=5}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}
\setlength\parindent{2\ccwd}
\setlength\parskip{0pt}
\setlength\emergencystretch{1.6em}
\flushbottom
\renewcommand\normalsize{\@setfontsize\normalsize{11.05bp}{16.12bp}%
 \abovedisplayskip=4.2bp plus 1.5bp minus 1.8bp\belowdisplayskip=4.2bp plus 1.5bp minus 1.8bp
 \abovedisplayshortskip=3.5bp plus 1bp\belowdisplayshortskip=3.5bp plus 1bp}
\AtBeginDocument{\pagestyle{empty}\normalsize\color{ControlInk}}
\newcommand\bookterm[1]{{\ControlKaiCJK#1}}
\newcommand\bookpace[1]{\fontsize{11.05bp}{#1bp}\selectfont}
\newcommand\bookturn{\par\clearpage}
\newcommand\bookpage[1]{\ifnum\value{page}=#1\relax\else
 \ClassError{computercontrol}{Expected printed folio #1, got \thepage}{Set only the first independent sample page. In the complete edition find the extra or missing physical page.}\fi}
\newif\ifcc@body
\newif\ifcc@toc
\newif\ifcc@opening
\cc@bodytrue
\def\cc@title{计算机控制技术}
\def\cc@head{\cc@title\quad 第\,3\,版}
\def\cc@oddhead{\cc@head}
\newcommand\bookchapterstate[1]{\gdef\cc@oddhead{第\,\thechapter\,章\qquad#1}}
\newcommand\bookfrontmatter{\bookturn\global\cc@bodyfalse\global\cc@tocfalse
 \pagenumbering{Roman}\hypersetup{pageanchor=false}}
\newcommand\bookmainmatter{\bookturn\global\cc@tocfalse\global\cc@bodytrue
 \pagenumbering{arabic}\hypersetup{pageanchor=true}}
\newcommand\bookbackmatter{\bookturn\global\cc@tocfalse\global\cc@bodyfalse
 \hypersetup{pageanchor=false}}
\newcommand\bookbookmarkmodule[2]{\thispdfpagelabel{#1}\pdfbookmark[0]{#1}{#2}}
\newcommand\bookfrontcanvas[3]{\bookturn\bookbookmarkmodule{#1}{#2}%
 \null\begin{tikzpicture}[remember picture,overlay,x=1mm,y=-1mm]
 \begin{scope}[shift={(current page.north west)}]#3\end{scope}
 \end{tikzpicture}\par\bookturn}
\newcommand\bookring[5]{\begin{scope}[shift={(#1,#2)}]
 \foreach \arc in {0,#5,...,359}{\draw[#4,line width=.26mm,line cap=round]
 (\arc:#3)--(\arc:{#3+1.8});}
 \end{scope}}
\NewDocumentCommand \bookfrontmotif { O{156} O{38} m }{%
 \begin{tikzpicture}[remember picture,overlay,x=1mm,y=-1mm]
 \begin{scope}[shift={(current page.north west)}]
 \bookring{29}{-14}{34}{ControlPale!57}{2}
 \bookring{87}{-15}{42}{ControlFaint!31}{2}
 \bookring{146}{-11}{34}{ControlPale!58}{2}
 \bookring{#1}{#2}{16.9}{ControlFaint!75}{3}
 \node[anchor=center,inner sep=0pt,text=ControlRose,font=\ControlStrongCJK\fontsize{18bp}{18bp}\selectfont]
   at(#1,#2){#3};
 \end{scope}
 \end{tikzpicture}}
\newcommand\cc@chapterdecor[2]{%
 \begin{tikzpicture}[remember picture,overlay,x=1mm,y=-1mm]
 \begin{scope}[shift={(current page.north west)}]
  \fill[ControlPetal!65!ControlRose] (0,24.6) rectangle(8.3,62.0);
  \begin{scope}
   \foreach \y in {29.4,39.9}{%
    \begin{scope}[shift={(16.6,\y)}]
     \foreach \arc in {0,9,...,357}{\draw[ControlFaint!82,line width=.18mm]
      (\arc:3.77)--(\arc:4.73);}
    \end{scope}}
  \end{scope}
  \node[anchor=base west,inner sep=0pt,outer sep=0pt,text=ControlRose,
        font=\ControlStrongCJK\sffamily\fontsize{17.5bp}{19.5bp}\selectfont]
    at(11.8,54.3){第\,#1\,章\qquad #2};
  \foreach \x in {12.8,14.95,...,176}{%
    \draw[ControlFaint!78,line width=.36mm,line cap=round]
    (\x,58.6)--(\x,61.4);}
 \end{scope}
 \end{tikzpicture}}
\newcommand\cc@tabtop{%
 \ifcc@toc 30.6\else
 \ifcase\value{chapter} 29.7\or 29.7\or 55.4\or 81.3\or 107.0\or 132.8%
     \or 158.5\or 184.2\or 210.0\or 236.7\else 236.7\fi\fi}
\newcommand\cc@runningfurniture{%
 \begin{tikzpicture}[remember picture,overlay,x=1mm,y=-1mm]
 \begin{scope}[shift={(current page.north west)}]
 \edef\cc@Y{\cc@tabtop}
 \draw[ControlRule!72,line width=.28bp] (9.8,17.7)--(174.2,17.7);
 \ifodd\value{page}
  \node[anchor=base east,inner sep=0pt,outer sep=0pt,text=ControlRoseSoft,
   font=\ControlHeadingCJK\sffamily\fontsize{9.1bp}{10bp}\selectfont]
   at(174.2,16.3){\ifcc@toc 目\qquad 录\else\cc@oddhead\fi};
  \path[fill=ControlPetal,rounded corners=1.65mm] (174.7,\cc@Y)
    rectangle(185.8,{\cc@Y+7.15});
  \fill[ControlPetal] (181,\cc@Y) rectangle(184,{\cc@Y+7.15});
  \node[anchor=center,inner sep=0pt,font=\sffamily\fontsize{9.6bp}{10bp}\selectfont,text=ControlInk]
   at(179.35,{\cc@Y+3.66}){\thepage};
 \else
  \node[anchor=base west,inner sep=0pt,outer sep=0pt,text=ControlRoseSoft,
   font=\ControlHeadingCJK\sffamily\fontsize{9.1bp}{10bp}\selectfont]
   at(9.8,16.3){\cc@head};
  \path[fill=ControlPetal,rounded corners=1.65mm] (-1.8,\cc@Y)
    rectangle(9.3,{\cc@Y+7.15});
  \fill[ControlPetal] (0,\cc@Y) rectangle(3,{\cc@Y+7.15});
  \node[anchor=center,inner sep=0pt,font=\sffamily\fontsize{9.6bp}{10bp}\selectfont,text=ControlInk]
   at(4.65,{\cc@Y+3.66}){\thepage};
 \fi
 \end{scope}\end{tikzpicture}}
\AddToHook{shipout/foreground}[computercontrol/furniture]{%
 \ifcc@opening\else
  \ifcc@body\cc@runningfurniture\else\ifcc@toc\cc@runningfurniture\fi\fi
 \fi}
\AddToHook{shipout/after}[computercontrol/resetopening]{\global\cc@openingfalse}
\newcounter{bookmajor}[subsection]
\newcounter{bookparen}[bookmajor]
\newcounter{bookcirc}
\newcounter{bookstep}
\newcounter{bookexample}[chapter]
\newcounter{bookexercise}[chapter]
\newcounter{bookfigpart}[figure]
\renewcommand\thefigure{\thechapter-\arabic{figure}}
\renewcommand\thetable{\thechapter-\arabic{table}}
\renewcommand\theequation{\thechapter-\arabic{equation}}
\renewcommand\thebookexample{\thechapter-\arabic{bookexample}}
\renewcommand\thebookexercise{\thechapter-\arabic{bookexercise}}
\renewcommand\thebookfigpart{\thefigure\alph{bookfigpart}}
\providecommand\theHbookmajor{}
\providecommand\theHbookparen{}
\providecommand\theHbookexample{}
\providecommand\theHbookexercise{}
\providecommand\theHbookfigpart{}
\renewcommand\theHbookmajor{\theHsubsection.\arabic{bookmajor}}
\renewcommand\theHbookparen{\theHbookmajor.\arabic{bookparen}}
\renewcommand\theHbookexample{\theHchapter.\arabic{bookexample}}
\renewcommand\theHbookexercise{\theHchapter.\arabic{bookexercise}}
\renewcommand\theHbookfigpart{\theHfigure.\arabic{bookfigpart}}
\newcommand\cc@mark[1]{\ifstrempty{#1}{}{\label{#1}}}
\newcommand\bookmarklocal[1]{\phantomsection\cc@mark{#1}}
\newcommand\bookref[2]{\ifcsname r@#1\endcsname\hyperref[#1]{#2}\else#2\fi}
\newcommand\cc@tocrefback[1]{\ifcsname r@ccContents\endcsname\hyperref[ccContents]{#1}\else#1\fi}
\newcommand\bookchapter[2]{%
 \par\refstepcounter{chapter}\cc@mark{#2}\bookchapterstate{#1}
 \addcontentsline{toc}{chapter}{\protect\numberline{第\,\thechapter\,章}#1}%
 \global\cc@openingtrue
 \cc@chapterdecor{\thechapter}{\cc@tocrefback{#1}}%
 \par\nobreak\vspace*{55.8mm}\par}
\newcommand\booksection[2]{%
 \par\smallskip\refstepcounter{section}\cc@mark{#2}%
 \setcounter{bookmajor}{0}\setcounter{bookparen}{0}%
 \addcontentsline{toc}{section}{\protect\numberline{\thesection}#1}%
 \begingroup\color{ControlRule}\hrule height .46bp\endgroup
 \nobreak\vskip2.30mm
 \nointerlineskip\noindent\makebox[\linewidth][c]{%
 \color{ControlRose}\bfseries\fontsize{13.85bp}{16bp}\selectfont
 \thesection\qquad #1}\par\nobreak\vskip2.43mm
 \begingroup\color{ControlRule}\hrule height .46bp\endgroup
 \nobreak\vskip4.65mm}
\newcommand\booksubsection[2]{%
 \par\addvspace{2.6mm}\refstepcounter{subsection}\cc@mark{#2}%
 \addcontentsline{toc}{subsection}{\protect\numberline{\thesubsection}#1}%
 \noindent{\color{ControlRoseSoft}\ControlHeadingCJK\sffamily
  \fontsize{12.0bp}{15.5bp}\selectfont\thesubsection\quad#1}\par\nobreak\vskip2.3mm}
\newcommand\cc@smallheading[4]{%
 \par\noindent\hspace*{2\ccwd}{\color{ControlRoseSoft}\ControlStrongCJK#2\enspace #1}\par\nobreak%
 \ifcc@outlineparts\ifstrempty{#3}{}{\bookmark[level=#4,dest=\@currentHref]{#2\space #1}}\fi}
\newif\ifcc@outlineparts
\cc@outlinepartstrue
\newcommand\bookmajoritem[2]{%
 \refstepcounter{bookmajor}\cc@mark{#2}%
 \cc@smallheading{#1}{{\bfseries\arabic{bookmajor}.}}{#2}{3}}
\newcommand\bookparenitem[2]{%
 \refstepcounter{bookparen}\cc@mark{#2}%
 \cc@smallheading{#1}{\textnormal{（\arabic{bookparen}）}}{#2}{\ifnum\value{bookmajor}>0 4\else 3\fi}}
\newcommand\bookmajorstart{\setcounter{bookmajor}{0}\setcounter{bookparen}{0}}
\newcommand\bookparenstart{\setcounter{bookparen}{0}}
\newcommand\bookcircstart{\setcounter{bookcirc}{0}}
\newcommand\bookstepstart{\setcounter{bookstep}{0}}
\IfFontExistsTF{Segoe UI Symbol}{%
 \newfontfamily\ControlCircleFont{Segoe UI Symbol}
 \newcommand\bookcircle[1]{\ifnum#1<11{\ControlCircleFont\symbol{\numexpr9311+#1\relax}}\else(#1)\fi}
}{%
 \newcommand\bookcircle[1]{\ifnum#1<11\ding{\numexpr171+#1\relax}\else(#1)\fi}
}
\newcommand\bookcircitem[1]{\par\stepcounter{bookcirc}\bookmarklocal{#1}%
 \leavevmode\bookcircle{\value{bookcirc}}\enspace\ignorespaces}
\newcommand\bookstepitem[1]{\par\stepcounter{bookstep}\bookmarklocal{#1}%
 \leavevmode\arabic{bookstep}）\enspace\ignorespaces}
\newcommand\bookhang[2]{\par\hangindent=#1\hangafter=1\noindent#2\par}
\ExplSyntaxOn
\seq_new:N \l_cc_reference_seq
\NewDocumentCommand \booklabelnumber { m }
 {
  \regex_extract_once:nnNTF
     { \A [a-zA-Z]+ ([0-9]{2}) ([0-9]{2,3}) ([a-z]?) \Z }
     {#1} \l_cc_reference_seq
     {
       \int_eval:n{\seq_item:Nn \l_cc_reference_seq{2}}-
       \int_eval:n{\seq_item:Nn \l_cc_reference_seq{3}}
       \seq_item:Nn \l_cc_reference_seq{4}
     } { }
 }
\ExplSyntaxOff
\newcommand\cc@displayref[5]{%
 \ifcsname r@#3\endcsname
  \hyperref[#3]{#1#2\ref*{#3}#5}%
 \else
  #1#2\ifstrempty{#4}{\booklabelnumber{#3}}{#4}#5%
 \fi}
\NewDocumentCommand \bookfigref { m O{} }{\cc@displayref{图}{\nobreakspace}{#1}{#2}{}}
\NewDocumentCommand \booktabref { m O{} }{\cc@displayref{表}{\nobreakspace}{#1}{#2}{}}
\NewDocumentCommand \bookeqref  { m O{} }{\cc@displayref{}{（}{#1}{#2}{）}}
\NewDocumentCommand \bookexref  { m O{} }{\cc@displayref{例}{\nobreakspace}{#1}{#2}{}}
\newcommand\cc@figcaptiontext[1]{%
 {\color{ControlRoseSoft}\fontsize{9.2bp}{12.1bp}\selectfont
 图\,\thefigure\quad#1}}
\newcommand\cc@tabcaptiontext[1]{%
 {\ControlHeadingCJK\sffamily\fontsize{9.2bp}{11.9bp}\selectfont
 表\,\thetable\quad#1}}
\newcommand\bookfigurestart[1]{\refstepcounter{figure}\cc@mark{#1}}
\newcommand\bookfigurecaption[1]{%
 \par\nobreak\vspace{1.0mm}\noindent\makebox[\linewidth][c]{\cc@figcaptiontext{#1}}\par}
\newcommand\booksubcaption[1]{%
 \refstepcounter{bookfigpart}\cc@mark{#1}%
 {\fontsize{8.85bp}{11bp}\selectfont\alph{bookfigpart}）}}
\newenvironment{bookfigure}[2]{%
 \par\smallskip\bookfigurestart{#1}%
 \def\cc@figtitle{#2}%
 \renewcommand\baselinestretch{1}\centering\noindent\ignorespaces
}{%
 \par\bookfigurecaption{\cc@figtitle}\par\smallskip}
\newenvironment{booktable}[2]{%
 \par\smallskip\refstepcounter{table}\cc@mark{#1}%
 \centering\noindent\cc@tabcaptiontext{#2}\par\nobreak\vspace{1mm}%
 \fontsize{9.65bp}{13.05bp}\selectfont
 \setlength\tabcolsep{3.1mm}\setlength\arrayrulewidth{.34bp}\renewcommand\arraystretch{1.12}%
 \ignorespaces
}{\par\smallskip}
\newcommand\booktablecaption[2]{\par\refstepcounter{table}\cc@mark{#1}%
 \noindent\makebox[\linewidth][c]{\cc@tabcaptiontext{#2}}\par\nobreak}
\newcommand\booktablenote[1]{\par\noindent\hspace*{1.7em}{\fontsize{8.7bp}{11bp}\selectfont 注：#1}\par}
\newcommand\bookfigurenote[1]{\par\relax{\fontsize{8.7bp}{11bp}\selectfont#1}\par}
\newenvironment{bookexample}[1]{%
 \par\refstepcounter{bookexample}\cc@mark{#1}%
 \leavevmode\textcolor{ControlRose}{\bfseries 例\,\thebookexample}\quad\ignorespaces
}{\par}
\newenvironment{booksolution}{%
 \par\leavevmode\textcolor{ControlRoseSoft}{\bfseries 解}\quad\ignorespaces
}{\par}
\newenvironment{bookproof}{%
 \par\leavevmode\textcolor{ControlRoseSoft}{\bfseries 证}\quad\ignorespaces
}{\par}
\newenvironment{bookexercise}[1]{%
 \par\refstepcounter{bookexercise}\cc@mark{#1}%
 \leavevmode{\bfseries\thebookexercise}\quad\ignorespaces
}{\par}
\newcommand\bookchoices[4]{%
 \par\noindent\begin{tabularx}{\linewidth}{@{}X X@{}}
 (A)~#1 & (B)~#2\\ (C)~#3 & (D)~#4
 \end{tabularx}\par}
\newcommand\bookexerciseheading[1]{%
 \par\setcounter{bookexercise}{0}\bookmarklocal{#1}%
 \addcontentsline{toc}{section}{习题}%
 \noindent\makebox[\linewidth][c]{\ControlStrongCJK\color{ControlRose}\fontsize{13.7bp}{16bp}\selectfont 习\quad 题}\par\smallskip}
\newcommand\bookreferenceheading[1]{%
 \par\bookmarklocal{#1}\addcontentsline{toc}{chapter}{参考文献}%
 \gdef\cc@oddhead{参考文献}%
 \noindent\makebox[\linewidth][c]{\ControlStrongCJK\color{ControlRose}\fontsize{16bp}{18bp}\selectfont 参考文献}\par\medskip}
\newcommand\booktocprefaceentry{%
 \addtocontents{toc}{\protect\contentsline{ccpreface}{\protect\hyperlink{ccPreface.0}{前言}}{}{}}}
\newcommand\l@ccpreface[2]{%
 \par\noindent{\ControlHeadingCJK\color{ControlRose}\fontsize{11.4bp}{14bp}\selectfont #1}\par}
\renewcommand\l@chapter[2]{%
 \par\addvspace{3.05mm}%
 \begingroup\fontsize{11.10bp}{14.6bp}\selectfont
 \@dottedtocline{0}{0mm}{17.2mm}{\textcolor{ControlRose}{\ControlHeadingCJK#1}}{#2}%
 \endgroup\par\addvspace{2.35mm}}
\renewcommand\l@section[2]{%
 \@dottedtocline{1}{3.6mm}{8.5mm}{#1}{#2}}
\renewcommand\l@subsection[2]{%
 \@dottedtocline{2}{7.0mm}{11.6mm}{#1}{#2}}
\renewcommand\@pnumwidth{2.1em}
\renewcommand\@tocrmarg{2.85em}
\renewcommand\@dotsep{1.85}
\newcommand\bookmaketoc{%
 \bookturn\global\cc@toctrue\global\cc@openingtrue
 \bookbookmarkmodule{目录}{ccContentsFrame}\bookmarklocal{ccContents}%
 \bookfrontmotif[162.0][37.8]{目\qquad 录}\par\nobreak\vspace*{32.6mm}%
 \begingroup
  \setlength\columnsep{8.4mm}\setlength\multicolsep{0pt}%
  \fontsize{9.75bp}{14.25bp}\selectfont\setlength\parskip{0pt}%
  \begin{multicols*}{2}\@starttoc{toc}\end{multicols*}%
 \endgroup\bookturn\global\cc@tocfalse}
\tikzset{
 control wire/.style={draw=ControlGraph,line width=.48bp,line cap=round,line join=round},
 control arrow/.style={control wire,-{Stealth[length=1.4mm,width=.90mm]}},
 control block/.style={control wire,rectangle,minimum width=16mm,minimum height=7.2mm,
   inner sep=1.3mm,align=center,font=\fontsize{8.4bp}{10.2bp}\selectfont},
 control dashed/.style={control wire,dash pattern=on 3.0bp off 2.05bp},
 control graph label/.style={inner sep=.24mm,outer sep=.05mm,font=\fontsize{8.5bp}{10.2bp}\selectfont},
 control dot/.style={circle,fill=ControlGraph,inner sep=0pt,minimum size=1.05mm},
 control sum/.style={control wire,circle,minimum size=4mm,inner sep=0pt},
 control plot divider/.style={control wire,densely dashed,line width=.34bp},
 control plot curve/.style={control wire,line width=.55bp},
 control rgb border/.style={draw=ControlRule,line width=.38bp}
}
\endinput
