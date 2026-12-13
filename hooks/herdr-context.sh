#!/usr/bin/env bash
# Claude Code の SessionStart フック。herdr-core の端末（Herdr app のペインなど）で起動したときだけ、Herdr の中にいることと手引きの在りかを context に入れる。
# 手引きの本文はここでは出さない。フックの出力は 10,000 文字を超えると context に入らずファイルに逃がされるうえ、
# 手引き（herdr-app --skill は 1.5 万文字、hc --skill は 2.3 万文字）は Herdr の更新で伸びるため。
# 本文はこのプラグインの herdr-app / hc スキルが、呼ばれたときにその場で CLI から取り出す。
[ -n "$HC_TERMINAL_ID" ] || exit 0

cat <<EOF
# Herdr の中で動いている

この Claude Code は herdr-core の端末 \`$HC_TERMINAL_ID\` で動いている（Herdr app のペインか、hc run で起動された端末）。これは端末の番地で、ペイン ID ではない。
- 画面（スペース・タブ・ペイン・レイアウト）を見る・変えるのは \`herdr-app\`。実行する前に Skill ツールで \`herdr:herdr-app\` スキルを読む。
- 端末やエージェントを起動・送信・待機・読み取りするのは \`hc\`。実行する前に Skill ツールで \`herdr:hc\` スキルを読む。
- スキルが使えないときは \`herdr-app --skill\` / \`hc --skill\` を実行して読む。
- レイアウト・キー・settings.json・mod を変えるときは、先に \`~/.config/herdr-app/AGENTS.md\` と、その横の \`.d.ts\` を読む。
- 自分が起動していない端末・サーバー・アプリは止めない。引数なしの \`herdr-app\` は窓を開くので、調べる目的では実行しない。
EOF
exit 0
