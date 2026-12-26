
src=$1
pattern=$2
colors=("black" "blue" "cyan" "green" "light_blue" "light_gray" "lime" "magenta" "orange" "pink" "purple" "red" "white" "yellow")

for color in "${colors[@]}"; do
  outfile="${pattern//\{color\}/$color}"
  echo "Processing color: $color, output file: $outfile"
  if [ $src != $outfile ]; then
    cp "$src" "$outfile"
  fi
done