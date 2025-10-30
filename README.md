# HabitPulse

App SwiftUI de complexidade média para praticar **Singleton** com segurança e testabilidade.

## Objetivo

Você irá:

1. Transformar `AppSettings` e `AnalyticsManager` em **Singletons** seguros.
2. Analisar onde Singleton é apropriado (estado global, cache, config, telemetria) e onde **não** é (regras de domínio, stores mutáveis).
3. Manter **testabilidade** via protocolos.

## Tarefas (passo a passo)

### 1) `AppSettings` como Singleton

- Torne o init `private`.
- Adicione `static let shared = AppSettings()`.
- Garanta segurança à thread (UserDefaults já é thread-safe para operações simples, mas se adicionar cache em memória, proteja com `actor` ou `DispatchQueue`).
- No `HabitPulseApp`, troque:
  ```swift
  private let settings = AppSettings()
  // ->
  private let settings = AppSettings.shared
  ```

### 2) `AnalyticsManager` como Singleton

- Torne o init private.
- Adicione static let shared = AnalyticsManager().
- Crie uma fila serial para escrita no arquivo, e envolva log com queue.async { ... }.

```swift
private let queue = DispatchQueue(label: "analytics.queue")
```

- Evite deadlocks; não chame APIs que possam bloquear a mesma fila.
- No HabitPulseApp, troque:

```swift
private let analytics = AnalyticsManager()
// ->
private let analytics = AnalyticsManager.shared
```

### 3) Inversão de Dependência (para testes)

- Apesar dos singletons, consuma-os via protocolos (AppSettingsProtocol e AnalyticsProtocol), como o código já faz.
- Em testes, você pode injetar dublês:

```swift
final class AnalyticsSpy: AnalyticsProtocol {
    var events: [String] = []
    func log(_ event: String, properties: [String: Any]?) { events.append(event) }
}
```

### 4) (Opcional) Expor Singleton via @MainActor ou actor

Se AppSettings crescer, considere:

```swift
actor SettingsCenter: AppSettingsProtocol { ... static let shared = SettingsCenter() }
```

Isso simplifica segurança à thread.

---
