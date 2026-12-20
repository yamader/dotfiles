EMPTY =
SPACE = ${EMPTY} ${EMPTY}
stow-only = --ignore='$(subst ${SPACE},|,$(filter-out $2,$(shell ls -A $1)))'

stow:
	stow --dotfiles -vt ~ home
	stow --dotfiles -vt ~/.config config
	stow --dotfiles -vt ~/.local local

restow:
	stow --dotfiles -Rvt ~ home
	stow --dotfiles -Rvt ~/.config config
	stow --dotfiles -Rvt ~/.local local

stow-min:
	stow --dotfiles -vt ~ home $(call stow-only,home,.docker .vimrc)
	stow --dotfiles -vt ~/.config config $(call stow-only,config,fish git nvim tmux)
	stow --dotfiles -vt ~/.local local $(call stow-only,local,)

restow-min:
	stow --dotfiles -Rvt ~ home $(call stow-only,home,.docker .vimrc)
	stow --dotfiles -Rvt ~/.config config $(call stow-only,config,fish git nvim tmux)
	stow --dotfiles -Rvt ~/.local local $(call stow-only,local,)
