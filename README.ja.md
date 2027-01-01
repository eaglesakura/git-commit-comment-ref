# git-flow-hook

ブランチ名からタスクIDを抽出し、コミットメッセージに自動的に付与する軽量なGit hookです。

## 特徴

- **タスクIDの自動抽出**: `feature/id/{taskId}/{anything}` のパターンに従うブランチ名からタスクIDを自動抽出します。
- **スマートなコミット**: コミットメッセージの1行目にタスクIDを付与し、2行目以降は変更しません。
- **重複防止**: すでに1行目にタスクIDが含まれている場合は、二重に付与されるのを防ぎます。
- **高いカスタマイズ性**:
  - カスタムprefix（例: `refs #`, `ID:` など）の指定が可能。
  - prefixなしの設定も可能。
- **簡単なインストール**: 1行のコマンドでインストール完了。

## インストール

Gitリポジトリのルートディレクトリで以下のコマンドを実行してください。

```bash
./install.sh
```

### オプション

- `--prefix="YOUR_PREFIX"`: カスタムprefixを指定（デフォルト: `refs #`）。
- `--no-prefix`: prefixなしでインストール。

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
