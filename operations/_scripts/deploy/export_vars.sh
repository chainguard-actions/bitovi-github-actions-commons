#!/bin/bash
# Export variables to GHA

echo "::group::Passing vars to GH"
if [[ "$TF_STACK_DESTROY" != "true" ]]; then
  BO_OUT="$GITHUB_ACTION_PATH/operations/bo-out.env"
  echo "Check for $BO_OUT"
  if [ -s "$BO_OUT" ]; then
    echo "Outputting bo-out.env to GITHUB_OUTPUT"
    while IFS= read -r line || [ -n "$line" ]; do
      safe=$(printf '%s' "$line" | tr -d '\n\r')
      [ -z "$safe" ] && continue
      # Only pass plain key=value entries (no heredoc-style 'name<<DELIM' blocks)
      if [[ "$safe" =~ ^[A-Za-z_][A-Za-z0-9_-]*= ]]; then
        printf '%s\n' "$safe" >> "$GITHUB_OUTPUT"
      else
        echo "Skipping malformed output line"
      fi
    done < "$BO_OUT"
  else
    echo "BO_OUT is not a file or it's empty"
  fi
else
  echo "Destroy process executed. No variables to be exported."
fi
echo "::endgroup::"