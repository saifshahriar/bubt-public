%% bubtproposal.cls
%% ---------------------------------------------------------------------------
%% A modular project-proposal document class for the Department of CSE, BUBT.
%%
%% Use it from a thin entry file:
%%
%%   \documentclass{bubtproposal}
%%   \bubtsetup{title = {My Project}, ...}
%%   \bubtmember{ID}{Name}{Section}{Intake}
%%   \begin{document}
%%   \bubtcover
%%   \input{sections/...}
%%   \end{document}
%%
%% This file owns layout, colours, metadata, and reusable table/figure
%% helpers. Keep project content in the entry file and in sections/.
%% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bubtproposal}[2026/11/18 v1.0 BUBT CSE project proposal]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,a4paper]{article}

% ---------------------------------------------------------------------------
% Page layout and typography
% ---------------------------------------------------------------------------
\RequirePackage[margin=23mm,top=21mm,bottom=20mm]{geometry}
\RequirePackage{array}
\RequirePackage[table]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{keyval}
\RequirePackage{expl3}

% Typography: New Computer Modern (serif) for text, sans, and mono.
% These are OpenType fonts, so the document must be built with LuaLaTeX
% or XeLaTeX; pdfLaTeX cannot load them.
\RequirePackage{newcomputermodern}

\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\setlength{\tabcolsep}{2mm}
\renewcommand{\arraystretch}{1.45}

% Section headings keep the article look, but the gap between a heading and
% the text below it is tightened from the 2.3ex default.
\renewcommand{\section}{\@startsection{section}{1}{\z@}%
  {-3.5ex \@plus -1ex \@minus -.2ex}%
  {1ex \@plus .1ex}%
  {\normalfont\Large\bfseries}}

\definecolor{headfill}{HTML}{E7EEF4}
\definecolor{boxfill}{HTML}{F4F7FA}
\definecolor{grid}{HTML}{D9D9D9}
\arrayrulecolor{grid}

% ---------------------------------------------------------------------------
% Diagrams
%
% TikZ is preloaded with the libraries needed to draw system architecture and
% database (ER) diagrams directly in a section file. Draw inline with a
% tikzpicture, or pass it to \bubtfigure{<caption>}{<tikz code>} for a
% numbered Figure caption.
%
%   positioning       relative placement: right=of ..., below=of ...
%   arrows.meta       arrow tips for data flow and table relations
%   shapes.geometric  cylinders and ellipses for data stores
%   shapes.multipart  multi-part nodes: a table box with a header row
%   fit, backgrounds  wrap nodes in a labelled layer box
%   calc              coordinate arithmetic for alignment
%   matrix            grid layouts for ER tables
% ---------------------------------------------------------------------------
\RequirePackage{tikz}
\usetikzlibrary{
  positioning,
  arrows.meta,
  shapes.geometric,
  shapes.multipart,
  fit,
  backgrounds,
  calc,
  matrix,
}

\RequirePackage[hidelinks]{hyperref}

% ---------------------------------------------------------------------------
% Proposal metadata
%
% Every key is optional; the defaults below reproduce the stock BUBT cover.
% Values containing commas must be wrapped in braces, e.g.
%   title = {Library Management System, v2}
% ---------------------------------------------------------------------------
\newcommand*{\bubt@title}{[Project Title]}
\newcommand*{\bubt@course}{Advanced Programming Lab}
\newcommand*{\bubt@coursecode}{[Course Code]}
\newcommand*{\bubt@semester}{[Semester]}
\newcommand*{\bubt@submissiondate}{[Day Month Year]}
\newcommand*{\bubt@teacher}{Mst. Aklima Khatun Akhi}
\newcommand*{\bubt@teachertitle}{Lecturer, Dept. of CSE}
\newcommand*{\bubt@department}{Department of Computer Science and Engineering}
\newcommand*{\bubt@university}{Bangladesh University of Business and Technology (BUBT)}
\newcommand*{\bubt@logo}{assets/bubt-logo.pdf}

