SWIFTPM=swift package

# =============================================================================
# プロジェクトを開く
# =============================================================================

open:
	open Package.swift

open-example:
	open Example/PageFlowExample/PageFlowExample.xcodeproj

# =============================================================================
# セットアップ
# =============================================================================

## 初回セットアップ（Homebrewの依存関係 + LSP設定）
bootstrap: setup setup-lsp
	@echo "✅ セットアップ完了！"
	@echo ""
	@echo "次のステップ:"
	@echo "  1. Cursorを再起動してください"
	@echo "  2. make open-example でExampleプロジェクトを開けます"

## Homebrewの依存関係をインストール
setup:
	@echo "📦 Homebrewの依存関係をインストール中..."
	brew bundle --file=Brewfile

## SourceKit-LSP用のbuildServer.jsonを生成（Cursor/VSCode向け）
setup-lsp:
	@echo "🔧 buildServer.json を生成中..."
	@if [ ! -d "Example/PageFlowExample/PageFlowExample.xcodeproj" ]; then \
		echo "❌ エラー: PageFlowExample.xcodeprojが見つかりません"; \
		exit 1; \
	fi
	@cd Example/PageFlowExample && \
		xcode-build-server config -scheme PageFlowExample -project PageFlowExample.xcodeproj
	@echo "✅ buildServer.json を生成しました"

# =============================================================================
# ビルド・テスト
# =============================================================================

## ライブラリをビルド
build:
	$(SWIFTPM) build

## テストを実行
test:
	$(SWIFTPM) test

## クリーンビルド
clean:
	$(SWIFTPM) reset
	rm -rf .build

# =============================================================================
# コードフォーマット
# =============================================================================

## 全てのSwiftファイルをフォーマット
format:
	@echo "🎨 Swiftファイルをフォーマット中..."
	@xcrun swift-format format --in-place --recursive Sources Tests Example
	@echo "✅ フォーマット完了"

## フォーマットチェック（CI用・変更は行わない）
format-check:
	@echo "🔍 フォーマットをチェック中..."
	@xcrun swift-format lint --recursive Sources Tests Example
	@echo "✅ フォーマットチェック完了"

# =============================================================================
# ヘルプ
# =============================================================================

## 利用可能なコマンド一覧を表示
help:
	@echo "PageFlow - 利用可能なコマンド"
	@echo ""
	@echo "セットアップ:"
	@echo "  make bootstrap    - 初回セットアップ（推奨）"
	@echo "  make setup        - Homebrewの依存関係をインストール"
	@echo "  make setup-lsp    - SourceKit-LSP用の設定を生成"
	@echo ""
	@echo "開発:"
	@echo "  make open         - Package.swiftを開く"
	@echo "  make open-example - Exampleプロジェクトを開く"
	@echo "  make build        - ライブラリをビルド"
	@echo "  make test         - テストを実行"
	@echo "  make clean        - ビルド成果物を削除"
	@echo ""
	@echo "コードフォーマット:"
	@echo "  make format       - 全Swiftファイルをフォーマット"
	@echo "  make format-check - フォーマットチェック（CI用）"
	@echo ""
	@echo "その他:"
	@echo "  make help         - このヘルプを表示"

.PHONY: open open-example bootstrap setup setup-lsp build test clean format format-check help
