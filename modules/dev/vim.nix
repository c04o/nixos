{pkgs, ...}: {
  programs.vim = {
    enable = true;
    defaultEditor = true;
    plugins = with pkgs.vimPlugins; [
      catppuccin-vim
    ];
    extraConfig = ''
      syntax on
      set number relativenumber
      set expandtab tabstop=2 shiftwidth=2
      set ignorecase smartcase

      " use wayland clipboard for yank/paste with <leader>y and <leader>p
      let mapleader = " "
      vnoremap <leader>y :w !wl-copy<CR><CR>
      nnoremap <leader>p :r !wl-paste -n<CR>

      nnoremap <leader>gg :terminal ++close lazygit<CR>

      set termguicolors
      colorscheme catppuccin_mocha
    '';
  };
}
