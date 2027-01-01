# git-flow-hook

ブランチ名からタスクIDを抽出し、コミットメッセージに自動的に付与する軽量なGit hookです。

## 特徴

- **タスクIDの自動抽出**: `feature/id/{taskId}/{anything}` のパターンに従うブランチ名からタスクIDを自動抽出します。
- **スマートなコミット**: コミットメッセージの1行目にタスクIDを付与し、2行目以降は変更しません。
- **重複防止**: すでに1行目にタスクIDが含まれている場合は、二重に付与されるのを防ぎます。
- **高いカスタマイズ性**:
  - カスタムprefix（例: `refs #`, `ID:` など）の指定が可能。
  - prefixなしの設定も可能。
- **リモートインストール**: このリポジトリをクローンせず、1行のコマンドでインストールできます。

## インストール

`git` と `curl` が必要です。hook を入れたいリポジトリの内側（サブディレクトリからでも可）で以下のコマンドを実行してください。このリポジトリをクローンする必要はありません。

```bash
script="$(curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh)" && /bin/bash -c "$script"
```

`&&` により、`curl` が失敗した場合はインストーラを実行せず、ダウンロード失敗を成功扱いにもしません。以下のオプション例における `_` はプレースホルダで、オプションをインストーラの引数として渡すために使います。

### オプション

- `--prefix="YOUR_PREFIX"`: カスタムprefixを指定（デフォルト: `refs #`）。

  ```bash
  script="$(curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh)" && /bin/bash -c "$script" _ --prefix="YOUR_PREFIX"
  ```

- `--no-prefix`: prefixなしでインストール。

  ```bash
  script="$(curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh)" && /bin/bash -c "$script" _ --no-prefix
  ```

> **セキュリティ上の注意:** 上記のURLからコードをダウンロードして実行するため、公式URLからのみ実行してください。実行前に中身を確認する場合は、実行せずに取得できます：`curl -fsSL https://raw.githubusercontent.com/eaglesakura/git-commit-comment-ref/main/install.sh`

### ローカルインストール（代替）

`install.sh` を手元に既に持っている場合は、直接実行することもできます。

```bash
./install.sh [--prefix="YOUR_PREFIX"] [--no-prefix]
```

## ブランチ命名規則

タスクIDを自動付与するためには、ブランチ名が以下のパターンに従っている必要があります。
`{type}/id/{taskId}/{suffix}`

**例:**

- `feature/id/123/my-feature` $\rightarrow$ コミットメッセージは `[メッセージ] refs #123`
- `fix/id/task-abc/bug-fix` $\rightarrow$ コミットメッセージは `[メッセージ] refs #task-abc`

**対象外の例 (無視されます):**

- `main` (トークン不足)
- `feature/123` (トークン不足)

## 使用例

1. ブランチを作成: `git checkout -b feature/id/456/login-fix`
2. コミットを実行: `git commit -am "login bugを修正"`
3. 結果としてのコミットメッセージ:

   ```text
   login bugを修正 refs #456
   ```

## ライセンス

MIT
