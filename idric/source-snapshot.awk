BEGIN { FS = "\t" }

function reject(reason) {
  printf "source snapshot row %d: %s\n", NR, reason > "/dev/stderr"
  bad = 1
}

function oid(value) {
  return length(value) == 40 && value ~ /^[0-9a-f]+$/ && value ~ /[1-9a-f]/
}

function utc(value) {
  return value ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ &&
    substr(value, 1, 4) + 0 > 0 && substr(value, 6, 2) + 0 >= 1 && substr(value, 6, 2) + 0 <= 12 &&
    substr(value, 9, 2) + 0 >= 1 && substr(value, 9, 2) + 0 <= 31 &&
    substr(value, 12, 2) + 0 <= 23 && substr(value, 15, 2) + 0 <= 59 && substr(value, 18, 2) + 0 <= 60
}

NR == 1 {
  if ($0 != "repository\tref\tcommit\ttree\tobserved_at\tsource_count\tpaths_sha256")
    reject("invalid header")
  next
}

{
  if (NF != 7 || $1 !~ /^[A-Za-z0-9._-]+\/[A-Za-z0-9._-]+$/ || $2 == "" || $2 ~ /[[:space:][:cntrl:]\\]/) {
    reject("invalid repository or ref")
    next
  }
  if (!oid($3) || !oid($4)) reject("missing or malformed commit or tree")
  if (!utc($5)) reject("invalid observation timestamp")
  if ($6 !~ /^(0|[1-9][0-9]*)$/ || length($7) != 64 || $7 !~ /^[0-9a-f]+$/)
    reject("invalid path count or digest")
  if (seen[tolower($1)]++) reject("duplicate repository")
  if (previous != "" && previous > $1) reject("repositories are out of order")
  previous = $1
  print
}

END {
  if (NR < 2) reject("no repository observations")
  exit bad
}
