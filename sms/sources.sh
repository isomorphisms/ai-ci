#!/bin/sh
set -eu

usage() {
    printf '%s\n' 'usage: sources.sh select MANIFEST AICI_REF AICI_SHA | verify MANIFEST AICI_REF AICI_SHA SELECTION AICI IDRIC IDRIC_NET AZ EVIDENCE' >&2
    exit 2
}

fail() {
    printf 'sms-source: %s\n' "$1" >&2
    exit 1
}

[ "$#" -ge 4 ] || usage
mode=$1 manifest=$2 aici_ref=$3 aici_sha=$4
shift 4
case "$mode:$#" in select:0|verify:6) ;; *) usage ;; esac

tab=$(printf '\t')
header="role${tab}repository${tab}requested_ref${tab}resolved_sha${tab}receipt_owner"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT HUP INT TERM

is_sha() {
    [ "${#1}" -eq 40 ] || return 1
    case "$1" in *[!0123456789abcdef]*) return 1 ;; esac
}

git check-ref-format "refs/heads/$aici_ref" || fail 'invalid ai-ci event ref'
is_sha "$aici_sha" || fail 'invalid ai-ci event SHA'

# The lane has four executable roles, each with an established source owner.
# Manifest refs may move. A different repository or role needs explicit review.
awk -F '\t' '
    BEGIN {
        repo["compiler"] = "dilapidated-shed/Idric"
        repo["parser"] = "dilapidated-shed/Idric-Net"
        repo["service"] = "Ashtray-Archer/az"
        repo["acceptance"] = "isomorphisms/ai-ci"
    }
    NR == 1 && $0 != "lane\trepository\trequested_ref\trole\treceipt_owner" { exit 1 }
    $1 == "sms" {
        if (NF != 5 || !($4 in repo) || $2 != repo[$4] || $5 != repo["acceptance"] ||
            ($4 == "acceptance" && $3 != "ai-ci") || $3 == "" || ++seen[$4] != 1) exit 1
        print $4 "\t" $2 "\t" $3 "\t" $5
    }
    END { for (role in repo) if (seen[role] != 1) exit 1 }
' "$manifest" > "$work/manifest" || fail 'invalid SMS roles, repositories, or receipt owner in manifest'

if [ "$mode" = select ]; then
    printf '%s\n' "$header" > "$work/selection"
    while IFS="$tab" read -r role repository requested_ref owner; do
        if [ "$role" = acceptance ]; then
            requested_ref=$aici_ref
            sha=$aici_sha
        else
            full_ref=refs/heads/$requested_ref
            git check-ref-format "$full_ref" || fail "invalid ref for $role"
            row=$(git ls-remote --exit-code --refs "https://github.com/$repository.git" "$full_ref") ||
                fail "cannot resolve $repository@$requested_ref"
            sha=${row%%"$tab"*}
            is_sha "$sha" && [ "$row" = "$sha$tab$full_ref" ] || fail "ambiguous or invalid ref result for $role"
        fi
        printf '%s\t%s\t%s\t%s\t%s\n' "$role" "$repository" "$requested_ref" "$sha" "$owner" >> "$work/selection"
    done < "$work/manifest"
    cat "$work/selection"
    exit 0
fi

selection=$1 aici=$2 idric=$3 idric_net=$4 az=$5 evidence=$6
[ "$(sed -n '1p' "$selection")" = "$header" ] || fail 'invalid SMS selection header'
awk -F '\t' -v event_ref="$aici_ref" -v event_sha="$aici_sha" '
    NR == FNR { expected[$1] = $0; next }
    FNR == 1 { next }
    {
        role = $1
        split(expected[role], row, "\t")
        ref = (role == "acceptance" ? event_ref : row[3])
        if (NF != 5 || !(role in expected) || ++seen[role] != 1 ||
            $2 != row[2] || $3 != ref || $5 != row[4] || length($4) != 40 ||
            $4 !~ /^[0-9a-f]+$/ || (role == "acceptance" && $4 != event_sha)) exit 1
    }
    END { for (role in expected) if (seen[role] != 1) exit 1 }
' "$work/manifest" "$selection" || fail 'SMS selection differs from manifest or ai-ci event source'

sed '1d' "$selection" > "$work/observed"
while IFS="$tab" read -r role repository requested_ref sha owner; do
    case "$role" in
        acceptance) checkout=$aici ;;
        compiler) checkout=$idric ;;
        parser) checkout=$idric_net ;;
        service) checkout=$az ;;
    esac
    sh "$aici/source-integrity/run.sh" "$checkout" "$repository" "$sha" "$evidence/$role" -- true ||
        fail "$role checkout differs from selected source"
done < "$work/observed"
