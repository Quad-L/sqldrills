#!/usr/bin/env bash
# 答え合わせ。問題のフォルダの answer.sql を実行し、結果が expected.txt と同じか確かめる。
#
# 使い方: bash check.sh drills/01_window/01_first_actions
#
# 結果は「1行目が列名、2行目から値、列は | で区切る」形で出す。
# expected.txt もこの形で書く（最後の「(3 rows)」のような行は書かない）。
set -euo pipefail

dir="${1:?問題のフォルダを指定してください}"
dir="${dir%/}"

for f in answer.sql expected.txt; do
    if [ ! -f "$dir/$f" ]; then
        echo "$dir/$f がありません" >&2
        exit 2
    fi
done

# -X: 個人の設定を読まない / -q: 余計な表示をしない / -A -F '|': | 区切り
# -P footer=off: 「(3 rows)」を出さない / ON_ERROR_STOP: エラーなら止める
actual=$(docker compose exec -T postgres sh -c \
    'psql -X -q -A -F "|" -P footer=off -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB"' \
    < "$dir/answer.sql")

# Windows のエディタで保存した改行（CRLF）の違いは無視する
if diff --strip-trailing-cr <(printf '%s\n' "$actual") "$dir/expected.txt"; then
    echo "OK: 期待する結果と一致しました"
else
    echo "NG: 上の差分を見てください（< が実際の結果、> が期待する結果）"
    exit 1
fi