\define@key{bubt}{title}{\renewcommand*{\bubt@title}{#1}}
\define@key{bubt}{course}{\renewcommand*{\bubt@course}{#1}}
\define@key{bubt}{course-code}{\renewcommand*{\bubt@coursecode}{#1}}
\define@key{bubt}{semester}{\renewcommand*{\bubt@semester}{#1}}
\define@key{bubt}{submission-date}{\renewcommand*{\bubt@submissiondate}{#1}}
\define@key{bubt}{teacher}{\renewcommand*{\bubt@teacher}{#1}}
\define@key{bubt}{teacher-title}{\renewcommand*{\bubt@teachertitle}{#1}}
\define@key{bubt}{department}{\renewcommand*{\bubt@department}{#1}}
\define@key{bubt}{university}{\renewcommand*{\bubt@university}{#1}}
\define@key{bubt}{logo}{\renewcommand*{\bubt@logo}{#1}}

% \bubtsetup{title = {...}, course = {...}, ...}
\newcommand*{\bubtsetup}[1]{\setkeys{bubt}{#1}}

% ---------------------------------------------------------------------------
% Team members
%
% \bubtmember{ID}{Full name}{Section}{Intake}
% Call once per student, before \bubtcover.
% ---------------------------------------------------------------------------
\newcommand*{\bubt@members}{}
\newcommand*{\bubtmember}[4]{%
  \g@addto@macro\bubt@members{#1 & #2 & #3 & #4 \\ \hline}%
}

% ---------------------------------------------------------------------------
% Reusable table helpers
%
%   \begin{bubttable}{|P{57.6mm}|P{97.6mm}|}
%     \bubthead{Item & Proposed Details}
%     \bubtrow{Application type & Desktop application}
%   \end{bubttable}
%
% P{<width>} is a ragged-right paragraph column of that width (array package).
% The environment shades the first row; \bubthead{...} bolds each cell in it.
% \bubtrow{...} ends a row and draws the grid line.
% ---------------------------------------------------------------------------
\newcolumntype{P}[1]{>{\raggedright\arraybackslash}p{#1}}
\newcommand*{\bubtrow}[1]{#1 \\ \hline}

\ExplSyntaxOn
\seq_new:N \l__bubt_head_seq
\cs_new:Npn \bubthead #1
  {
    \seq_set_split:Nnn \l__bubt_head_seq { & } {#1}
    \seq_set_map:NNn \l__bubt_head_seq \l__bubt_head_seq { \textbf{##1} }
    \seq_use:Nn \l__bubt_head_seq { & } \\ \hline
  }
\ExplSyntaxOff

\newenvironment{bubttable}[1]
  {%
    \par\noindent
    \begin{tabular}{#1}%
    \hline
    \rowcolor{headfill}%
  }
  {%
    \end{tabular}\par\smallskip
  }

% ---------------------------------------------------------------------------
% Figure helper
%
% \bubtfigure{<caption>}{<placeholder text>}      draws a placeholder box
% \bubtfigure[<image file>]{<caption>}{}          inserts a real diagram
% ---------------------------------------------------------------------------
\newcounter{bubtfigure}
\newcommand*{\bubtfigure}[3][]{%
  \begin{center}
    \if\relax\detokenize{#1}\relax
      \fcolorbox{grid}{boxfill}{%
        \parbox[c][38mm][c]{0.96\linewidth}{\centering #3}}%
    \else
      \includegraphics[width=\linewidth,height=45mm,keepaspectratio]{#1}%
    \fi
    \par\smallskip
    \stepcounter{bubtfigure}%
    {\small \figurename~\thebubtfigure. #2}%
  \end{center}%
}

% ---------------------------------------------------------------------------
% Cover page
% ---------------------------------------------------------------------------
\newcommand*{\bubtcover}{%
  \thispagestyle{empty}%
  \begin{center}
    \IfFileExists{\bubt@logo}{%
      \includegraphics[width=68bp]{\bubt@logo}%
    }{%
      \fbox{\parbox[c][85.669bp][c]{68bp}{%
        \centering\small Logo not found:\\[2pt]
        \texttt{\expandafter\detokenize\expandafter{\bubt@logo}}}}%
    }\par\smallskip
    {\Large\bfseries \bubt@university\par}
    {\large \bubt@department\par}
    \vspace{13mm}
    {\Huge\bfseries Project Proposal on\par}
    \smallskip
    {\LARGE\bfseries \bubt@title\par}
    \vspace{5mm}
    {\large\bfseries \bubt@course\par}
    Course Code \bubt@coursecode\quad|\quad Semester \bubt@semester\par
    Submission Date \bubt@submissiondate\par
    \vspace{3mm}
    \textbf{Course Teacher}\par
    \textbf{\bubt@teacher}\par
    \bubt@teachertitle
  \end{center}
  \vspace{6mm}
  {\large\bfseries Team Members}\par
  \noindent
  \begin{tabular}{|P{29.6mm}|P{57.6mm}|P{29.6mm}|P{29.6mm}|}
    \hline
    \rowcolor{headfill}%
    \bubthead{ID & Name & Section & Intake}
    \bubt@members
  \end{tabular}\par\smallskip
}

\endinput
