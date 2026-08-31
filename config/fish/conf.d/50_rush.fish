set -gx RUSH_ROOT ~/.local/share/rush
set -gx RUSH_CONFIG ~/.config/rush/config

mkdir -p $RUSH_ROOT (dirname $RUSH_CONFIG)
