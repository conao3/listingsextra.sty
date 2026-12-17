<p align="center"><img src="docs/assets/banner.png" alt="listingsextra.sty: Extra language definition for listings.sty" width="880"></p>

<p align="center"><strong>Extra language definition for listings.sty</strong></p>

<p align="center"><a href="LICENSE"><img src="https://img.shields.io/github/license/conao3/listingsextra.sty" alt="License"></a> <a href="https://github.com/conao3/listingsextra.sty/stargazers"><img src="https://img.shields.io/github/stars/conao3/listingsextra.sty?style=flat" alt="GitHub stars"></a></p>

<p align="center"><a href="#installation">Installation</a> | <a href="#usage">Usage</a> | <a href="#license">License</a></p>

<h1>listingsextra.sty</h1>

Additional language definitions for the LaTeX [listings](https://ctan.org/pkg/listings) package.

## Overview

This package extends the `listings` package with language definitions that are not included in the standard distribution. It provides proper syntax highlighting for modern programming languages.

## Supported Languages

- **js** - JavaScript with ES6+ keywords, built-in objects, and literals
- **fundamental** - Empty language definition for plain text

## Installation

Copy `listingsextra.sty` to your LaTeX project directory, or install it in your local texmf tree:

```
~/texmf/tex/latex/listingsextra/listingsextra.sty
```

Then run `texhash` if installed system-wide.

## Usage

```latex
\documentclass{article}
\usepackage{listings}
\usepackage{listingsextra}

\begin{document}

\begin{lstlisting}[language=js]
const greeting = async (name) => {
  return `Hello, ${name}!`;
};
\end{lstlisting}

\end{document}
```

## Requirements

- LaTeX2e
- listings package

## Development

The package loads the `listings` dependency automatically; loading it explicitly
first is also supported. Run `make check` with `pdflatex` and `listings`
installed (`texlive-latex-base` and `texlive-latex-recommended` on Ubuntu)
to compile a smoke document with shell escape disabled. The test checks JavaScript
keyword, literal, and built-in styles, then verifies that switching to
`fundamental` does not preserve those styles.

## License

GPL-3.0. See [LICENSE](LICENSE) for details.
