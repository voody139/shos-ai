import SwiftUI
import UIKit
import UniformTypeIdentifiers

struct SettingsView: View {
    @EnvironmentObject private var store: ShosStore
    @State private var section = "Подключение"
    private let sections = ["Подключение", "Агент", "Голос", "Компьютер", "Базы данных", "Плагины", "Правила", "Промпт", "Аккаунт"]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 14) {
                        ZStack {
                            Circle().fill(LinearGradient(colors: [shosBlue, shosPurple], startPoint: .topLeading, endPoint: .bottomTrailing)).frame(width: 48, height: 48)
                            Image(systemName: "sparkles").foregroundStyle(.white).font(.title3)
                        }
                        VStack(alignment: .leading) {
                            Text("ShosAI").font(.headline)
                            Text("Версия 3.3.0 · iPhone").font(.caption).foregroundStyle(.secondary)
                        }
                    }.padding(.vertical, 6)
                }
                Section("Разделы") {
                    ForEach(sections, id: \.self) { item in
                        Button { section = item } label: {
                            HStack { Image(systemName: icon(for: item)).frame(width: 24); Text(item); Spacer(); if section == item { Image(systemName: "checkmark").foregroundStyle(shosBlue) } }
                        }.foregroundStyle(.primary)
                    }
                }
                Section { settingsContent }
                Section {
                    Button { if let url = URL(string: "https://t.me/voodynn") { UIApplication.shared.open(url) } } label: {
                        Label("Разработчик · voodynn", systemImage: "paperplane.fill")
                    }
                    .foregroundStyle(shosBlue)
                    Link(destination: URL(string: "https://github.com/voody139")!) { Label("GitHub", systemImage: "chevron.left.forwardslash.chevron.right") }
                }
            }
            .navigationTitle("Настройки")
        }
    }

    @ViewBuilder private var settingsContent: some View {
        switch section {
        case "Подключение": ConnectionSettings()
        case "Агент": AgentSettings()
        case "Голос": VoiceSettings()
        case "Компьютер": ComputerSettings()
        case "Базы данных": DatabaseSettings()
        case "Плагины": PluginSettings()
        case "Правила": RulesSettings()
        case "Промпт": PromptSettings()
        default: AccountSettings()
        }
    }

    private func icon(for item: String) -> String {
        switch item {
        case "Подключение": return "link"
        case "Агент": return "wand.and.stars"
        case "Голос": return "mic.fill"
        case "Компьютер": return "desktopcomputer"
        case "Базы данных": return "cylinder.split.1x2"
        case "Плагины": return "puzzlepiece.extension"
        case "Правила": return "checklist"
        case "Промпт": return "text.alignleft"
        default: return "person.crop.circle"
        }
    }
}

struct ConnectionSettings: View {
    @EnvironmentObject private var store: ShosStore
    var body: some View {
        Section("API") {
            TextField("Endpoint", text: $store.endpoint).textInputAutocapitalization(.never).autocorrectionDisabled()
            SecureField("API-ключ", text: $store.apiKey)
            TextField("Модель", text: $store.model)
            Button("Сохранить подключение") { store.saveSettings() }.foregroundStyle(shosBlue)
        }
    }
}

struct AgentSettings: View {
    @AppStorage("shos.streaming") private var streaming = true
    @AppStorage("shos.tools") private var tools = true
    var body: some View {
        Section("Поведение агента") {
            Toggle("Показывать потоковый ответ", isOn: $streaming)
            Toggle("Разрешить инструменты", isOn: $tools)
            LabeledContent("Язык ответа", value: "Русский")
            LabeledContent("Инструменты", value: "Read · Write · Edit · Glob · Grep")
        }
    }
}

struct VoiceSettings: View {
    @AppStorage("shos.voice") private var voice = false
    var body: some View {
        Section("Голос") {
            Toggle("Голосовой режим", isOn: $voice)
            LabeledContent("Распознавание", value: "Whisper API")
            LabeledContent("Озвучивание", value: "Системный голос iOS")
        }
    }
}

struct ComputerSettings: View {
    var body: some View {
        Section("Управление устройством") {
            Label("Функции управления компьютером доступны только на настольной версии.", systemImage: "info.circle")
                .foregroundStyle(.secondary)
        }
    }
}

struct DatabaseSettings: View {
    var body: some View {
        Section("Базы данных") {
            Label("Добавьте подключение к SQLite, MySQL или PostgreSQL через плагины.", systemImage: "cylinder")
                .foregroundStyle(.secondary)
        }
    }
}

struct PluginSettings: View {
    @State private var plugins = true
    var body: some View {
        Section("Плагины") {
            Toggle("Разрешить MCP-плагины", isOn: $plugins)
            Button { } label: { Label("Добавить MCP-сервер", systemImage: "plus.circle") }
            Text("Подключайте MCP-серверы по HTTPS или через JSON-конфигурацию.").font(.caption).foregroundStyle(.secondary)
        }
    }
}

struct RulesSettings: View {
    @EnvironmentObject private var store: ShosStore
    @State private var importing = false
    var body: some View {
        Section("Правила пользователя") {
            TextEditor(text: $store.rules).frame(minHeight: 160).scrollContentBackground(.hidden).background(Color.white.opacity(0.06)).clipShape(RoundedRectangle(cornerRadius: 10))
            HStack {
                Button("Импорт файла") { importing = true }
                Spacer(); Text("до 1 МБ").font(.caption).foregroundStyle(.secondary)
            }
            Button("Сохранить правила") { store.saveSettings() }.foregroundStyle(shosBlue)
        }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.data, .plainText]) { result in
            if case .success(let url) = result, let text = try? String(contentsOf: url) { store.rules = String(text.prefix(1_000_000)) }
        }
    }
}

struct PromptSettings: View {
    @EnvironmentObject private var store: ShosStore
    var body: some View {
        Section("Системный промпт") {
            TextEditor(text: $store.prompt).frame(minHeight: 180).scrollContentBackground(.hidden).background(Color.white.opacity(0.06)).clipShape(RoundedRectangle(cornerRadius: 10))
            Button("Сохранить промпт") { store.saveSettings() }.foregroundStyle(shosBlue)
        }
    }
}

struct AccountSettings: View {
    var body: some View {
        Section("Аккаунт") {
            Label("Работа без аккаунта", systemImage: "person.crop.circle.badge.checkmark")
            Button("Экспортировать чаты") { }
            Button("Импортировать чаты") { }
        }
    }
}
