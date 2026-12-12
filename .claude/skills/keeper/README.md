# keeper

Claude Code の作業中に出てきた知識のうち、後でまた使えそうなもの(設定方法、仕組み、手順など)を、出典付きの短いノートにして Obsidian の vault に残す skill です。

- ノートに残すよう頼むと、会話から下書きを作ります。
- セッションの終わりに、その日に出てきた、また使えそうな話題を一覧にして、Claude からノートに残すか提案します(任意の設定)。
- 下書きに書く事実はすべて出典で確かめ、確かめたページのリンクを載せます。
- 保存の前に必ず下書きを見せ、OK をもらってから保存します。git の commit はしません。

## 初回の設定

初めて使うと、Claude が次のことを聞きます。

1. vault の絶対パス
2. ノートを置くフォルダ(初期値は `notes`)
3. セッションの終わりでの提案を有効にするため、`~/.claude/CLAUDE.md` に数行を追記してよいか

答えは skill フォルダの `config.json` に保存されます。設定を変えたいときは `config.json` を直接編集するか、削除して設定し直してください。

CLAUDE.md への追記は、自分で足すこともできます。文面は `SKILL.md` の「0. 設定を読む」にあります。

## ノートの書式

例: `2026-12-04-gitattributes-binary.md`

````markdown
---
created: 2026-12-04
aliases:
  - gitattributes の binary 指定
tags:
  - git
summary: binary を指定すると、text=auto による改行変換・テキスト差分・マージが無効になる
context: Obsidian vault を git 管理する準備で .gitattributes を書いていたとき
---

# gitattributes の binary 指定

## 設定例

`.gitattributes` に書く内容:

```gitattributes
* text=auto eol=lf

# 画像は改行変換しない
*.png binary
*.jpg binary
```

## binary とは

- **`binary` を付けたファイルは、改行変換・テキスト差分・マージの対象外になる。**
- 3つの属性をまとめてオフにする省略形で、次の2行は同じ意味になる。属性名の前の `-` は、その属性をオフにする。

```gitattributes
*.png binary
*.png -text -diff -merge
```

## 画像に付ける理由

- `text=auto` は、Git がテキストと判定したファイルの改行を変換する。
- 画像がテキストと誤判定されると、中身が書き換わって壊れる。

## テキストかどうかの判定

ファイル全体を見て、次のどれかがあればバイナリとみなす。

- NUL バイトがある
- 単独の CR(直後が LF でない CR)がある
- 制御文字が、印字できる文字の 1/128 より多い

## 出典
- [gitattributes](https://git-scm.com/docs/gitattributes)
- [git/convert.c](https://raw.githubusercontent.com/git/git/master/convert.c)
````

ファイル名は `2026-12-04-gitattributes-binary.md` のように、日付と英小文字の短い題をつなげます。日本語の題は `#` の見出しと `aliases` に入れるので、Obsidian のクイックスイッチャーで日本語でも探せます。

`obsidian:obsidian-markdown` skill が入っていれば、Obsidian 形式の書き方はそれに従います。
