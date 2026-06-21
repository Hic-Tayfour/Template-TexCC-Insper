% ====================================================================================
% Classe para apresentações acadêmicas do Insper, baseada no Beamer
%
% Esta classe é destinada à criação de apresentações de TCC, seminários e
% trabalhos acadêmicos, seguindo a identidade visual do modelo TCC-II do Insper.
%
% O conteúdo utiliza estruturas nativas do Beamer. TikZ e tcolorbox são empregados
% apenas nos componentes gráficos que exigem maior controle de composição.
%
% IMPORTANTE: Para criar ou editar uma apresentação, altere o arquivo main.tex.
%             Modifique esta classe somente quando for necessário alterar o padrão
%             visual ou o comportamento de todos os slides.
% ====================================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{if-beamer}[2026/06/21 v2.0 Insper TCC Beamer theme]

% ====================================================================
% Passando as opções para a classe Beamer
% ====================================================================
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

\PassOptionsToPackage{table}{xcolor}
\LoadClass[10pt,compress]{beamer}

% ====================================================================
% Idioma e configuração de fontes
% ====================================================================
\RequirePackage[brazilian]{babel}
\RequirePackage{iftex}

% configuração para compilação com pdfLaTeX
\ifPDFTeX
  \RequirePackage[utf8]{inputenc}
  \RequirePackage[T1]{fontenc}
  \RequirePackage{tgheros}
  \RequirePackage{tgtermes}
  \RequirePackage{tgcursor}
  \renewcommand{\sfdefault}{qhv}
  \renewcommand{\rmdefault}{qtm}
  \renewcommand{\ttdefault}{qcr}
\else
  % configuração para compilação com XeLaTeX ou LuaLaTeX
  \RequirePackage{fontspec}
  \IfFontExistsTF{Arial}
    {\setsansfont{Arial}}
    {\setsansfont{TeX Gyre Heros}}
  \IfFontExistsTF{Georgia}
    {\setmainfont{Georgia}}
    {\setmainfont{TeX Gyre Termes}}
\fi

% ====================================================================
% Pacotes essenciais
% ====================================================================
\RequirePackage{graphicx}
\RequirePackage{ragged2e}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{array}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{pgfplots}
\RequirePackage{etoolbox}

\usetikzlibrary{calc,positioning}
\pgfplotsset{compat=newest}
\graphicspath{{pptx-assets/}}

% ====================================================================
% Paleta de cores institucional
% ====================================================================

% cores principais e cores de texto
\definecolor{insperRed}{HTML}{E50505}
\definecolor{insperBlack}{HTML}{000000}
\definecolor{insperText}{HTML}{212529}
\definecolor{insperGray}{HTML}{595959}
\definecolor{insperLightGray}{HTML}{D4D5D7}
\definecolor{insperVeryLightGray}{HTML}{F2F2F2}
\definecolor{insperWhite}{HTML}{FFFFFF}

% cores secundárias para gráficos, tabelas e destaques
\definecolor{insperGreen}{HTML}{3ACC9F}
\definecolor{insperGreenLight}{HTML}{92D053}
\definecolor{insperGreenDark}{HTML}{1D7A5D}
\definecolor{insperOlive}{HTML}{5E9428}
\definecolor{insperYellow}{HTML}{FFCC00}
\definecolor{insperMustard}{HTML}{A18000}
\definecolor{insperOrangeLight}{HTML}{F89D49}
\definecolor{insperOrange}{HTML}{D57800}
\definecolor{insperPinkLight}{HTML}{F47DCD}
\definecolor{insperPink}{HTML}{CD2F9A}
\definecolor{insperPurple}{HTML}{730D9F}
\definecolor{insperPurpleDark}{HTML}{40015B}

% ====================================================================
% Comandos para definir elementos da capa
% ====================================================================

