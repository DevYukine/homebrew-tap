#!/usr/bin/env bash
# Usage: scripts/bump.sh <tag> <SHA256SUMS path>
# Rewrites the version and every sha256 in the formula and the cask.
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "usage: $0 <tag> <SHA256SUMS path>" >&2
  exit 2
fi

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ ! "$1" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "bump: tag must look like v1.2.3, got '$1'" >&2
  exit 1
fi
version="${1#v}"
current="$(sed -n 's/^[[:space:]]*version "\([^"]*\)"$/\1/p' "$root/Casks/rom-converto-gui.rb")"
if [[ -z "$current" ]]; then
  echo "bump: cannot find the current version in the cask" >&2
  exit 1
fi
if [[ "$current" != "$version" && "$(printf '%s\n%s\n' "$current" "$version" | sort -V | sed -n 1p)" != "$current" ]]; then
  echo "bump: refusing to downgrade from $current to $version" >&2
  exit 1
fi

# perl instead of sed -i, which differs between BSD and GNU.
perl - "$1" "$2" "$root/Formula/rom-converto.rb" "$root/Casks/rom-converto-gui.rb" <<'PERL'
use strict;
use warnings;

my ($tag, $sums_path, $formula_path, $cask_path) = @ARGV;
$tag =~ /\Av(\d+\.\d+\.\d+)\z/ or die "bump: tag must look like v1.2.3, got '$tag'\n";
my $version = $1;

my %sums;
open(my $sums_fh, '<', $sums_path) or die "bump: cannot read $sums_path: $!\n";
while (my $line = <$sums_fh>) {
  $line =~ s/\r?\n\z//;
  next if $line eq '';
  $line =~ /\A([0-9a-f]{64}) [ *](.+)\z/ or die "bump: malformed line in $sums_path: $line\n";
  die "bump: duplicate entry for $2 in $sums_path\n" if exists $sums{$2};
  $sums{$2} = $1;
}
close($sums_fh);

sub sum_for {
  my ($asset) = @_;
  return $sums{$asset} // die "bump: $asset missing from $sums_path\n";
}

sub slurp {
  my ($path) = @_;
  open(my $fh, '<', $path) or die "bump: cannot read $path: $!\n";
  local $/;
  return scalar <$fh>;
}

sub expect {
  my ($what, $got, $want) = @_;
  die "bump: expected $want $what, replaced $got\n" if $got != $want;
}

my %out;

my $formula = slurp($formula_path);
my $asset;
my $shas = 0;
my $urls = ($formula =~ s{/download/v[^/"]+/}{/download/v$version/}g);
expect('url tags in the formula', $urls, 4);
my @lines = split /^/, $formula, -1;
for my $line (@lines) {
  if ($line =~ m{^\s*url ".*/(rom-converto-cli-[^"/]+)"}) {
    $asset = $1;
  } elsif ($line =~ /^(\s*sha256 ")[0-9a-f]{64}(")/) {
    die "bump: sha256 without a preceding url in the formula\n" unless defined $asset;
    my $sum = sum_for($asset);
    $line =~ s/^(\s*sha256 ")[0-9a-f]{64}(")/$1$sum$2/;
    $asset = undef;
    $shas++;
  }
}
expect('sha256 lines in the formula', $shas, 4);
$out{$formula_path} = join('', @lines);

my $cask = slurp($cask_path);
my $versions = ($cask =~ s/^(\s*version ")[^"]+(")$/$1$version$2/mg);
expect('version line in the cask', $versions, 1);
my %cask_assets = (
  arm   => 'rom-converto-gui-macos-arm64.dmg',
  intel => 'rom-converto-gui-macos-x64.dmg',
);
$shas = 0;
for my $arch (sort keys %cask_assets) {
  my $sum = sum_for($cask_assets{$arch});
  $shas += ($cask =~ s/(\b$arch:\s+")[0-9a-f]{64}(")/$1$sum$2/g);
}
expect('sha256 values in the cask', $shas, 2);
$out{$cask_path} = $cask;

for my $path (sort keys %out) {
  next if slurp($path) eq $out{$path};
  open(my $fh, '>', "$path.tmp") or die "bump: cannot write $path.tmp: $!\n";
  print $fh $out{$path};
  close($fh) or die "bump: cannot write $path.tmp: $!\n";
  rename("$path.tmp", $path) or die "bump: cannot replace $path: $!\n";
}
PERL
