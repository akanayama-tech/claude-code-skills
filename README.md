# Claude Code Skills Collection

海外でじわじわ広がっている実用的なClaude Codeプラグイン5選を、カスタムスキルとして実装したもの。

## Skills

| Command | Description |
|---------|-------------|
| `/superpowers` | 計画→TDD→検証のフルプロセス。Claudeが「動きます」と言い張るのを防ぐ |
| `/frontend-design` | タイポグラフィ・配色・スペーシングを意図的に設計させる |
| `/simplify` | 直近の変更コードをクリーンアップ。テスト前後で壊れていないか検証 |
| `/playground` | 自己完結のシングルファイルHTML。ブラウザで開けば即動く |
| `/pr-review` | 5つの専門観点（正確性・テスト・セキュリティ・設計・性能）で並列レビュー |

## Install

```bash
# Clone
git clone https://github.com/<your-username>/claude-code-skills.git

# シンボリックリンクでグローバルスキルに登録（Windows）
# 管理者権限のPowerShellで実行
$skills = Get-ChildItem -Directory "<clone先パス>"  -Exclude ".git"
foreach ($s in $skills) {
    New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.claude\skills\$($s.Name)" -Target $s.FullName -Force
}

# macOS / Linux
ln -sf $(pwd)/*/ ~/.claude/skills/
```

または手動で各フォルダを `~/.claude/skills/` にコピー。

## Usage

```
# 大きな機能を実装するとき
/superpowers 認証機能をJWTで追加

# UIを作るとき
/frontend-design ダッシュボードのメトリクスカード

# 実装後のクリーンアップ
/simplify src/api/

# ちょっとしたツールをサッと作る
/playground JSONビューア

# PRを出す前のセルフレビュー
/pr-review
```

スキルはスタック可能。`/superpowers` で計画・実装 → `/simplify` でクリーンアップ → `/pr-review` でレビュー。

## Not Included

**Claude in Chrome**（ブラウザ操作）はMCPサーバーのセットアップが必要なため未収録。Playwright MCP等を別途導入する。

## License

MIT
