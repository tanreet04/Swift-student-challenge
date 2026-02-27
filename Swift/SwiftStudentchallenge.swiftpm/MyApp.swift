import SwiftUI
import UserNotifications

@main
struct GapFlowApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct Session: Identifiable {
    let id = UUID()
    var subject: String
    var start: Date
    var end: Date
}

struct GapContext {
    let timeRange: String
    let duration: Int
    let prevSubject: String
    let nextSubject: String
}

struct ContentView: View {
    
    @State private var selectedDay = "M"
    @State private var selectedSubject = "DSA"
    @State private var customSubject = ""
    @State private var startTime = Date()
    @State private var endTime = Date().addingTimeInterval(3600)
    @State private var selectedTab = 0
    
    @State private var subjects = [
        "DSA", "BEE", "Discrete Mathematics", "Mathematics",
        "Physics", "Chemistry", "English"
    ]
    @State private var isAddingSubject = false
    @State private var newSubjectName = ""
    
    @State private var weeklySchedule: [String: [Session]] = [
        "M": [], "T": [], "W": [], "Th": [], "F": [], "S": [], "Su": []
    ]
    
    // Focus Mode (Adjustable)
    @State private var focusMinutes = 25
    @State private var timeRemaining = 1500
    @State private var timerRunning = false
    @State private var focusStreak = 0
    @State private var timer: Timer?
    
    let refreshTimer = Timer.publish(every: 60, on: .main, in: .common).autoconnect()
    let days = ["M", "T", "W", "Th", "F", "S", "Su"]
    
    var body: some View {
        TabView(selection: $selectedTab) {
            scheduleScreen
                .tabItem { Label("Schedule", systemImage: "calendar") }
                .tag(0)
            
            gapScreen
                .tabItem { Label("Gaps", systemImage: "clock") }
                .tag(1)
            
            flowScreen
                .tabItem { Label("Flow", systemImage: "bolt") }
                .tag(2)
            
            focusScreen
                .tabItem { Label("Focus", systemImage: "flame") }
                .tag(3)
        }
        .onAppear {
            requestPermission()
        }
    }
}

extension ContentView {
    
    var scheduleScreen: some View {
        VStack(spacing: 15) {
            Text("GapFlow Weekly").font(.largeTitle).bold()
            
            Picker("Day", selection: $selectedDay) {
                ForEach(days, id: \.self) { Text($0) }
            }
            .pickerStyle(.segmented)
            
            VStack(spacing: 5) {
                HStack {
                    Text("Select Subject").font(.caption).foregroundColor(.secondary)
                    Spacer()
                    Button(action: { isAddingSubject.toggle() }) {
                        HStack(spacing: 4) {
                            Image(systemName: "plus.circle")
                            Text("Manage List")
                        }
                        .font(.caption)
                    }
                }
                .padding(.horizontal)
                
                Picker("Subject", selection: $selectedSubject) {
                    ForEach(subjects, id: \.self) { Text($0) }
                    Text("Other").tag("Other")
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity)
                .background(Color.blue.opacity(0.05))
                .cornerRadius(8)
            }
            
            if selectedSubject == "Other" {
                TextField("Type subject name...", text: $customSubject)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
            }
            
            HStack(spacing: 20) {
                VStack(alignment: .leading) {
                    Text("Start").font(.caption2).foregroundColor(.secondary)
                    DatePicker("", selection: $startTime, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
                
                VStack(alignment: .leading) {
                    Text("End").font(.caption2).foregroundColor(.secondary)
                    DatePicker("", selection: $endTime, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
            }
            .padding(.horizontal)
            
            Button("Add Lecture") { addSession() }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal)
            
            List {
                ForEach(weeklySchedule[selectedDay] ?? []) { session in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(session.subject).bold()
                            Spacer()
                            if isSessionActive(session) {
                                Text("LIVE")
                                    .font(.system(size: 10, weight: .bold))
                                    .padding(4).background(Color.red).foregroundColor(.white).cornerRadius(4)
                            }
                        }
                        
                        Text("\(format(session.start)) - \(format(session.end))")
                            .font(.caption).foregroundColor(.secondary)
                        
                        if isSessionActive(session) {
                            VStack(alignment: .trailing, spacing: 4) {
                                ProgressView(value: calculateProgress(for: session))
                                    .tint(.blue)
                                let remaining = Int(session.end.timeIntervalSince(Date()) / 60)
                                Text("\(remaining) mins left").font(.system(size: 10, weight: .bold)).foregroundColor(.blue)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
                .onDelete(perform: deleteSession)
            }
            .onReceive(refreshTimer) { _ in }
        }
        .padding(.top)
        .sheet(isPresented: $isAddingSubject) { subjectManagerView }
    }
    
    func isSessionActive(_ session: Session) -> Bool {
        let now = Date()
        return now >= session.start && now <= session.end
    }
    
    func calculateProgress(for session: Session) -> Double {
        let total = session.end.timeIntervalSince(session.start)
        let elapsed = Date().timeIntervalSince(session.start)
        return max(0, min(1, elapsed / total))
    }
    
    var subjectManagerView: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("New subject...", text: $newSubjectName).textFieldStyle(.roundedBorder)
                    Button("Add") {
                        if !newSubjectName.isEmpty { subjects.append(newSubjectName); newSubjectName = "" }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
                List {
                    ForEach(subjects, id: \.self) { Text($0) }
                    .onDelete { subjects.remove(atOffsets: $0) }
                }
            }
            .navigationTitle("Subject Library")
            .toolbar { Button("Done") { isAddingSubject = false } }
        }
    }
    
    func deleteSession(at offsets: IndexSet) {
        weeklySchedule[selectedDay]?.remove(atOffsets: offsets)
    }
}

extension ContentView {
    
    var gapScreen: some View {
        VStack {
            Text("Gaps for \(selectedDay)").font(.title).bold()
            let gaps = findGapsWithContext()
            if gaps.isEmpty {
                Text("No gaps found.").padding()
            } else {
                List(gaps, id: \.timeRange) { gap in
                    VStack(alignment: .leading) {
                        Text(gap.timeRange).bold()
                        Text("Duration: \(gap.duration) hour(s)")
                    }
                }
            }
        }
        .padding()
    }

    var flowScreen: some View {
        VStack(spacing: 20) {
            Text("Flow Mode").font(.title).bold()
            let gaps = findGapsWithContext()
            if gaps.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "sparkles").font(.system(size: 40)).foregroundColor(.gray)
                    Text("Stay focused! No gaps today.").foregroundColor(.gray)
                }.padding()
            } else {
                ScrollView {
                    ForEach(gaps, id: \.timeRange) { gap in
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "bolt.circle.fill").foregroundColor(.orange)
                                Text(gap.timeRange).font(.headline)
                                Spacer()
                                Text("\(gap.duration) hr").font(.caption).bold().padding(5).background(Color.orange.opacity(0.1)).cornerRadius(5)
                            }
                            Text(getSmartSuggestion(for: gap)).font(.subheadline)
                            Text("Transition: \(gap.prevSubject) → \(gap.nextSubject)").font(.system(size: 9, weight: .bold)).foregroundColor(.secondary)
                        }
                        .padding().background(Color.white).cornerRadius(15).shadow(radius: 2).padding(.horizontal)
                    }
                }
            }
            Spacer()
        }
        .padding(.top)
    }
    
    func findGapsWithContext() -> [GapContext] {
        guard let sessions = weeklySchedule[selectedDay], sessions.count > 1 else { return [] }
        var list: [GapContext] = []
        for i in 0..<sessions.count - 1 {
            let diff = Calendar.current.dateComponents([.minute], from: sessions[i].end, to: sessions[i+1].start).minute ?? 0
            if diff >= 30 {
                list.append(GapContext(timeRange: "\(format(sessions[i].end)) - \(format(sessions[i+1].start))", duration: max(1, diff/60), prevSubject: sessions[i].subject, nextSubject: sessions[i+1].subject))
            }
        }
        return list
    }
    
    func getSmartSuggestion(for gap: GapContext) -> String {
        let prev = gap.prevSubject.lowercased()
        if prev.contains("dsa") { return "💻 Dry-run the last algorithm on paper." }
        if prev.contains("math") || prev.contains("discrete") { return "🔢 Solve 2 problems from today's topic." }
        if prev.contains("physics") || prev.contains("bee") { return "⚡ Sketch the circuit/diagram from memory." }
        return gap.duration == 1 ? "🧠 Recall: Summarize last lecture in 3 sentences." : "🚀 Pre-learn \(gap.nextSubject) for 20 mins."
    }
}


