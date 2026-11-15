find ~/Downloads/ -name '*.docx' -exec sh -c '
  for f do
    pandoc "$f" -t gfm -o "${f%.docx}.md"
  done
' sh {} +
