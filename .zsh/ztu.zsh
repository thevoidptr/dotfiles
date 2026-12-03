mklab() {
  if [[ -z "$1" ]]; then
    echo "Usage: mklab <folder_name> [number_of_tasks]"
    return 1
  fi

  local dir="$1"
  local count="${2:-1}"

  if [[ -e "$dir" ]]; then
    echo "Error: '$dir' already exists" >&2
    return 1
  fi

  if [[ ! "$count" =~ '^[1-9][0-9]*$' ]]; then
    echo "Error: number_of_tasks must be a positive integer (got '$count')" >&2
    return 1
  fi

  mkdir "$dir" && cd "$dir" || return 1
  git init -b main >/dev/null

  cat << 'EOF' > .gitignore
.kdev4/
*.kdev4
build/
EOF

  cat << EOF > CMakeLists.txt
cmake_minimum_required(VERSION 3.20)
project(${dir//-/_} C)

set(CMAKE_C_STANDARD 17)
set(CMAKE_C_STANDARD_REQUIRED ON)

EOF

  if (( count == 1 )); then
    echo "add_executable(${dir//-/_} main.c)" >> CMakeLists.txt
    cat << 'EOF' > main.c
#include <stdio.h>

int main(void) {
    printf("Hello, World!\n");
    return 0;
}
EOF
  else
    for i in {1..$count}; do
      mkdir "task$i"
      echo "add_subdirectory(task$i)" >> CMakeLists.txt
      echo "add_executable(task$i main.c)" > "task$i/CMakeLists.txt"
      cat << 'EOF' > "task$i/main.c"
#include <stdio.h>

int main(void) {
    printf("Task running...\n");
    return 0;
}
EOF
    done
  fi

  echo "Ready: created '$dir' (tasks: $count)"
}
