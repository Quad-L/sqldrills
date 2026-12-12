#!/usr/bin/env bash
# 答え合わせ。問題のフォルダの answer.sql を実行し、結果が expected.txt と同じか確かめる。
#
# 使い方: bash check.sh drills/01_window/01_first_actions
#
# 結果は「1行目が列名、2行目から値、列は | で区切る」形で出す。
# expected.txt もこの形で書く（最後の「(3 rows)」のような行は書かない）。
# 改行の種類（LF / CRLF）や、最後の行のあとの改行の有無は気にしなくてよい。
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

# 書き方の小さな違いは無視する:
#   - Windows のエディタで保存した改行（CRLF）→ tr で \r を消す
#   - 最後の行のあとの改行の有無 → $(...) は末尾の改行をすべて取り除くので、
#     actual と同じく printf で改行を1つだけ付け直してそろえる
expected=$(tr -d '\r' < "$dir/expected.txt")

if diff <(printf '%s\n' "$actual") <(printf '%s\n' "$expected"); then
    echo "OK: 期待する結果と一致しました"
else
    echo "NG: 上の差分を見てください（< が実際の結果、> が期待する結果）"
    exit 1
fi
