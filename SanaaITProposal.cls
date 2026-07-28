% SanaaITProposal.cls
% Reusable Sana'a University research-proposal class
% Engine: XeLaTeX
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{SanaaITProposal}[2026/07/27 v1.3 Sana'a University IT Proposal Class]

\LoadClass[12pt,a4paper,oneside]{report}

\RequirePackage{iftex}
\ifPDFTeX
  \ClassError{SanaaITProposal}
    {This template requires XeLaTeX}
    {In VS Code use the included recipe: Sanaa IT Proposal - XeLaTeX.}
\fi

\RequirePackage[a4paper,top=2.40cm,bottom=2.35cm,left=2.70cm,right=2.40cm,
  headheight=34pt,headsep=18pt,footskip=31pt]{geometry}
\RequirePackage{fontspec}
\RequirePackage{polyglossia}
\setdefaultlanguage{english}
\setotherlanguage{arabic}

% Compatibility fix for MiKTeX/LaTeX 2026-06-01 with bidi 26.01.08.
% That bidi release still places \UseMathForPositioningText before the
% math shift used internally by tabular environments, while the 2026-06
% LaTeX kernel no longer defines the helper in non-tagged documents.
% In a normal (non-tagged) document its intended fallback is a no-op.
\makeatletter
\@ifundefined{UseMathForPositioningText}{%
  \let\UseMathForPositioningText\@empty
}{}
\makeatother

\defaultfontfeatures{Ligatures=TeX,Scale=MatchLowercase}

% The fonts are loaded from the TeX distribution by file name, not from Windows.
% Required packages: newtx and amiri.
\setmainfont{TeXGyreTermesX-Regular.otf}[
  BoldFont=TeXGyreTermesX-Bold.otf,
  ItalicFont=TeXGyreTermesX-Italic.otf,
  BoldItalicFont=TeXGyreTermesX-BoldItalic.otf
]
\newfontfamily\titlefont{TeXGyreTermesX-Regular.otf}[
  BoldFont=TeXGyreTermesX-Bold.otf,
  ItalicFont=TeXGyreTermesX-Italic.otf,
  BoldItalicFont=TeXGyreTermesX-BoldItalic.otf
]
\newfontfamily\arabicfont[
  Script=Arabic,
  Scale=1.06,
  BoldFont=Amiri-Bold.ttf,
  ItalicFont=Amiri-Italic.ttf,
  BoldItalicFont=Amiri-BoldItalic.ttf
]{Amiri-Regular.ttf}

\RequirePackage{microtype}
\RequirePackage{setspace}
\setstretch{1.28}
\setlength{\emergencystretch}{2em}
\hfuzz=2pt
\RequirePackage{graphicx}
\graphicspath{{assets/}}
\RequirePackage[table]{xcolor}
\definecolor{SUblue}{HTML}{0B4C94}
\definecolor{SUdarkblue}{HTML}{12366B}
\definecolor{SUred}{HTML}{C00000}
\definecolor{SUcyan}{HTML}{8FCBD8}
\definecolor{SUgreen}{HTML}{D8E6BC}
\definecolor{SUmaroon}{HTML}{5B1D1D}
\definecolor{SUpurple}{HTML}{7A497A}
\RequirePackage{tikz}
\RequirePackage[absolute,overlay]{textpos}
\textblockorigin{0mm}{0mm}
\usetikzlibrary{calc,shapes.geometric,positioning,arrows.meta,fit}
\RequirePackage{amsmath,amssymb}
\RequirePackage{array,booktabs,tabularx,longtable,multirow}
\RequirePackage{ragged2e}
\newcolumntype{L}{>{\RaggedRight\arraybackslash}X}
\newcolumntype{C}{>{\Centering\arraybackslash}X}
\newcolumntype{M}[1]{>{\RaggedRight\arraybackslash}p{#1}}
\RequirePackage{enumitem}
\setlist{nosep,leftmargin=1.7em}
\RequirePackage{float}
\RequirePackage[section]{placeins}
\RequirePackage{titlesec}
\titleformat{\section}{\bfseries\large\color{SUdarkblue}}{\thesection}{0.72em}{}
\titleformat{\subsection}{\bfseries\normalsize\color{black}}{\thesubsection}{0.62em}{}
\titleformat{\subsubsection}{\bfseries\normalsize\itshape}{\thesubsubsection}{0.60em}{}
\titlespacing*{\section}{0pt}{1.35em}{0.55em}
\titlespacing*{\subsection}{0pt}{1.05em}{0.38em}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{bookmark}
\RequirePackage{tocloft}
\RequirePackage{cite}

% ---------------- Metadata setters ----------------
\makeatletter
\def\SU@proposalTitle{Research Proposal Title}
\def\SU@studentName{Student Name}
\def\SU@supervisorName{Supervisor Name}
\def\SU@programName{Information Technology}
\def\SU@degreeName{Master's Degree in Information Technology}
\def\SU@departmentName{Information Technology Program}
\def\SU@facultyName{Faculty of Computer and Information Technology}
\def\SU@universityName{Sana'a University}
\def\SU@countryName{Republic of Yemen}
\def\SU@academicYear{2026/1448}
\def\SU@keywords{}
\def\SU@pdfsubject{Master's Research Proposal - Sana'a University}
\def\SU@arabicCountry{الجمهورية اليمنية}
\def\SU@arabicUniversity{جامعة صنعاء}
\def\SU@arabicPostgraduate{الدراسات العليا والبحث العلمي}
\def\SU@arabicFaculty{كلية الحاسوب وتكنولوجيا المعلومات}

\newcommand{\ProposalTitle}[1]{\gdef\SU@proposalTitle{#1}}
\newcommand{\StudentName}[1]{\gdef\SU@studentName{#1}}
\newcommand{\SupervisorName}[1]{\gdef\SU@supervisorName{#1}}
\newcommand{\ProgramName}[1]{\gdef\SU@programName{#1}}
\newcommand{\DegreeName}[1]{\gdef\SU@degreeName{#1}}
\newcommand{\DepartmentName}[1]{\gdef\SU@departmentName{#1}}
\newcommand{\FacultyName}[1]{\gdef\SU@facultyName{#1}}
\newcommand{\UniversityName}[1]{\gdef\SU@universityName{#1}}
\newcommand{\CountryName}[1]{\gdef\SU@countryName{#1}}
\newcommand{\AcademicYear}[1]{\gdef\SU@academicYear{#1}}
\newcommand{\ProposalKeywords}[1]{\gdef\SU@keywords{#1}}
\newcommand{\PDFSubject}[1]{\gdef\SU@pdfsubject{#1}}
\newcommand{\ArabicCountryName}[1]{\gdef\SU@arabicCountry{#1}}
\newcommand{\ArabicUniversityName}[1]{\gdef\SU@arabicUniversity{#1}}
\newcommand{\ArabicPostgraduateName}[1]{\gdef\SU@arabicPostgraduate{#1}}
\newcommand{\ArabicFacultyName}[1]{\gdef\SU@arabicFaculty{#1}}

\AtBeginDocument{%
  \hypersetup{
    pdftitle={\SU@proposalTitle},
    pdfauthor={\SU@studentName},
    pdfsubject={\SU@pdfsubject},
    pdfkeywords={\SU@keywords}
  }%
}

% ---------------- Caption, header, and footer ----------------
% Local caption formatting avoids class-detection warnings from the caption package.
\long\def\@makecaption#1#2{%
  \vskip\abovecaptionskip
  \sbox\@tempboxa{\small\textbf{#1:} #2}%
  \ifdim \wd\@tempboxa >\hsize
    {\small\textbf{#1:} #2\par}%
  \else
    \global\@minipagefalse
    \hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
  \fi
  \vskip\belowcaptionskip
}

\newcommand{\SU@header}{%
  \vbox{%
    \hbox to\textwidth{\hfil\small\color{SUdarkblue}\leftmark}%
    \vskip5.5pt
    \hrule height 1.15pt width \textwidth
    \vskip1.5pt
    {\color{black!45}\hrule height .35pt width \textwidth}%
  }%
}
\newcommand{\SU@footer}{%
  \begin{tikzpicture}[baseline=-0.55ex]
    \draw[gray!70,line width=.45pt] (-4.45,0)--(-.50,0);
    \draw[gray!70,line width=.45pt] (.50,0)--(4.45,0);
    \node[draw=gray!70,rounded corners=3pt,fill=white,
      minimum width=.78cm,minimum height=.56cm,font=\small] at (0,0) {\thepage};
  \end{tikzpicture}%
}
\def\ps@sanaa{%
  \let\@mkboth\markboth
  \def\@oddhead{\SU@header}%
  \let\@evenhead\@oddhead
  \def\@oddfoot{\hfil\SU@footer\hfil}%
  \let\@evenfoot\@oddfoot
}
\let\ps@plain\ps@sanaa
\pagestyle{sanaa}

% ---------------- Front-matter helpers ----------------
\renewcommand{\cftchapfont}{\bfseries\color{SUdarkblue}}
\renewcommand{\cftchappagefont}{\bfseries\color{SUdarkblue}}
\renewcommand{\cftsecfont}{\normalfont}
\setlength{\cftbeforechapskip}{7pt}
\setlength{\cftbeforesecskip}{1pt}
\setlength{\cftchapnumwidth}{3.1em}
\newcommand{\SU@starttoc}[1]{\@starttoc{#1}}

\newcommand{\frontmatter}{%
  \clearpage
  \pagenumbering{Roman}
  \setcounter{page}{1}
}
\newcommand{\mainmatter}{%
  \clearpage
  \pagenumbering{arabic}
  \setcounter{page}{1}
}
\newcommand{\proposalfrontheading}[1]{%
  \markboth{#1}{#1}%
  \vspace*{0.35cm}%
  {\color{SUdarkblue}\bfseries\LARGE #1\par}%
  \vspace{0.15cm}%
  {\noindent\color{SUmaroon}\rule{\textwidth}{1.1pt}\par}%
  \vspace{0.70cm}%
}
\newcommand{\proposalcontents}{%
  \proposalfrontheading{Contents}%
  \SU@starttoc{toc}%
  \clearpage
}
\newcommand{\proposallistofTables}{%
  \proposalfrontheading{List of Tables}%
  \SU@starttoc{lot}%
  \clearpage
}
\newcommand{\proposallistofFigures}{%
  \proposalfrontheading{List of Figures}%
  \SU@starttoc{lof}%
  \clearpage
}

% ---------------- Cover page ----------------
% Absolute text blocks use fixed physical page coordinates and do not depend
% on auxiliary position data. The cover is therefore complete on pass 1.
\newcommand{\makeproposalcover}{%
\begin{titlepage}
\thispagestyle{empty}

\begin{textblock*}{67.5mm}(7mm,8.5mm)
  \centering
  {\titlefont\bfseries\itshape\large \SU@countryName\par}\vspace{1mm}
  {\titlefont\bfseries\Large \SU@universityName\par}\vspace{1.1mm}
  {\color{SUblue}\bfseries\small Postgraduate Studies \& Scientific Research\par}
  {\color{SUblue}\bfseries\small \SU@facultyName\par}
\end{textblock*}

\begin{textblock*}{41mm}(84.5mm,6.2mm)
  \centering
  {\arabicfont\fontsize{16}{21}\selectfont\textarabic{بسم الله الرحمن الرحيم}\par}\vspace{0.5mm}
  \includegraphics[width=23.5mm]{sana_university_logo.png}
\end{textblock*}

\begin{textblock*}{67.5mm}(135.5mm,8.5mm)
  \centering
  {\arabicfont\bfseries\large\textarabic{\SU@arabicCountry}\par}\vspace{1mm}
  {\arabicfont\bfseries\Large\textarabic{\SU@arabicUniversity}\par}\vspace{1.1mm}
  {\arabicfont\color{SUblue}\bfseries\small\textarabic{\SU@arabicPostgraduate}\par}
  {\arabicfont\color{SUblue}\bfseries\small\textarabic{\SU@arabicFaculty}\par}
\end{textblock*}

\begin{textblock*}{183mm}(13.5mm,53.5mm)
  \begin{tikzpicture}[x=1mm,y=1mm,baseline=(current bounding box.center)]
    \draw[line width=.8pt] (0,0)--(183,0);
    \node[diamond,fill=black,inner sep=2.15pt] at (0,0) {};
    \node[diamond,fill=black,inner sep=2.15pt] at (183,0) {};
  \end{tikzpicture}
\end{textblock*}

\begin{textblock*}{180mm}(15mm,59.5mm)
  \centering\color{black}\bfseries\LARGE The Master's Research Proposal with Title:
\end{textblock*}

\begin{textblock*}{173mm}(18.5mm,72.5mm)
  \centering\titlefont\bfseries\fontsize{22}{28}\selectfont\color{SUred}\SU@proposalTitle
\end{textblock*}

\begin{textblock*}{180mm}(15mm,112.5mm)
  \centering\color{black}\bfseries\Large Submitted to
\end{textblock*}

\begin{textblock*}{182mm}(14mm,121mm)
  \centering\color{black}\Large \SU@departmentName\\\SU@facultyName, \SU@universityName
\end{textblock*}

\begin{textblock*}{155mm}(27.5mm,138.5mm)
  \centering\color{black}\bfseries\Large In Partial Fulfillment of the Requirements for the\\\SU@degreeName
\end{textblock*}

\begin{textblock*}{60mm}(75mm,162.5mm)
  \centering\color{black}\bfseries\Large By:
\end{textblock*}

\begin{textblock*}{160mm}(25mm,170.5mm)
  \centering\titlefont\bfseries\LARGE\color{SUdarkblue}\SU@studentName
\end{textblock*}

\begin{textblock*}{80mm}(65mm,186.5mm)
  \centering\color{black}\bfseries\Large Supervisor:
\end{textblock*}

\begin{textblock*}{160mm}(25mm,194.8mm)
  \centering\titlefont\bfseries\LARGE\color{SUdarkblue}\SU@supervisorName
\end{textblock*}

\begin{textblock*}{60mm}(75mm,278.5mm)
  \centering\color{black}\Large\SU@academicYear
\end{textblock*}

\null
\end{titlepage}%
}

% ---------------- Decorative chapter page ----------------
% The ornaments are placed with physical page coordinates, so they are not
% mirrored or displaced while the TOC page count is still stabilizing.
\newcommand{\SU@chaptercorners}{%
  \begin{textblock*}{32mm}(169mm,9mm)
    \begin{tikzpicture}[x=1mm,y=1mm,baseline=(current bounding box.north)]
      \draw[line width=1.1pt] (0,0)--(32,0);
      \draw[line width=1.1pt] (32,0)--(32,-32);
      \draw[SUpurple!45,line width=.7pt] (9,0.3)--(32,0.3);
      \draw[SUpurple!35,line width=.7pt] (31.7,0)--(31.7,-23);
    \end{tikzpicture}
  \end{textblock*}%
  \begin{textblock*}{32mm}(9mm,256mm)
    \begin{tikzpicture}[x=1mm,y=1mm,baseline=(current bounding box.north)]
      \draw[line width=1.1pt] (0,0)--(0,-32);
      \draw[line width=1.1pt] (0,-32)--(32,-32);
      \draw[SUpurple!35,line width=.7pt] (0.3,-9)--(0.3,-32);
      \draw[SUpurple!45,line width=.7pt] (0,-31.7)--(23,-31.7);
    \end{tikzpicture}
  \end{textblock*}%
}

\newcommand{\proposalchapter}[1]{%
  \clearpage
  \refstepcounter{chapter}%
  \addcontentsline{toc}{chapter}{Chapter \thechapter: #1}%
  \chaptermark{Chapter \thechapter. #1}%
  \thispagestyle{empty}%
  \SU@chaptercorners
  \vspace*{0.34\textheight}%
  \begin{center}
    {\titlefont\bfseries\fontsize{34}{40}\selectfont\color{SUred}Chapter \thechapter\par}
    \vspace{0.50em}
    {\titlefont\bfseries\fontsize{31}{37}\selectfont\color{SUred}#1\par}
    \vspace{0.38cm}
    \includegraphics[width=.57\textwidth]{chapter_flourish.png}
  \end{center}
  \clearpage
  \addtocounter{page}{-1}% Chapter separator pages are not counted, matching the sample.
  \markboth{Chapter \thechapter. #1}{Chapter \thechapter. #1}%
  \begin{center}
    {\titlefont\bfseries\LARGE\color{SUdarkblue}Chapter \thechapter. #1\par}
  \end{center}
  \vspace{0.72cm}%
}

\newcommand{\proposalreferences}[1]{%
  \clearpage
  \markboth{References}{References}%
  \addcontentsline{toc}{chapter}{References}%
  \proposalfrontheading{References}%
  \list{\@biblabel{\@arabic\c@enumiv}}%
    {\settowidth\labelwidth{\@biblabel{99}}%
     \leftmargin\labelwidth
     \advance\leftmargin\labelsep
     \usecounter{enumiv}%
     \let\p@enumiv\@empty
     \renewcommand\theenumiv{\@arabic\c@enumiv}}%
  \sloppy
  \clubpenalty4000
  \widowpenalty4000
  \input{#1}%
  \endlist
}

\makeatother
