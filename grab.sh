# Source this from ~/.bashrc.d/ (Fedora) or ~/.zshrc (macOS).
# Clones with `git grab` and then changes into the repository.
grab() {
  local dir
  dir="$(git grab "$@")" && cd "$dir"
}
