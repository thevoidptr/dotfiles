# Group Project Tree (Subgroups + Repositories)
gltree() {
  local group="${1:-$GLAB_DEFAULT_GROUP}"
  if [[ -z "$group" ]]; then
    echo "Usage: gltree <group>"
    return 1
  fi
  glab api "groups/${group}/projects?include_subgroups=true&per_page=100" \
    | jq -r '.[].path_with_namespace' \
    | sort -V \
    | tree --fromfile
}

# List of members and their access levels in the group
glmembers() {
  local group="${1:-$GLAB_DEFAULT_GROUP}"
  if [[ -z "$group" ]]; then
    echo "Usage: glmembers <group>"
    return 1
  fi
  glab api "groups/${group}/members/all" \
    | jq -r '.[] | "\(.username) — access_level: \(.access_level)"'
}
