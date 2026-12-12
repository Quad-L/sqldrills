# 01-01 各プレイヤーの最初の3つの行動

## 問題

`action_logs` から、**プレイヤーごとに、最初の3つの行動**を取り出す。

出す列（この順番、この名前で）:

| 列 | 中身 |
|---|---|
| `player_name` | プレイヤーの名前 |
| `action_no` | そのプレイヤーの何番目の行動か（時刻の早い順に 1, 2, 3） |
| `location_name` | 行動した場所の名前 |
| `action_type` | 行動の種類 |

並び順: `player_name` の順、同じプレイヤーの中では `action_no` の順。

## 進め方

1. データを見て、**期待する結果を先に** `expected.txt` に書く（書き方は下）。
2. `answer.sql` に SQL を書き、`bash check.sh drills/01_window/01_first_actions` で確かめる。
3. 別の書き方があれば比べる。
4. 分かったこと・間違えたことを、このファイルの下に書き足す。

`expected.txt` の書き方（1行目が列名、列は `|` で区切る。空白は入れない）:

```text
player_name|action_no|location_name|action_type
aki|1|...|...
```

## ふり返り
WINDOW関数でORDERBY句で選択したカラムにが同じ値がある場合の動作
- `ROW_NUMBER()`：同じ値でも別の番号。どちらが先かは決まらないので、主キーで順番を決めきる
- `RANK()`：同じ値には同じ番号（次の番号を飛ばす）
- `DENSE_RANK()`：同じ値には同じ番号（次の番号を飛ばさない）