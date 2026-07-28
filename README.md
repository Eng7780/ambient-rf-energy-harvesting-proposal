# Ambient RF Energy Harvesting Proposal

LaTeX source and reusable document class for the Master's research proposal:

> **A Feasibility-Oriented Framework for Ambient RF Energy Harvesting in Low-Power IoT Devices**

## Project files

- `main.tex`: document structure and chapter order.
- `SanaaITProposal.cls`: visual template and page design.
- `proposal-info.tex`: title-page and academic information.
- `references.tex`: bibliography entries.
- `frontmatter/`: abstract and abbreviations.
- `chapters/`: proposal chapters and sections.
- `assets/`: university logo and chapter ornament.
- `main.pdf`: reviewed compiled proposal.

## Build in VS Code

Requirements:

1. MiKTeX with all updates installed.
2. Automatic installation of missing MiKTeX packages enabled.
3. Visual Studio Code with the **LaTeX Workshop** extension.

Open the entire project folder, open `main.tex`, and press:

```text
Ctrl + Alt + B
```

The included VS Code recipe runs `latexmk` with XeLaTeX. It automatically performs all passes required for the table of contents, lists, citations, cross-references, and final page numbering. No `.bat` or PowerShell scripts are required.

The same project can also be built from a terminal:

```bash
latexmk main.tex
```

To remove auxiliary build files while keeping `main.pdf`:

```bash
latexmk -c
```

## Editing

- Edit title-page data in `proposal-info.tex`.
- Edit the proposal in `frontmatter/` and `chapters/`.
- Edit references in `references.tex`.
- Change `SanaaITProposal.cls` only when modifying the template design itself.

## Template status

This is a custom academic LaTeX template recreated to closely match the supplied Sana'a University thesis design. It should not be described as an official university-issued template unless formally approved by the faculty.
