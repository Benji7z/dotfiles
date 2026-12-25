# PKGBUILDs

Custom Arch Linux packages for CLI tools I use.

## Build & install

```bash
cd pkgbuilds/<package>
makepkg -si
```

## Included

- eza — modern ls replacement
- bat — cat with wings
- starship — cross-shell prompt
- fzf — fuzzy finder
- ripgrep — fast search
- fd — find alternative
- zoxide — smarter cd

Update `pkgver` and `sha256sums` before building if upstream releases a new version.
