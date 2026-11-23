#!/bin/bash
#e.g. 2 -> 3 (1 + 2)
#e.g. 8 -> 36 (1 + 2 + 3 + 4 + 5 + 6 + 7 + 8)

sum() {
  local n=$1
  if ((n <= 0)) ; then
    echo 0
  else
    echo $(($(sum $((--n))) + n))
  fi
}

sum "$1"
