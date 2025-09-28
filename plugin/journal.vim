" Vim Journal Plugin
" Enhanced navigation for journaling, Bible references, and markdown

" Guard against multiple loading (global scope)
if exists('g:loaded_journal') || &cp
  finish
endif
let g:loaded_journal = 1

" Save user's cpoptions and set to Vim defaults
" This ensures consistent behavior across different Vim configurations
let s:save_cpo = &cpo
set cpo&vim

" Plugin configuration variables (user can override in vimrc)

" Bible reference pattern
if !exists('g:journal_bible_pattern')
  let g:journal_bible_pattern = '\v([A-Z][a-z]{2}) (\d+):(\d+)'
endif

" Bible file path template
if !exists('g:journal_bible_path_template')
  let g:journal_bible_path_template = 'bible/kjv/{book}/{chapter}.md'
endif

" Allow disabling
if !exists('g:journal_enabled')
  let g:journal_enabled = 1
endif

" Key mappings for reference navigation
" Default: 'r' -> [r ]r (mnemonic for 'reference')
if !exists('g:journal_ref_key')
  let g:journal_ref_key = 'r'
endif

" Commands for manual invocation

" Jump to a specific Bible verse
command! -nargs=1 JournalJumpToVerse call journal#jump_to_verse(<q-args>)

" Smart goto file from current cursor position
command! JournalSmartGoto call journal#smart_goto_file()

" Jump to next/previous reference
command! JournalNextRef call journal#jump_next_reference(0)
command! JournalPrevRef call journal#jump_next_reference(1)

" Jump to definition of current reference
command! JournalJumpDef call journal#jump_to_definition()

" Restore user's cpoptions
let &cpo = s:save_cpo
unlet s:save_cpo
