# vim-journal

Enhanced navigation for markdown journaling and OSIS Bible references.

Extends Vim's `gf`, `gd`, and reference jumping to work seamlessly with wiki
links, markdown references, footnotes, and Bible verses.

## Examples

Navigate between wiki links:
```
[[some/wiki/page]] → gf opens the file
```

Jump to markdown link definitions:
```
[Some Link][1] → gd jumps to [1]: https://example.com
                 → gx opens the URL
```

Navigate footnotes:
```
[^note] → gd jumps to [^note]: definition
```

Smart Bible reference lookup:
```
Jhn 3:16 → gf opens bible/kjv/jhn/3.md
```

Jump between references:
```
[r → jump to previous reference
]r → jump to next reference
```

## Installation

Using [vim-plug](https://github.com/junegunn/vim-plug):
```vim
Plug 'genebarker/vim-journal'
```

Using [Vundle](https://github.com/VundleVim/Vundle.vim):
```vim
Plugin 'genebarker/vim-journal'
```

## Configuration

For Dvorak keyboard users:
```vim
let g:journal_ref_key = 'a'  " Use [a ]a instead of [r ]r
```

## Documentation

See `:help journal` for complete documentation.
