import SwiftUI

struct ScanProductView: View {
    let skinType: SkinType
    @State private var searchText = ""
    @State private var scannedProductName = ""
    @State private var showCamera = false
    
    private var safeProducts: [Product] {
        let all = SampleData.productsFor(skinType: skinType, safe: true)
        if searchText.isEmpty { return all }
        return all.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    private var unsafeProducts: [Product] {
        let all = SampleData.productsFor(skinType: skinType, safe: false)
        if searchText.isEmpty { return all }
        return all.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                // Scan Button
                scanButton
                
                // Search Bar
                searchBar
                
                // Product Entry
                manualProductEntry
                
                // Info Banner
                infoBanner
                
                // Safe Products
                if !safeProducts.isEmpty {
                    productSection(title: "Safe to Use ✅", products: safeProducts, isSafe: true)
                }
                
                // Unsafe Products
                if !unsafeProducts.isEmpty {
                    productSection(title: "Avoid These ⚠️", products: unsafeProducts, isSafe: false)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .background(AppTheme.backgroundLight)
        .navigationTitle("Scan Product")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showCamera) {
            CameraSimulatorView(productName: $scannedProductName) {
                searchForProduct(scannedProductName)
            }
        }
    }
    
    // MARK: - Scan Button
    private var scanButton: some View {
        Button(action: { showCamera = true }) {
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 50, height: 50)
                    Image(systemName: "camera.viewfinder")
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                }
                
                VStack(alignment: .leading, spacing: 3) {
                    Text("Scan a Product")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    Text("We will analyze if it's safe for your skin")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.85))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
            }
            .padding(18)
            .background(AppTheme.mainGradient)
            .cornerRadius(18)
        }
    }
    
    // MARK: - Manual Product Entry
    private var manualProductEntry: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Or enter product name:")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(AppTheme.textSecondary)
            
            HStack(spacing: 10) {
                TextField("e.g. Niacinamide Serum, Coconut Oil", text: $scannedProductName)
                    .font(.system(size: 15))
                    .foregroundColor(AppTheme.textPrimary)
                    .textFieldStyle(.plain)
                
                Button(action: {
                    searchText = scannedProductName
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 14))
                        Text("Search")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(AppTheme.primaryPurple)
                    .cornerRadius(12)
                }
                .disabled(scannedProductName.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding(14)
            .background(Color.white)
            .cornerRadius(14)
            .shadow(color: AppTheme.primaryPurple.opacity(0.06), radius: 6, x: 0, y: 3)
        }
    }
    

    
    // MARK: - Search Bar
    private var searchBar: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16))
                .foregroundColor(AppTheme.textSecondary)
            
            TextField("Search products database...", text: $searchText)
                .font(.system(size: 16))
                .foregroundColor(AppTheme.textPrimary)
        }
        .padding(14)
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: AppTheme.primaryPurple.opacity(0.06), radius: 6, x: 0, y: 3)
    }
    
    // MARK: - Info Banner
    private var infoBanner: some View {
        HStack(spacing: 10) {
            Image(systemName: "info.circle.fill")
                .foregroundColor(AppTheme.primaryPurple)
            Text("Product library for \(skinType.rawValue) skin")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(AppTheme.textPrimary)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.primaryPurple.opacity(0.08))
        .cornerRadius(12)
    }
    
    // MARK: - Product Section
    private func productSection(title: String, products: [Product], isSafe: Bool) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(isSafe ? AppTheme.accentTeal : AppTheme.accentCoral)
            
            ForEach(products) { product in
                EnhancedProductRow(product: product, isSafe: isSafe)
            }
        }
    }
    
    // MARK: - Actions
    private func searchForProduct(_ name: String) {
        searchText = name
    }
}

// MARK: - Enhanced Product Row

struct EnhancedProductRow: View {
    let product: Product
    let isSafe: Bool
    @State private var isExpanded = false
    
    var body: some View {
        VStack(spacing: 0) {
            Button(action: { withAnimation(.easeInOut(duration: 0.2)) { isExpanded.toggle() } }) {
                HStack(spacing: 14) {
                    ZStack {
                        Circle()
                            .fill((isSafe ? AppTheme.accentTeal : AppTheme.accentCoral).opacity(0.12))
                            .frame(width: 42, height: 42)
                        Image(systemName: isSafe ? "checkmark" : "xmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(isSafe ? AppTheme.accentTeal : AppTheme.accentCoral)
                    }
                    
                    VStack(alignment: .leading, spacing: 3) {
                        Text(product.name)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(AppTheme.textPrimary)
                        Text(product.category)
                            .font(.system(size: 13))
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    
                    Spacer()
                    
                    // Rating
                    HStack(spacing: 3) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 11))
                            .foregroundColor(AppTheme.warningAmber)
                        Text(String(format: "%.1f", product.rating))
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(AppTheme.textSecondary)
                }
            }
            
            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {
                    Divider().opacity(0.5).padding(.vertical, 6)
                    
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundColor(AppTheme.primaryPurple)
                        Text("Verdict:")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(AppTheme.primaryPurple)
                        
                        SpeechButton(text: "Verdict for \(product.name): \(product.verdict)")
                    }
                    
                    Text(product.verdict)
                        .font(.system(size: 13))
                        .foregroundColor(AppTheme.textPrimary)
                        .lineSpacing(3)
                    
                    // Ingredients
                    Text("Key Ingredients:")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(AppTheme.textSecondary)
                        .padding(.top, 4)
                    
                    FlowLayout(spacing: 6) {
                        ForEach(product.ingredients, id: \.self) { ingredient in
                            Text(ingredient)
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(AppTheme.primaryPurple)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(AppTheme.primaryPurple.opacity(0.08))
                                .cornerRadius(8)
                        }
                    }
                }
                .padding(.top, 4)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(14)
        .cardStyle()
    }
}

