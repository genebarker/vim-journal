" Vim Journal - Common mappings for text-based filetypes

" Guard clause - prevents loading twice in same buffer
if exists('b:did_ftplugin_journal_common') || &cp
  finish
endif
let b:did_ftplugin_journal_common = 1

" Buffer-local mappings 
" - avoid conflicts with other plugins
" - uses configurable key (default 'r', dvorak users prefer 'a')
nnoremap <buffer> gd :call journal#jump_to_definition()<CR>
nnoremap <buffer> gf :call journal#smart_goto_file()<CR>
execute 'nnoremap <buffer> [' . g:journal_ref_key . ' :call journal#jump_next_reference(1)<CR>'
execute 'nnoremap <buffer> ]' . g:journal_ref_key . ' :call journal#jump_next_reference(0)<CR>'
