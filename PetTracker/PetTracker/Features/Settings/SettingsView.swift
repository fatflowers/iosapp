import SwiftUI

// 设置页主视图：使用 SwiftUI 的 View 协议声明界面
struct SettingsView: View {
    // @State 表示这是由 SwiftUI 管理的可变状态；这里直接持有 ViewModel
    @State private var viewModel = SettingsViewModel()

    // 计算属性：把 ViewModel 的通知开关包装成 Binding<Bool>
    // 这样可以传给 Toggle，实现双向数据绑定
    private var notificationsBinding: Binding<Bool> {
        Binding(
            // 读取当前开关状态
            get: { viewModel.notificationsEnabled },
            // 写入新值时，同时更新 ViewModel 并触发副作用
            set: { newValue in
                viewModel.notificationsEnabled = newValue
                viewModel.toggleNotifications(enabled: newValue)
            }
        )
    }

    // SwiftUI 视图的主体
    var body: some View {
        // NavigationStack：iOS 16+ 的导航容器，负责管理导航栈与标题栏
        // 与旧的 NavigationView 相比，NavigationStack 更明确地管理“路径”（path），适合声明式导航
        NavigationStack {
            // VStack：垂直布局容器，子视图按从上到下排列
            // spacing: 0 表示默认不在子视图之间额外插入间距
            VStack(spacing: 0) {
                // Header
                HStack {
                    // 标题文本
                    Text("Settings")
                        // 设置字体：system 表示系统字体，size/weight 指定字号和字重
                        .font(.system(size: 28, weight: .semibold))
                        // 前景色使用主题色（自定义扩展）
                        .foregroundStyle(Color.appForeground)
                        // tracking 调整字距，负值让字更紧凑
                        .tracking(-0.5)
                }
                // HStack 默认内容自适应，这里扩展到全宽，保证左对齐有效
                // 让标题水平占满并左对齐
                .frame(maxWidth: .infinity, alignment: .leading)
                // 上下左右内边距：让 Header 区域有“呼吸感”
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 16)

                // ScrollView：可滚动内容区域，避免内容超出屏幕
                // 默认是竖向滚动（vertical）
                ScrollView {
                    // 内容区主布局：各分区之间间距 24
                    VStack(spacing: 24) {
                        // Notifications Section
                        SettingsSection(title: "Notifications") {
                            // 分区内部：多行设置项，行与行之间不留空隙
                            VStack(spacing: 0) {
                                SettingsToggleRow(
                                    // 每一行是一个 Toggle，使用同一个绑定示例
                                    title: "Feeding reminders",
                                    subtitle: "Get notified when it's feeding time",
                                    isOn: notificationsBinding
                                )
                                SettingsDivider()
                                SettingsToggleRow(
                                    title: "Walk reminders",
                                    subtitle: "Daily walk schedule notifications",
                                    isOn: notificationsBinding
                                )
                                SettingsDivider()
                                SettingsToggleRow(
                                    title: "Health checkups",
                                    subtitle: "Vaccination and vet visit reminders",
                                    isOn: notificationsBinding
                                )
                            }
                            .background(
                                // 分区卡片背景：圆角矩形 + 主题色
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                            // clipShape 保证内容也被圆角裁剪
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }

                        // General Section
                        SettingsSection(title: "General") {
                            // 这里使用“导航行”，通常表示点进去还有二级页面
                            VStack(spacing: 0) {
                                SettingsNavigationRow(
                                    icon: "globe",
                                    title: "Language",
                                    value: "English"
                                )
                                // 这里加了 leadingPadding，让分隔线避开图标区域
                                SettingsDivider(leadingPadding: 48)
                                SettingsNavigationRow(
                                    icon: "paintpalette",
                                    title: "Appearance",
                                    value: "System"
                                )
                            }
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }

                        // About Section
                        SettingsSection(title: "About") {
                            // 该分区只有一行，左右排列：左标题、右版本号
                            HStack {
                                Text("Version")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundStyle(Color.appForeground)
                                Spacer()
                                // 版本号来自 ViewModel
                                Text(viewModel.appVersion)
                                    .font(.system(size: 13))
                                    .foregroundStyle(Color.appMutedForeground)
                            }
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.appCard)
                            )
                        }
                    }
                    // 内容区整体左右边距，确保卡片不贴边
                    .padding(.horizontal, 24)
                    // 底部留白，避免内容贴近底部或被遮挡
                    .padding(.bottom, 120)
                }
            }
            // 整体背景色
            .background(Color.appBackground)
            // 隐藏系统导航栏（页面自定义 Header）
            .navigationBarHidden(true)
        }
    }
}

// 通用设置分区：标题 + 内容插槽
struct SettingsSection<Content: View>: View {
    // 分区标题文本
    let title: String
    // @ViewBuilder 允许传入多行 SwiftUI 视图作为内容
    @ViewBuilder let content: Content

    // 视图主体：垂直排列标题与内容
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color.appForeground)
            content
        }
    }
}

// 带开关的设置行
struct SettingsToggleRow: View {
    // 主标题
    let title: String
    // 副标题
    let subtitle: String
    // 绑定的开关状态（由外部控制）
    @Binding var isOn: Bool

    // 行的布局：左侧文本，右侧 Toggle
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.appForeground)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundStyle(Color.appMutedForeground)
            }
            Spacer()
            // Toggle 绑定到 isOn，实现双向更新
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(Color.appPrimary)
        }
        .padding(16)
    }
}

// 带右箭头的设置行（通常用于跳转到子页面）
struct SettingsNavigationRow: View {
    // SF Symbols 图标名
    let icon: String
    // 左侧标题
    let title: String
    // 右侧当前值
    let value: String

    // 行的布局：图标+标题在左，值+箭头在右
    var body: some View {
        HStack {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundStyle(Color.appMutedForeground)
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.appForeground)
            }
            Spacer()
            HStack(spacing: 8) {
                Text(value)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.appMutedForeground)
                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundStyle(Color.appMutedForeground)
            }
        }
        .padding(16)
    }
}

// 分隔线组件，用于分隔设置行
struct SettingsDivider: View {
    // 左侧内边距，可用于让分隔线避开图标区域
    var leadingPadding: CGFloat = 16

    // 视图主体：一条 1pt 高度的矩形线
    var body: some View {
        Rectangle()
            .fill(Color.appSecondary)
            .frame(height: 1)
            .padding(.leading, leadingPadding)
            .padding(.trailing, 16)
    }
}
