import AppKit
import ServiceManagement
import SwiftUI

struct LoginItemView: View {
    @State private var status = SMAppService.mainApp.status
    @State private var failure: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Toggle("Open at login", isOn: Binding(get: { status == .enabled || status == .requiresApproval }, set: setEnabled))
            if status == .requiresApproval {
                Text("Allow Signalbox in Login Items to finish.").font(.caption).foregroundStyle(.secondary)
                Button("Open Login Items…") { SMAppService.openSystemSettingsLoginItems() }
            }
            if let failure {
                Text(failure).font(.caption).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            }
        }
        // The setting can change in System Settings while this view stays alive.
        .onAppear(perform: refresh)
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in refresh() }
    }

    private func refresh() { status = SMAppService.mainApp.status }

    private func setEnabled(_ enabled: Bool) {
        failure = nil
        do {
            if enabled { try SMAppService.mainApp.register() }
            else { try SMAppService.mainApp.unregister() }
        } catch {
            failure = "Could not change the login item: \(error.localizedDescription)"
        }
        refresh()
    }
}
