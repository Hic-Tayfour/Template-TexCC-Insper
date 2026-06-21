# Template Insper de Apresentação Acadêmica em Beamer

> Adaptação para LaTeX/Beamer do modelo de apresentação de TCC-II do Insper.  
> O objetivo é disponibilizar um projeto editável no Overleaf, mantendo a
> identidade visual da apresentação original sem depender do PowerPoint.

---

Este projeto contém uma classe Beamer e uma apresentação de exemplo para a
criação de defesas de TCC, seminários e outras apresentações acadêmicas.

O arquivo `if-beamer.cls` concentra o padrão visual da apresentação. O arquivo
`main.tex` contém os dados, textos, imagens e slides que devem ser alterados pelo
usuário.

> **Aviso:** esta é uma adaptação não oficial. Antes da entrega ou apresentação,
> confirme se o modelo visual continua de acordo com as orientações institucionais
> mais recentes do Insper.

## Principais características

- Formato widescreen 16:9.
- Capa inspirada no modelo institucional de TCC-II.
- Cabeçalho, títulos, rodapé e numeração de páginas padronizados.
- Paleta de cores institucional incorporada à classe.
- Layouts para textos em colunas, listas, imagens, gráficos e tabelas.
- Caixas de destaque reutilizáveis.
- Compatibilidade com Overleaf e compilação local.
- Fontes livres da família TeX Gyre como alternativa às fontes proprietárias.

## Estrutura do projeto

| Arquivo ou pasta | Descrição |
|---|---|
| `main.tex` | Arquivo principal. Contém os metadados e os slides da apresentação |
| `if-beamer.cls` | Classe responsável pelo padrão visual e pelos componentes reutilizáveis |
| `pptx-assets/` | Imagens, ícones, logos e demais recursos gráficos |
| `main.pdf` | Exemplo compilado da apresentação |

## Como utilizar no Overleaf

1. Compacte os arquivos do projeto em um arquivo `.zip`.
2. No Overleaf, selecione **New Project → Upload Project**.
3. Envie o arquivo compactado.
4. Verifique se `main.tex` está definido como documento principal.
5. Em **Menu → Compiler**, selecione **pdfLaTeX**.
6. Edite o conteúdo e clique em **Recompile**.

O projeto também pode ser disponibilizado como um template ou projeto
compartilhado. Nesse caso, o usuário deve criar uma cópia antes de editar.

## Configuração inicial

Os principais dados da apresentação ficam no início de `main.tex`:

```latex
\documentclass[aspectratio=169]{if-beamer}

\title{Tema do TCC}
\author{Nome do(a) Aluno(a)}
\orientador{Nome do(a) Orientador(a)}
\date{}
```

Para alterar a imagem principal da capa:

```latex
\coverimage{nome-da-imagem.png}
```

A imagem deve estar na pasta `pptx-assets/`.

## Criando slides

### Slide básico

```latex
\begin{frame}[t]{Título do slide}
  \framesubtitle{Identificação da seção}

  Conteúdo do slide.
\end{frame}
```

Neste template, `\framesubtitle` é utilizado como o texto menor exibido acima da
linha vermelha.

### Duas colunas de texto

```latex
\begin{frame}[t]{Texto em colunas}
  \framesubtitle{Exemplo}

  \insperTwoColumns
    {Conteúdo da coluna esquerda.}
    {Conteúdo da coluna direita.}
\end{frame}
```

Também é possível utilizar diretamente o ambiente nativo do Beamer:

```latex
\begin{columns}[T,onlytextwidth]
  \begin{column}{.445\textwidth}
    Conteúdo da primeira coluna.
  \end{column}
  \begin{column}{.445\textwidth}
    Conteúdo da segunda coluna.
  \end{column}
\end{columns}
```

### Texto e imagem

Imagem à esquerda com duas colunas de texto:

```latex
\insperImageLeftTwoColumns
  {imagem.png}
  {Texto da primeira coluna.}
  {Texto da segunda coluna.}
```

Texto à esquerda e imagem à direita:

```latex
\insperTextImageRight
  {Texto do slide.}
  {imagem.png}
```

### Listas

```latex
\begin{enumerate}
  \item Primeiro item
  \item Segundo item
  \item Terceiro item
\end{enumerate}
```

Os marcadores e a numeração já seguem as cores definidas pela classe.

### Blocos nativos do Beamer

```latex
\begin{block}{Título}
  Conteúdo do bloco.
\end{block}

\begin{alertblock}{Atenção}
  Conteúdo em destaque.
\end{alertblock}

\begin{exampleblock}{Exemplo}
  Conteúdo do exemplo.
\end{exampleblock}
```

## Imagens e recursos gráficos

Mantenha os arquivos de imagem dentro de `pptx-assets/`. A classe já configura
essa pasta como caminho padrão, portanto basta utilizar:

```latex
\includegraphics[width=\linewidth]{imagem.png}
```

Evite renomear ou excluir os arquivos institucionais utilizados pela capa,
pelos ícones e pelo rodapé.

## Alterando o padrão visual

Para escrever uma apresentação, normalmente basta editar `main.tex`.

Modifique `if-beamer.cls` somente quando a alteração precisar valer para todos
os slides, por exemplo:

- cores institucionais;
- fontes;
- margens;
- cabeçalho e rodapé;
- estilo dos títulos;
- aparência de listas e blocos;
- componentes reutilizáveis.

## Beamer e posicionamento dos elementos

O conteúdo dos slides utiliza estruturas do próprio Beamer, como `frame`,
`columns`, `enumerate`, `block`, tabelas e figuras.

A capa utiliza TikZ para reproduzir a composição gráfica sobreposta do modelo
original. Alguns componentes institucionais também utilizam TikZ ou
`tcolorbox`, mas sua implementação fica encapsulada na classe.

Isso permite editar o conteúdo normalmente no Overleaf sem posicionar
manualmente cada texto ou imagem.

## Compilação local

É necessário possuir uma distribuição LaTeX, como TeX Live ou MiKTeX.

Com pdfLaTeX:

```bash
pdflatex main.tex
pdflatex main.tex
```

Com `latexmk`:

```bash
latexmk -pdf main.tex
```

Editores recomendados:

- **VS Code** com a extensão
  [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop);
- **TeXstudio**;
- **TeXworks**;
- **Overleaf**, para edição e compilação online.

## Dicas

- Use um `frame` para cada slide.
- Prefira os ambientes nativos do Beamer para textos, listas e colunas.
- Utilize os componentes da classe somente quando precisar reproduzir um layout
  específico do modelo.
- Não insira textos diretamente nas imagens.
- Comprima imagens muito grandes antes de enviá-las ao Overleaf.
- Compile o documento após alterações estruturais para verificar que nenhum
  elemento ultrapassou os limites do slide.
- Faça uma cópia do projeto antes de alterar a classe.

## Créditos

Template desenvolvido a partir do modelo de apresentação de TCC-II do Insper e
adaptado para LaTeX/Beamer com foco no uso pelo Overleaf.

