# SwiftUI 项目目录结构设计

## 概述

为 PetTracker（宠物活动追踪 App）设计的目录结构，适用于 3-5 个功能模块的中小型 SwiftUI + MVVM + SwiftData 项目。

## 设计决策

- **按功能分组**：每个功能的 View 和 ViewModel 放在一起，便于维护
- **Services 独立**：Services 层集中管理，因为通常被多个功能共用
- **扁平结构**：模块数量少，不需要过深的目录层级

## 完整目录结构

```
PetTracker/
├── App/                        # App 入口和配置
│   ├── PetTrackerApp.swift
│   └── AppContainer.swift      # 依赖注入容器
│
├── Models/                     # SwiftData 数据模型
│   ├── Pet.swift
│   └── ActivityRecord.swift
│
├── Services/                   # 数据持久化和业务逻辑
│   ├── PetService.swift
│   ├── ActivityService.swift
│   └── NotificationService.swift
│
├── Features/                   # 功能模块（View + ViewModel）
│   ├── Pets/
│   │   ├── PetListView.swift
│   │   ├── PetListViewModel.swift
│   │   ├── PetDetailView.swift
│   │   ├── PetDetailViewModel.swift
│   │   ├── AddPetView.swift
│   │   └── AddPetViewModel.swift
│   │
│   ├── Activities/
│   │   ├── ActivityListView.swift
│   │   ├── ActivityListViewModel.swift
│   │   ├── AddActivityView.swift
│   │   ├── AddActivityViewModel.swift
│   │   └── ActivityTypes.swift
│   │
│   └── Settings/
│       ├── SettingsView.swift
│       ├── SettingsViewModel.swift
│       └── NotificationSettingsView.swift
│
├── Shared/                     # 跨功能共享
│   ├── Components/             # 可复用 UI 组件
│   │   ├── PetAvatarView.swift
│   │   ├── ActivityCard.swift
│   │   └── EmptyStateView.swift
│   │
│   ├── Extensions/             # Swift 扩展
│   │   ├── Date+Formatting.swift
│   │   └── View+Modifiers.swift
│   │
│   └── Utilities/              # 工具类
│       └── DateHelper.swift
│
└── Resources/                  # 资源文件
    ├── Assets.xcassets/
    ├── Localizable.xcstrings
    └── Info.plist
```

## 各目录职责

| 目录 | 职责 |
|------|------|
| `App/` | 应用启动点，SwiftData 容器配置，全局依赖组装 |
| `Models/` | 纯数据定义（`@Model`），不包含业务逻辑 |
| `Services/` | 封装 SwiftData 操作和领域逻辑，被 ViewModels 调用 |
| `Features/` | 每个功能独立成目录，包含该功能的所有 View 和 ViewModel |
| `Shared/Components/` | 被多个功能模块复用的 UI 组件 |
| `Shared/Extensions/` | Swift 类型扩展 |
| `Shared/Utilities/` | 与 UI 无关的工具函数 |
| `Resources/` | Xcode 管理的资源文件 |

## 组织原则

1. **View-ViewModel 1:1 对应**：每个 View 有对应的 ViewModel
2. **Shared 判断标准**：被 2 个以上模块使用才放入 Shared
3. **命名规范**：`<功能><类型>.swift`，如 `PetListView.swift`
4. **简单子视图例外**：纯展示的简单子视图可以不需要 ViewModel

## 关键实现要点

1. **依赖注入**：`AppContainer` 负责创建 Services，通过 `@Environment` 或初始化器传递给 ViewModels

2. **SwiftData 配置**：在 `PetTrackerApp.swift` 中配置 `.modelContainer(for:)`，Services 通过 `ModelContext` 操作数据

3. **ViewModel 生命周期**：View 持有 ViewModel，通过 `@State` 或 `@StateObject` 管理

## 规模预估

- 每个功能模块约 4-8 个文件
- Features 目录约 15-25 个文件
- 整个项目约 30-40 个 Swift 文件