// MARK: - Flow Layout

struct FlowLayout: Layout {
    var spacing: CGFloat = 6
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }
    
    private func arrange(proposal: ProposedViewSize, subviews: Subviews) -> (positions: [CGPoint], size: CGSize) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var maxHeight: CGFloat = 0
        var rowMaxHeight: CGFloat = 0
        
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += rowMaxHeight + spacing
                rowMaxHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            x += size.width + spacing
            rowMaxHeight = max(rowMaxHeight, size.height)
            maxHeight = max(maxHeight, y + rowMaxHeight)
        }
        
        return (positions, CGSize(width: maxWidth, height: maxHeight))
    }
}

// MARK: - Camera Simulator

struct CameraSimulatorView: View {
    @Binding var productName: String
    let onAnalyze: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var isScanning = false
    @State private var scanProgress: CGFloat = 0
    @State private var localInput = ""
    
    // Simulated product names that the "camera" can detect
    private let sampleDetections = [
        "Niacinamide 10% Serum",
        "Hyaluronic Acid Moisturizer",
        "Salicylic Acid Face Wash",
        "Coconut Oil Body Lotion",
        "Retinol Night Cream",
        "Vitamin C Brightening Serum",
        "Alcohol-Free Toner",
        "Clay Deep Cleansing Mask",
        "Shea Butter Hand Cream",
        "SPF 50 Sunscreen Gel",
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Camera Preview Area
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.black.opacity(0.9))
                        .frame(height: 300)
                    
                    if isScanning {
                        // Scan animation
                        VStack(spacing: 16) {
                            ProgressView()
                                .tint(.white)
                                .scaleEffect(1.5)
                            Text("Scanning product...")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white)
                            
                            // Progress bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    Capsule()
                                        .fill(Color.white.opacity(0.2))
                                        .frame(height: 4)
                                    Capsule()
                                        .fill(AppTheme.accentTeal)
                                        .frame(width: geo.size.width * scanProgress, height: 4)
                                }
                            }
                            .frame(height: 4)
                            .padding(.horizontal, 40)
                        }
                    } else {
                        VStack(spacing: 16) {
                            Image(systemName: "camera.viewfinder")
                                .font(.system(size: 60))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text("Point camera at product label")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white.opacity(0.7))
                            
                            // Viewfinder corners
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(AppTheme.accentTeal, lineWidth: 2)
                                .frame(width: 200, height: 120)
                        }
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                // Quick Scan Buttons
                VStack(alignment: .leading, spacing: 10) {
                    Text("Quick Scan (Tap to simulate)")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(AppTheme.textSecondary)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(sampleDetections, id: \.self) { product in
                                Button(action: {
                                    simulateScan(product)
                                }) {
                                    Text(product)
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundColor(AppTheme.primaryPurple)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(AppTheme.primaryPurple.opacity(0.08))
                                        .cornerRadius(12)
                                }
                            }
                        }
                    }
                }
                
                // Manual Entry
                VStack(alignment: .leading, spacing: 8) {
                    Text("Or type product name:")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(AppTheme.textSecondary)
                    
                    HStack {
                        TextField("Product name or ingredients...", text: $localInput)
                            .font(.system(size: 15))
                        
                        Button("Scan") {
                            simulateScan(localInput)
                        }
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(AppTheme.accentTeal)
                        .cornerRadius(10)
                        .disabled(localInput.isEmpty)
                    }
                    .padding(12)
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: AppTheme.primaryPurple.opacity(0.06), radius: 4)
                }
                
                Spacer()
            }
            .padding(20)
            .background(AppTheme.backgroundLight)
            .navigationTitle("Scan Product")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
    
    private func simulateScan(_ name: String) {
        isScanning = true
        scanProgress = 0
        
        Task {
            for i in 1...10 {
                try? await Task.sleep(for: .milliseconds(150))
                scanProgress = CGFloat(i) / 10.0
            }
            productName = name
            isScanning = false
            onAnalyze()
            dismiss()
        }
    }
}
