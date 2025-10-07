local M = {}

local colors = {
  -- GUI colors
  bg = '#141414',
  fg = '#E6E1DC',
  cursor_fg = '#000000',
  cursor_bg = '#FFFFFF',
  cursorline_bg = '#333333',
  statusline_fg = '#444444',
  statusline_bg = '#cccccc',
  statusline_nc_bg = '#aaaaaa',
  vsplit_bg = '#aabbee',

  comment = '#BC9458',
  constant = '#6D9CBE',
  define = '#CC7833',
  statement = '#CC7833',
  error_fg = '#FFC66D',
  error_bg = '#990000',
  func = '#FFC66D',
  keyword = '#CC7833',
  todo_fg = '#d70000',

  linenr = '#555555',
  string = '#A5C261',
  search_bg = '#444444',
  title = '#FFFFFF',
  type = '#DA4939',
  visual_bg = '#5A647E',

  diffadd_bg = '#519F50',
  diffdelete_bg = '#660000',
  special = '#DA4939',

  ruby_block_param = '#FFFFFF',
  ruby_instance_var = '#D0D0FF',
  ruby_interpolation = '#519F50',
  ruby_local_var = '#D0D0FF',
  ruby_pseudo_var = '#FFC66D',

  nontext = '#404040',
  xml_tag = '#E8BF6A',

  mail_subject = '#A5C261',
  mail_header = '#FFC66D',
  mail_email = '#A5C261',

  spell_bad = '#D70000',
  spell_rare = '#D75F87',
  spell_cap = '#D0D0FF',
  match_paren_fg = '#FFFFFF',
  match_paren_bg = '#005f5f',

  wildmenu_fg = '#000000',
  wildmenu_bg = '#ffff00',

  folded_fg = '#585858',
  folded_bg = '#1c1c1c',

  pmenu_fg = '#F6F3E8',
  pmenu_bg = '#444444',
  pmenu_sel_fg = '#000000',
  pmenu_sel_bg = '#A5C261',
  pmenu_sbar_bg = '#5A647E',
  pmenu_thumb_bg = '#AAAAAA',

  colorcolumn = '#444444',
}

function M.setup()
  vim.cmd('hi clear')
  if vim.fn.exists('syntax_on') then
    vim.cmd('syntax reset')
  end

  vim.o.termguicolors = true
  vim.g.colors_name = 'railscasts'

  local hi = function(group, opts)
    local cmd = 'hi ' .. group
    if opts.fg then cmd = cmd .. ' guifg=' .. opts.fg end
    if opts.bg then cmd = cmd .. ' guibg=' .. opts.bg end
    if opts.gui then cmd = cmd .. ' gui=' .. opts.gui end
    if opts.sp then cmd = cmd .. ' guisp=' .. opts.sp end
    vim.cmd(cmd)
  end

  local link = function(from, to)
    vim.cmd('hi link ' .. from .. ' ' .. to)
  end

  -- Base highlights
  hi('Normal', { fg = colors.fg, bg = colors.bg })
  hi('Cursor', { fg = colors.cursor_fg, bg = colors.cursor_bg })
  hi('CursorLine', { bg = colors.cursorline_bg })
  hi('CursorColumn', { bg = colors.cursorline_bg })
  hi('StatusLine', { fg = colors.statusline_fg, bg = colors.statusline_bg, gui = 'bold' })
  hi('StatusLineNC', { fg = colors.statusline_fg, bg = colors.statusline_nc_bg })
  hi('VertSplit', { fg = '#000000', bg = colors.vsplit_bg, gui = 'bold' })

  -- Syntax highlights
  hi('Comment', { fg = colors.comment, gui = 'italic' })
  hi('Constant', { fg = colors.constant })
  hi('Define', { fg = colors.define })
  hi('Statement', { fg = colors.statement })
  hi('Error', { fg = colors.error_fg, bg = colors.error_bg })
  hi('Function', { fg = colors.func })
  hi('Keyword', { fg = colors.keyword })
  hi('Todo', { fg = colors.todo_fg, gui = 'bold' })

  hi('LineNr', { fg = colors.linenr })
  hi('String', { fg = colors.string })
  hi('PreProc', { fg = colors.fg })
  hi('Search', { bg = colors.search_bg })
  hi('IncSearch', { fg = '#FFFFFF', bg = '#000000' })
  hi('Title', { fg = colors.title })
  hi('Type', { fg = colors.type })
  hi('Visual', { bg = colors.visual_bg })

  -- Diff highlights
  hi('DiffAdd', { fg = colors.fg, bg = colors.diffadd_bg })
  hi('DiffDelete', { fg = colors.fg, bg = colors.diffdelete_bg })
  hi('Special', { fg = colors.special })

  -- Language-specific highlights
  hi('pythonBuiltin', { fg = colors.constant })
  hi('rubyBlockParameter', { fg = colors.ruby_block_param })
  hi('rubyInstanceVariable', { fg = colors.ruby_instance_var })
  hi('rubyInterpolation', { fg = colors.ruby_interpolation })
  hi('rubyLocalVariableOrMethod', { fg = colors.ruby_local_var })
  hi('rubyPseudoVariable', { fg = colors.ruby_pseudo_var })

  hi('NonText', { fg = colors.nontext })
  hi('SpecialKey', { fg = colors.nontext })

  hi('xmlTag', { fg = colors.xml_tag })
  hi('xmlTagName', { fg = colors.xml_tag })
  hi('xmlEndTag', { fg = colors.xml_tag })

  -- Mail highlights
  hi('mailSubject', { fg = colors.mail_subject })
  hi('mailHeaderKey', { fg = colors.mail_header })
  hi('mailEmail', { fg = colors.mail_email, gui = 'italic' })

  -- Spell checking
  hi('SpellBad', { fg = colors.spell_bad, gui = 'underline' })
  hi('SpellRare', { fg = colors.spell_rare, gui = 'underline' })
  hi('SpellCap', { fg = colors.spell_cap, gui = 'underline' })
  hi('MatchParen', { fg = colors.match_paren_fg, bg = colors.match_paren_bg })

  hi('Ignore', { fg = '#000000' })
  hi('WildMenu', { fg = colors.wildmenu_fg, bg = colors.wildmenu_bg, gui = 'bold' })

  hi('Folded', { fg = colors.folded_fg, bg = colors.folded_bg })

  -- Popup menu
  hi('Pmenu', { fg = colors.pmenu_fg, bg = colors.pmenu_bg })
  hi('PmenuSel', { fg = colors.pmenu_sel_fg, bg = colors.pmenu_sel_bg })
  hi('PmenuSbar', { bg = colors.pmenu_sbar_bg })
  hi('PmenuThumb', { bg = colors.pmenu_thumb_bg })

  hi('ColorColumn', { bg = colors.colorcolumn })

  -- Links
  link('htmlTag', 'xmlTag')
  link('htmlTagName', 'xmlTagName')
  link('htmlEndTag', 'xmlEndTag')
  link('Identifier', 'rubyConstant')
  link('Include', 'Statement')
  link('PreCondit', 'Statement')
  link('Number', 'String')
  link('diffAdded', 'String')
  link('diffRemoved', 'Type')
  link('diffLine', 'PreProc')
  link('diffSubname', 'Comment')
  link('rubyConstant', 'Type')
  link('rubyCapitalizedMethod', 'rubyConstant')
  link('rubyPredefinedConstant', 'Type')
  link('rubyStringDelimiter', 'String')
  link('Directory', 'Identifier')
  link('FoldColumn', 'Folded')
end

return M
