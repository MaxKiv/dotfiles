-- Set config BEFORE plugin loads (required for firenvim#install to pick it up)
vim.g.firenvim_config = {
  globalSettings = {
    alt = 'all',
    cmdlineTimeout = 3000,
    ignoreKeys = {
      all = { '<C-->' },
      normal = {
        '<D-1>',
        '<D-2>',
        '<D-3>',
        '<D-4>',
        '<D-5>',
        '<D-6>',
        '<D-7>',
        '<D-8>',
        '<D-9>',
        '<D-0>',
        '<D-t>',
        '<D-r>',
      },
    },
  },
  localSettings = {
    -- Default: never auto-takeover, manual Cmd+e only
    ['.*'] = {
      cmdline = 'neovim',
      content = 'text',
      priority = 0,
      selector = 'textarea',
      takeover = 'never',
    },
    -- GitHub: completely disabled on PR pages (avoids hidden textarea errors)
    ['^https?://github\\.com/.*/pull/'] = { takeover = 'never', priority = 1 },
    ['^https?://github\\.com/.*/projects'] = {
      takeover = 'never',
      priority = 1,
    },
    -- Sites that work well with firenvim
    ['^https?://stackoverflow\\.com/'] = {
      takeover = 'never',
      priority = 1,
      selector = 'textarea',
    },
    ['^https?://.*\\.stackexchange\\.com/'] = {
      takeover = 'never',
      priority = 1,
      selector = 'textarea',
    },
    -- Blocked sites (complex editors, real-time apps)
    ['^https?://docs\\.google\\.com/'] = { takeover = 'never', priority = 1 },
    ['^https?://meet\\.google\\.com/'] = { takeover = 'never', priority = 1 },
    ['^https?://mail\\.google\\.com/'] = { takeover = 'never', priority = 1 },
    ['^https?://.*\\.slack\\.com/'] = { takeover = 'never', priority = 1 },
    ['^https?://discord\\.com/'] = { takeover = 'never', priority = 1 },
    ['^https?://.*\\.notion\\.so/'] = { takeover = 'never', priority = 1 },
    ['^https?://.*\\.figma\\.com/'] = { takeover = 'never', priority = 1 },
    ['^https?://linear\\.app/'] = { takeover = 'never', priority = 1 },
  },
}

return {
  { 'glacambre/firenvim', build = ':call firenvim#install(0)' },
}