extension ContentView {
    
    var focusScreen: some View {
        VStack(spacing: 25) {
            Text("FOCUS RITUAL").font(.largeTitle).bold()
            
            // Large Timer Display
            Text(timeString())
                .font(.system(size: 60, weight: .bold, design: .monospaced))
                .padding()
                .background(Color.black.opacity(0.05))
                .cornerRadius(20)
            
            if !timerRunning {
                VStack {
                    Text("Set Duration: \(focusMinutes) min")
                        .font(.headline)
                    Slider(value: Binding(
                        get: { Double(focusMinutes) },
                        set: { focusMinutes = Int($0); timeRemaining = Int($0) * 60 }
                    ), in: 5...120, step: 5)
                    .accentColor(.green)
                    .padding(.horizontal, 40)
                }
            }
            
            Text("Streak: \(focusStreak)").font(.headline)
            
            Button(timerRunning ? "Stop Session" : "Start Deep Work") { toggleTimer() }
                .padding().frame(maxWidth: .infinity)
                .background(timerRunning ? Color.red : Color.green)
                .foregroundColor(.white).cornerRadius(12).padding(.horizontal)
            
            VStack(spacing: 12) {
                Text("🔥 Attack Weakest Concept").bold()
                Text("📚 Teach The Wall (Feynman)")
                Text("🎯 Exam Simulation Sprint")
            }
            .padding().foregroundColor(.secondary)
            Spacer()
        }
        .padding()
    }
    
    func toggleTimer() {
        if timerRunning {
            timer?.invalidate()
            timerRunning = false
        } else {
            timeRemaining = focusMinutes * 60
            timerRunning = true
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                if timeRemaining > 0 { timeRemaining -= 1 }
                else {
                    timer?.invalidate()
                    timerRunning = false
                    focusStreak += 1
                    sendFocusNotification()
                }
            }
        }
    }
    
    func timeString() -> String { String(format: "%02d:%02d", timeRemaining / 60, timeRemaining % 60) }
}


extension ContentView {
    func addSession() {
        let name = selectedSubject == "Other" ? customSubject : selectedSubject
        guard !name.isEmpty && startTime < endTime else { return }
        let session = Session(subject: name, start: startTime, end: endTime)
        weeklySchedule[selectedDay]?.append(session)
        weeklySchedule[selectedDay]?.sort { $0.start < $1.start }
        customSubject = ""
    }
    
    func format(_ date: Date) -> String {
        let f = DateFormatter(); f.dateFormat = "h:mm a"; return f.string(from: date)
    }
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _,_ in }
    }
    
    func sendFocusNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Session Complete!"; content.body = "Great work. Time for a short break?"; content.sound = .default
        let req = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false))
        UNUserNotificationCenter.current().add(req)
    }
}
