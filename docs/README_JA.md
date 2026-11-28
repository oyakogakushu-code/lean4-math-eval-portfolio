# Lean 4 数学形式化・証明評価ポートフォリオ

このプロジェクトは、数学の問題をLean 4で厳密な命題として定義し、参考証明を作り、AI生成の数学的主張に対して反例や修正命題を提示するための作品集です。

## 内容

| モジュール | 主なテーマ |
| --- | --- |
| `Algebra.lean` | 展開・因数分解・平方完成・不等式・Cauchy–Schwarz |
| `AffineFunctions.lean` | 1次関数の点傾き表示、通過点、補間、座標の変換 |
| `CoordinateGeometry.lean` | 三角形の符号付き2倍面積、平行移動・せん断・拡大縮小 |
| `FiniteProbability.lean` | サイコロ2個の36通り、和の分布、正確な確率 |
| `ProofAudits.lean` | 間違った数学的主張の反例と、条件を補った正しい命題 |

形式化した数学的証明は、一般に**見た目が正しいだけでは不十分**です。Leanが定理の型と証明を検査できて初めて「機械検証済み」と表現できます。

## 最重要：まだビルド未検証

作成環境にLean実行環境がないため、コードの構造や数学的な内容は確認していますが、`lake build` を実行した結果はまだありません。**GitHub Actionsが緑色になるまでは、採用応募に「検証済みのLeanプロジェクト」と記載しないでください。**

Lean 4とMathlibの組み合わせは `v4.35.0` に固定しています。Macのターミナルで以下を実行して確認できます。

```bash
lake update
lake exe cache get
lake build
```

## GitHub公開までの手順

1. ZIPを解凍する。
2. `docs/PUBLISHING.md` に沿って、他のアプリのリポジトリとは別に新しい公開リポジトリを作る。
3. コードをGitHubにアップロードする。
4. 「Actions」のビルド結果が成功か確認する。失敗したら修正して再実行する。
5. コードの意図を自分で説明できる状態にし、本人が実施した修正や追加の証明をコミットする。

## 応募実績としての書き方

作品の目的は、自分の**数学的な理解と形式化・検証の能力を具体的に示すこと**です。AIの支援を受けて作成した原案を、自分が独立して開発した過去の実績として装うべきではありません。公開前に各証明を確認し、少なくとも数件は自力で修正・発展させると面接でも説明しやすくなります。

英語での説明例：

> I am building a Lean 4 portfolio that formalizes algebra, coordinate geometry, finite probability, and common proof failures. The initial code was AI-assisted, and I am reviewing and validating each theorem with Lean before presenting the project as verified work.
