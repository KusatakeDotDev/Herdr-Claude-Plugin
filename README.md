# herdr (Claude Code plugin)

Herdr の中で起動した Claude Code に、`herdr-app` と `hc` の使い方を教えるプラグイン。

- **SessionStart フック**: `$HC_TERMINAL_ID` があるときだけ、Herdr の中にいることと手引きの在りかを短く伝える。Herdr の外では何も出さない。
- **スキル `herdr:herdr-app` / `herdr:hc`**: 呼ばれた時点で `herdr-app --skill` / `hc --skill` を実行し、入っている Herdr の手引きを全文読む。Herdr の更新に追随する。

## インストール

```
/plugin marketplace add KusatakeDotDev/Herdr-Claude-Plugins
/plugin install herdr@herdr-claude-plugins
```

## 必要なもの

- `herdr-app` と `hc` が PATH にあること
- `bash`（Windows では Git Bash）
