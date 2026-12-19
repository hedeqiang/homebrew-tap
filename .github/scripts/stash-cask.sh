#!/usr/bin/env bash
# Point Casks/stash.rb at the newest published Stash release (pre-releases included).
# The ZIP is downloaded and hashed here; the cask is never copied from the release.
# Keep the cask in step with render_cask in hedeqiang/stash Scripts/release.sh.
set -euo pipefail

repo=hedeqiang/stash
cask=Casks/stash.rb
fail() { echo "error: $*" >&2; exit 1; }

tag=$(gh release list --repo "$repo" --exclude-drafts --limit 30 --json tagName,publishedAt \
    --jq 'sort_by(.publishedAt) | last | .tagName')
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-(alpha|beta|rc)\.[0-9]+)?$ ]] || fail "unexpected tag '$tag'"
version=${tag#v}
archive="Stash-$version.zip"

if grep -qxF "  version \"$version\"" "$cask"; then
    echo "$cask already points at $version"
    exit 0
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "$tag" --repo "$repo" --pattern "$archive" --pattern SHA256SUMS --dir "$work"

# SHA256SUMS must list exactly this archive, and the archive must match it.
[[ "$(wc -l < "$work/SHA256SUMS" | tr -d ' ')" == 1 ]] || fail 'SHA256SUMS should list one file'
listed=$(awk '{print $2}' "$work/SHA256SUMS" | sed 's/^\*//')
[[ "$listed" == "$archive" ]] || fail "SHA256SUMS lists '$listed', expected '$archive'"
(cd "$work" && sha256sum --check --strict SHA256SUMS)
sha=$(sha256sum "$work/$archive" | cut -d ' ' -f 1)
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || fail 'could not hash the archive'

cat > "$cask" <<RUBY
cask "stash" do
  version "$version"
  sha256 "$sha"

  url "https://github.com/$repo/releases/download/v#{version}/Stash-#{version}.zip"
  name "Stash"
  desc "Menu bar capture, clipboard history and translation"
  homepage "https://github.com/$repo"

  auto_updates true
  depends_on macos: :sequoia

  app "Stash.app"
end
RUBY
ruby -c "$cask" > /dev/null
echo "version=$version" >> "${GITHUB_OUTPUT:-/dev/null}"
echo "Updated $cask to $version ($sha)"
