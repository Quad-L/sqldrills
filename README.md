# sqldrills

SQL のテクニック（ウィンドウ関数、CTE、実行計画、トランザクションなど）を、問題を解きながら身につける練習帳です。
PostgreSQL 18 を使います。

## 動かし方

```sh
cp .env.example .env   # .env にパスワードを入れる
docker compose up -d
```

初めて起動したときに、`schema/` の表と `seed/` のデータが自動で入ります。
データを最初の状態に戻したいときは、DB ごと消して起動し直します。

```sh
docker compose down -v   # -v: データも消す
docker compose up -d
```

## 問題の解き方

問題は `drills/<章>/<番号>_<短い名前>/README.md` にあります。
同じフォルダに `expected.txt`（期待する結果）と `answer.sql`（答え）を書き、答え合わせをします。
解いたあとの模範解答は `model.sql` に置きます（`answer.sql` は自分の答えのまま残し、見比べられるようにする）。

```sh
bash check.sh drills/01_window/01_first_actions
```

## DB に直接つなぐ

```sh
docker compose exec postgres sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
```