% armazena e imprime o nome do orientador
\newcommand{\insertorientador}{}
\newcommand{\orientador}[1]{\renewcommand{\insertorientador}{#1}}

% armazena e imprime o endereço institucional
\newcommand{\insertwebsite}{Insper.edu.br}
\newcommand{\website}[1]{\renewcommand{\insertwebsite}{#1}}

% armazena e imprime a imagem principal da capa
\newcommand{\insertcoverimage}{image2.jpeg}
\newcommand{\coverimage}[1]{\renewcommand{\insertcoverimage}{#1}}

% ====================================================================
% Configuração global do Beamer
% ====================================================================

% define margens e espaçamento dos parágrafos
\setbeamersize{text margin left=15mm,text margin right=15mm}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0.35em}

% remove elementos padrão que não fazem parte do modelo
\setbeamertemplate{navigation symbols}{}
\setbeamertemplate{headline}{}
\setbeamertemplate{blocks}[default]

% define as cores globais da apresentação
\setbeamercolor{background canvas}{bg=insperWhite}
\setbeamercolor{normal text}{fg=insperText,bg=insperWhite}
\setbeamercolor{structure}{fg=insperRed}
\setbeamercolor{alerted text}{fg=insperRed}
\setbeamercolor{frametitle}{fg=insperBlack,bg=insperWhite}
\setbeamercolor{framesubtitle}{fg=insperBlack,bg=insperWhite}
\setbeamercolor{page number in head/foot}{fg=insperBlack,bg=insperWhite}

% define as fontes globais da apresentação
\setbeamerfont{normal text}{family=\sffamily,size=\fontsize{8}{10}}
\setbeamerfont{frametitle}{family=\rmfamily,series=\bfseries,size=\fontsize{13}{15}}
\setbeamerfont{framesubtitle}{family=\sffamily,series=\mdseries,size=\fontsize{6}{7}}
\setbeamerfont{page number in head/foot}{family=\sffamily,size=\fontsize{6}{7}}
\setbeamerfont{block title}{family=\rmfamily,series=\bfseries,size=\small}
\setbeamerfont{block body}{family=\sffamily,size=\small}

\AtBeginDocument{\usebeamerfont{normal text}}

% ====================================================================
% Cabeçalho dos slides
% ====================================================================

% imprime o identificador da seção, o filete vermelho e o título do slide
% as proporções foram calibradas a partir do modelo de referência em 16:9
\makeatletter
\setbeamertemplate{frametitle}{%
  \nointerlineskip
  \begin{beamercolorbox}[
    wd=\paperwidth,
    sep=0pt
  ]{frametitle}
    \vbox to 22.5mm{%
      \vskip7.25mm
      \ifx\insertframesubtitle\@empty
        \vskip0pt
      \else
        \hbox to \paperwidth{%
          \hskip15mm
          {\usebeamerfont{framesubtitle}\usebeamercolor[fg]{framesubtitle}%
           \insertframesubtitle}%
          \hfil
        }
        \vskip-1.45mm
      \fi
      \hbox to \paperwidth{%
        \hskip14mm
        {\color{insperRed}\rule{\dimexpr\paperwidth-28mm\relax}{0.45pt}}%
        \hfil
      }
      \vskip0.75mm
      \hbox to \paperwidth{%
        \hskip15mm
        {\usebeamerfont{frametitle}\usebeamercolor[fg]{frametitle}%
         \insertframetitle}%
        \hfil
      }
      \vfil
    }
  \end{beamercolorbox}
}
\makeatother

% ====================================================================
% Rodapé dos slides
% ====================================================================

% imprime a numeração à esquerda e a assinatura Insper à direita
\setbeamertemplate{footline}{%
  \leavevmode
  \hbox{%
    \begin{beamercolorbox}[
      wd=.5\paperwidth,
      ht=7.5mm,
      dp=1.5mm,
      leftskip=14mm
    ]{page number in head/foot}
      \usebeamerfont{page number in head/foot}\insertframenumber
    \end{beamercolorbox}%
    \begin{beamercolorbox}[
      wd=.5\paperwidth,
      ht=7.5mm,
      dp=1.5mm,
      rightskip=6.5mm plus 1fil
    ]{page number in head/foot}
      \hfill\includegraphics[width=15.4mm]{image1.png}
    \end{beamercolorbox}%
  }
}

% ====================================================================
% Capa
% ====================================================================

% compõe a capa com imagem, blocos gráficos, logo e metadados
% o posicionamento sobreposto é necessário para reproduzir o modelo original
\defbeamertemplate*{title page}{insper tcc}{%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[insperWhite]
      (current page.south west) rectangle (current page.north east);

    \node[anchor=north west,inner sep=0pt]
      at ([xshift=.721\paperwidth,yshift=-.347\paperheight]
          current page.north west)
      {\includegraphics[
        width=.219\paperwidth,
        height=.476\paperheight
      ]{\insertcoverimage}};

    \fill[insperBlack]
      ([xshift=.680\paperwidth,yshift=-.416\paperheight]current page.north west)
      rectangle
      ([xshift=.864\paperwidth,yshift=-.718\paperheight]current page.north west);

    \fill[insperRed]
      ([xshift=.774\paperwidth,yshift=-.509\paperheight]current page.north west)
      rectangle
      ([xshift=.961\paperwidth,yshift=-.858\paperheight]current page.north west);

    \node[anchor=north west,inner sep=0pt]
      at ([xshift=.734\paperwidth,yshift=-.153\paperheight]
          current page.north west)
      {\includegraphics[width=.207\paperwidth]{image3.png}};

    \node[
      anchor=north west,
      text width=.56\paperwidth,
      align=left,
      inner sep=0pt
    ] at ([xshift=.067\paperwidth,yshift=-.206\paperheight]
          current page.north west)
      {{\rmfamily\bfseries\fontsize{26}{29}\selectfont
        \color{insperBlack}\inserttitle}};

    \node[
      anchor=north west,
      text width=.52\paperwidth,
      align=left,
      inner sep=0pt
    ] at ([xshift=.067\paperwidth,yshift=-.350\paperheight]
          current page.north west)
      {{\sffamily\fontsize{12}{14}\selectfont
        \color{insperBlack}\insertauthor}};

    \node[
      anchor=north west,
      text width=.52\paperwidth,
      align=left,
      inner sep=0pt
    ] at ([xshift=.067\paperwidth,yshift=-.422\paperheight]
          current page.north west)
      {{\sffamily\fontsize{12}{14}\selectfont
        \color{insperBlack}\insertorientador}};

    \node[
      anchor=south west,
      text=insperWhite,
      inner sep=0pt,
      font=\sffamily\fontsize{9}{10}\selectfont
    ] at ([xshift=.813\paperwidth,yshift=.230\paperheight]
          current page.south west)
      {\insertwebsite};
  \end{tikzpicture}
}

\setbeamertemplate{title page}[insper tcc]

% ====================================================================
% Listas
% ====================================================================

% define os marcadores das listas não numeradas
\setbeamercolor{itemize item}{fg=insperRed}
\setbeamercolor{itemize subitem}{fg=insperBlack}
\setbeamertemplate{itemize item}{%
  \raisebox{.15ex}{\tikz\fill[insperRed] (0,0) circle (1.15pt);}}
\setbeamertemplate{itemize subitem}{%
  \raisebox{.15ex}{\tikz\fill[insperBlack] (0,0) circle (.9pt);}}

% define os marcadores circulares das listas numeradas
\setbeamercolor{enumerate item}{fg=insperWhite,bg=insperRed}
\setbeamertemplate{enumerate item}{%
  \tikz[baseline=(number.base)]
    \node[
      circle,
      fill=insperRed,
      text=insperWhite,
      minimum size=4.8mm,
      inner sep=0pt,
      font=\rmfamily\bfseries\scriptsize
    ] (number) {\insertenumlabel};}

\setlength{\leftmargini}{6.5mm}
\setlength{\leftmarginii}{5mm}

% ====================================================================
% Blocos nativos do Beamer
% ====================================================================

% define as cores dos blocos padrão, de alerta e de exemplo
\setbeamercolor{block title}{fg=insperWhite,bg=insperRed}
\setbeamercolor{block body}{fg=insperText,bg=insperVeryLightGray}
\setbeamercolor{block title alerted}{fg=insperWhite,bg=insperBlack}
\setbeamercolor{block body alerted}{fg=insperText,bg=insperVeryLightGray}
\setbeamercolor{block title example}{fg=insperWhite,bg=insperGreenDark}
\setbeamercolor{block body example}{fg=insperText,bg=insperVeryLightGray}

% ====================================================================
% Componentes reutilizáveis
% ====================================================================

% cria duas colunas de texto com largura e espaçamento padronizados
\newcommand{\insperTwoColumns}[2]{%
  \begin{columns}[T,onlytextwidth]
    \begin{column}{.445\textwidth}#1\end{column}
    \begin{column}{.445\textwidth}#2\end{column}
  \end{columns}%
}

% cria uma imagem sangrada à esquerda seguida por duas colunas de texto
\newcommand{\insperImageLeftTwoColumns}[3]{%
  \vspace*{-2.5mm}%
  \raisebox{0pt}[0pt][0pt]{%
    \noindent\makebox[0pt][l]{%
      \hspace*{-15mm}%
      \begin{minipage}[t]{.3383\paperwidth}
        \vspace*{-1.3mm}%
        \includegraphics[
          width=\linewidth,
          height=.6258\paperheight
        ]{#1}%
      \end{minipage}%
      \hspace{.0444\paperwidth}%
      \begin{minipage}[t]{.2250\paperwidth}
        \vspace{0pt}\RaggedRight #2
      \end{minipage}%
      \hspace{.0616\paperwidth}%
      \begin{minipage}[t]{.2250\paperwidth}
        \vspace{0pt}\RaggedRight #3
      \end{minipage}%
    }%
  }%
}

% cria uma coluna ampla de texto à esquerda e uma imagem vertical à direita
\newcommand{\insperTextImageRight}[2]{%
  \vspace*{-2.5mm}%
  \noindent\makebox[0pt][l]{%
    \begin{minipage}[t]{.5000\paperwidth}
      \vspace{0pt}\RaggedRight #1
    \end{minipage}%
    \hspace{.0407\paperwidth}%
    \begin{minipage}[t]{.2781\paperwidth}
      \vspace{0pt}%
      \includegraphics[width=\linewidth]{#2}%
    \end{minipage}%
  }%
}

% cria o quadro de imagem utilizado no slide de encerramento
\newcommand{\insperThankImage}[1]{%
  \vspace*{4.5mm}%
  \noindent\makebox[0pt][l]{%
    \hspace*{.0808\paperwidth}%
    \begin{minipage}[t]{.2351\paperwidth}
      \begin{tcolorbox}[
        enhanced,
        sharp corners,
        boxrule=.7pt,
        colframe=insperBlack,
        colback=insperRed,
        width=\linewidth,
        height=.454\paperheight,
        valign=top,
        left=2.5mm,
        right=2.5mm,
        top=2.5mm,
        bottom=2.5mm
      ]
        \includegraphics[
          width=\linewidth,
          height=.330\paperheight
        ]{#1}
      \end{tcolorbox}%
    \end{minipage}%
  }%
}

% organiza as etiquetas à esquerda e a caixa de conteúdo à direita
\newcommand{\insperImportantLayout}[2]{%
  \raisebox{0pt}[0pt][0pt]{%
    \noindent\makebox[0pt][l]{%
      \hspace*{-.0077\paperwidth}%
      \begin{minipage}[t]{.1710\paperwidth}
        \vspace{1.9mm}#1\vspace{-7.2mm}
      \end{minipage}%
      \hspace{.1610\paperwidth}%
      \begin{minipage}[t]{.4910\paperwidth}
        \vspace{4.5mm}#2
      \end{minipage}%
    }%
  }%
}

% cria uma caixa de destaque com título e ícone sobrepostos à borda
\newtcolorbox{inspercallout}[2][]{%
  enhanced,
  sharp corners,
  boxrule=.65pt,
  colframe=insperBlack,
  colback=insperWhite,
  left=3mm,
  right=3mm,
  top=7mm,
  bottom=2.2mm,
  before upper=\RaggedRight,
  overlay unbroken={%
    \node[
      anchor=west,
      fill=insperRed,
      minimum width=.150\paperwidth,
      minimum height=5.3mm,
      inner sep=0pt
    ] (insper-callout-title)
      at ([xshift=-2.6mm]frame.north west) {};
    \node[
      circle,
      fill=insperBlack,
      minimum size=6.3mm,
      inner sep=.8mm
    ] at (insper-callout-title.west)
      {\includegraphics[width=3mm]{image15.png}};
    \node[
      anchor=west,
      text=insperWhite,
      font=\rmfamily\bfseries\scriptsize
    ] at ([xshift=6.5mm]insper-callout-title.west) {#2};
  },
  #1
}

% cria uma caixa de aviso com filete colorido na lateral esquerda
\newtcolorbox{inspernote}[2][]{%
  enhanced,
  sharp corners,
  boxrule=.7pt,
  colframe=#2,
  colback=insperWhite,
  borderline west={2mm}{0pt}{#2},
  left=4mm,
  right=3mm,
  top=2mm,
  bottom=2mm,
  before upper=\RaggedRight,
  #1
}

% cria uma etiqueta horizontal com ícone, cor e texto configuráveis
\newcommand{\insperlabel}[3][insperRed]{%
  \noindent
  \begin{tikzpicture}[baseline=(insper-label.base)]
    \node[
      anchor=west,
      fill=#1,
      minimum width=.150\paperwidth,
      minimum height=5.3mm,
      inner sep=0pt
    ] (insper-label) at (3.2mm,0) {};
    \node[
      circle,
      fill=insperBlack,
      minimum size=6.3mm,
      inner sep=.8mm
    ] at (insper-label.west)
      {\IfFileExists{pptx-assets/#2}{%
        \includegraphics[width=3mm]{#2}}{}};
    \node[
      anchor=west,
      text=insperWhite,
      font=\rmfamily\bfseries\scriptsize
    ] at ([xshift=6.5mm]insper-label.west) {#3};
  \end{tikzpicture}\par\vspace{7.2mm}%
}

% cria uma etapa ilustrada com imagem, seta e descrição
\newcommand{\insperworkflowstep}[2]{%
  \begin{minipage}[t]{\linewidth}
    \centering
    \includegraphics[
      width=.88\linewidth,
      height=24mm,
      keepaspectratio
    ]{#1}\par
    \vspace{1mm}
    {\color{insperBlack}\Large$\downarrow$}\par
    \vspace{.5mm}
    {\rmfamily\bfseries\small #2}
  \end{minipage}%
}

% cria uma amostra de cor com o respectivo código hexadecimal
\newcommand{\inspercolorswatch}[3]{%
  \begingroup
  \setlength{\fboxsep}{0pt}%
  \colorbox{#1}{%
    \parbox[c][4.8mm][c]{14.8mm}{%
      \centering\sffamily\bfseries\fontsize{5}{5.5}\selectfont\color{#2}#3}}%
  \endgroup
}

% imprime a paleta institucional dentro de uma caixa colorida
\newcommand{\insperpalette}[1][insperRed]{%
  \vspace*{-.7mm}%
  \noindent\makebox[0pt][l]{%
    \hspace*{-.0077\paperwidth}%
    \begin{minipage}[t]{.401\paperwidth}
      \begin{tcolorbox}[
        enhanced,
        sharp corners,
        boxrule=.7pt,
        colframe=#1,
        colback=insperWhite,
        left=3.5mm,
        right=3.5mm,
        top=3.8mm,
        bottom=3.8mm,
        before upper=\RaggedRight
      ]
        {\rmfamily\bfseries\small Primárias}\par
        \vspace{2mm}
        \inspercolorswatch{insperRed}{insperWhite}{\#E50505}\hspace{2.5mm}
        \inspercolorswatch{insperBlack}{insperWhite}{\#000000}\par
        \vspace{3mm}
        {\rmfamily\bfseries\small Secundárias}\par
        \vspace{2mm}
        \setlength{\tabcolsep}{.6mm}%
        \begin{tabular}{@{}ccc@{}}
          \inspercolorswatch{insperGreen}{insperBlack}{\#3ACC9F} &
          \inspercolorswatch{insperGreenLight}{insperBlack}{\#92D053} &
          \inspercolorswatch{insperYellow}{insperBlack}{\#FFCC00} \\[1.1mm]
          \inspercolorswatch{insperGreenDark}{insperWhite}{\#1D7A5D} &
          \inspercolorswatch{insperOlive}{insperWhite}{\#5E9428} &
          \inspercolorswatch{insperMustard}{insperWhite}{\#A18000} \\[1.1mm]
          \inspercolorswatch{insperOrangeLight}{insperBlack}{\#F89D49} &
          \inspercolorswatch{insperPinkLight}{insperWhite}{\#F47DCD} &
          \inspercolorswatch{insperPurple}{insperWhite}{\#730D9F} \\[1.1mm]
          \inspercolorswatch{insperOrange}{insperWhite}{\#D57800} &
          \inspercolorswatch{insperPink}{insperWhite}{\#CD2F9A} &
          \inspercolorswatch{insperPurpleDark}{insperWhite}{\#40015B}
        \end{tabular}
      \end{tcolorbox}
    \end{minipage}%
  }%
}

% ====================================================================
% Configuração de gráficos
% ====================================================================

% define o estilo padrão dos gráficos criados com pgfplots
\pgfplotsset{
  insper chart/.style={
    axis lines=left,
    axis line style={draw=insperBlack,line width=.45pt},
    tick style={draw=insperBlack},
    tick label style={font=\sffamily\scriptsize},
    label style={font=\sffamily\scriptsize},
    title style={font=\rmfamily\bfseries\small,align=left},
    grid=major,
    grid style={draw=insperLightGray,line width=.35pt},
    legend style={
      draw=none,
      fill=none,
      font=\sffamily\scriptsize
    }
  }
}

% cria o aviso sobre o uso das cores institucionais
\newcommand{\insperremembercolors}[1][insperRed]{%
  \par\noindent\makebox[0pt][l]{%
    \hspace*{-.044\paperwidth}%
    \begin{minipage}{.398\paperwidth}
      \begin{inspernote}[height=.104\paperheight,valign=center,top=.5mm,
        bottom=.5mm,before skip=0pt,after skip=0pt]{#1}
        \begin{minipage}[c]{.09\linewidth}
          \centering
          \includegraphics[width=4.5mm]{image23.png}
        \end{minipage}%
        \hfill
        \begin{minipage}[c]{.84\linewidth}
          \centering
          {\fontsize{5.5}{6.5}\selectfont\bfseries
          Independentemente do gráfico ou da tabela, lembre-se sempre de
          utilizar as cores primárias e secundárias do Insper.}
        \end{minipage}
      \end{inspernote}
    \end{minipage}%
  }\par
}

% ====================================================================
% Componentes para tabelas
% ====================================================================

% cria uma tabela reduzida com a cor principal configurável
\newcommand{\insperMiniTable}[1]{%
  \begin{minipage}[t]{.190\paperwidth}
    \renewcommand{\arraystretch}{1.22}%
    \setlength{\tabcolsep}{.35mm}%
    \tiny
    \begin{tabularx}{\linewidth}{*{6}{>{\centering\arraybackslash}X}}
      \rowcolor{#1}
      \color{insperWhite}\bfseries T &
      \color{insperWhite}\bfseries T &
      \color{insperWhite}\bfseries T &
      \color{insperWhite}\bfseries T &
      \color{insperWhite}\bfseries T &
      \color{insperWhite}\bfseries T \\
      \rowcolor{insperLightGray} L & L & L & L & L & L \\
      \rowcolor{insperVeryLightGray} L & L & L & L & L & L \\
      \rowcolor{insperLightGray} L & L & L & L & L & L \\
      \rowcolor{insperVeryLightGray} L & L & L & L & L & L
    \end{tabularx}
  \end{minipage}%
}

% organiza quatro exemplos de tabelas em uma grade de duas colunas
\newcommand{\insperTableExamples}{%
  \vspace*{.8mm}%
  \par\noindent\makebox[0pt][l]{%
    \hspace*{-.044\paperwidth}%
    \begin{minipage}[t]{.402\paperwidth}
      \insperMiniTable{insperRed}\hfill
      \insperMiniTable{insperGreen}\par
      \vspace{2.3mm}
      \insperMiniTable{insperPurpleDark}\hfill
      \insperMiniTable{insperPink}
    \end{minipage}%
  }\par
}

\endinput
