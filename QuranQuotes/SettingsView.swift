import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var streak: StreakManager
    @EnvironmentObject var notifications: NotificationManager
    @AppStorage("isDarkMode") private var isDarkMode = true
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                // MARK: - Streak Section
                Section {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 6) {
                                Image(systemName: "flame.fill")
                                    .foregroundStyle(.orange)
                                    .font(.title2)
                                Text("\(streak.currentStreak)")
                                    .font(.title)
                                    .fontWeight(.bold)
                            }
                            Text("Current Streak")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: 4) {
                            HStack(spacing: 6) {
                                Image(systemName: "trophy.fill")
                                    .foregroundStyle(.yellow)
                                    .font(.title2)
                                Text("\(streak.longestStreak)")
                                    .font(.title)
                                    .fontWeight(.bold)
                            }
                            Text("Longest Streak")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                } header: {
                    Text("Reading Streak")
                }

                // MARK: - Appearance
                Section {
                    Toggle(isOn: $isDarkMode) {
                        Label("Dark Mode", systemImage: "moon.fill")
                    }
                } header: {
                    Text("Appearance")
                }

                // MARK: - Notifications
                Section {
                    Toggle(isOn: $notifications.isEnabled) {
                        Label("Daily Reminder", systemImage: "bell.fill")
                    }

                    if notifications.isEnabled {
                        DatePicker(
                            "Reminder Time",
                            selection: notificationTimeBinding,
                            displayedComponents: .hourAndMinute
                        )
                    }
                } header: {
                    Text("Notifications")
                } footer: {
                    if notifications.isEnabled {
                        Text("You'll receive a daily Quran quote at the selected time.")
                    }
                }

                // MARK: - About
                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0")
                            .foregroundStyle(.secondary)
                    }
                } header: {
                    Text("About")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    // Convert hour/minute ints to a Date binding for DatePicker
    private var notificationTimeBinding: Binding<Date> {
        Binding<Date>(
            get: {
                var components = DateComponents()
                components.hour = notifications.notificationHour
                components.minute = notifications.notificationMinute
                return Calendar.current.date(from: components) ?? Date()
            },
            set: { newDate in
                let components = Calendar.current.dateComponents([.hour, .minute], from: newDate)
                notifications.notificationHour = components.hour ?? 8
                notifications.notificationMinute = components.minute ?? 0
            }
        )
    }
}

#Preview {
    SettingsView()
        .environmentObject(StreakManager())
        .environmentObject(NotificationManager())
}
