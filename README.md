# Launch DCU5 (Lightroom Plugin)

Adobe Photoshop Lightroom Classic から、選択した画像を「Digital Camera Utility 5 (DCU5)」で開くためのプラグインです。

## 機能

- Lightroomで選択中の画像のパスを抽出し、DCU5の引数として渡して起動します。
- 複数の画像を選択した状態で起動した場合、それらをまとめてDCU5で開くことができます。
- 画像が選択されていない場合は、単にDCU5を起動します。

## インストール方法

### 方法1：手動インストール（推奨）

1. [Releases](https://github.com/fujiba/launch-dcu5/releases) から最新の `LaunchDCU5_lrplugin-vX.Y.Z.zip` をダウンロード
2. 解凍して出てきた `launchdcu5.lrplugin` フォルダを好きな場所に配置
   - macOS推奨パス: `~/Library/Application Support/Adobe/Lightroom/Modules/`
   - Windows推奨パス: `%APPDATA%\Adobe\Lightroom\Modules\`
3. Lightroom Classicを起動
4. **ファイル → プラグインマネージャー → 追加** で `launchdcu5.lrplugin` を選択

### 方法2：Gitクローン（開発者向け）

```bash
git clone https://github.com/fujiba/launch-dcu5.git
```

その後Lightroomのプラグインマネージャでクローンしたディレクトリ内の `launchdcu5.lrplugin` を追加。

## 使い方

Lightroom上のライブラリモジュールなどで画像を選択した状態で、メニューの「ファイル」 > 「プラグインエクストラ」にある **Launch DCU5** を選択すると、DCU5が立ち上がり対象の画像が開きます。

### Windowsユーザー向け

初回起動時、もしくはDCU5のインストール場所を変更した場合は、プラグインの設定でDCU5の実行ファイルのパスを設定してください。

1. プラグインマネージャを開く
1. **Launch DCU5** プラグインを選択
1. 「DCU5 Executable Path」にDCU5の実行ファイルのパスを入力（または「Browse...」で選択）
   ![Plugin Manager](images/plugin-manager.png)

## macOSユーザー向け

macOSではアプリケーションのバンドルID（`com.pentax.Digital-Camera-Utility-5`）を使ってDCU5を起動するため、設定は不要です。

## トラブルシューティング

プラグインが動作しない場合は、プラグインマネージャーでプラグインが「有効」になっているか確認してください。
ログ出力を有効にしている場合、ログファイル（`dcu5launcher.log`）に動作状況が出力されます。
