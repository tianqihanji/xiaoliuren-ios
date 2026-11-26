import SwiftUI
import WebKit

/// 根视图：全屏承载本地网页，深色底防白边
struct RootView: View {
    var body: some View {
        WebView()
            .ignoresSafeArea()
            .background(Color(red: 7.0 / 255.0, green: 11.0 / 255.0, blue: 16.0 / 255.0))
    }
}

/// WKWebView 壳：从 App 束内 Resources/www 加载本地 index.html
struct WebView: UIViewRepresentable {

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.preferences.javaScriptEnabled = true
        config.preferences.minimumFontSize = 12

        // 去掉网页里“添加到主屏幕”的引导提示（原生壳内不需要）
        let hideTip = WKUserScript(
            source: """
            document.addEventListener('DOMContentLoaded', function () {
                var nodes = document.querySelectorAll('.iotip');
                for (var i = 0; i < nodes.length; i++) { nodes[i].remove(); }
            });
            """,
            injectionTime: .atDocumentEnd,
            forMainFrameOnly: true
        )
        config.userContentController.addUserScript(hideTip)

        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 7.0 / 255.0, green: 11.0 / 255.0, blue: 16.0 / 255.0, alpha: 1)
        web.scrollView.showsVerticalScrollIndicator = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        web.allowsLinkPreview = false

        // 兼容两种打包布局：优先 www 子目录，回落到 bundle 根目录
        let candidates = [
            Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "www"),
            Bundle.main.url(forResource: "index", withExtension: "html")
        ]
        if let url = candidates.compactMap({ $0 }).first {
            web.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
