import SwiftUI

struct SampleData {
    
    // MARK: - Default User
    static let defaultUser = UserProfile(
        name: "Tanreet",
        skinType: .oily,
        hairType: .dry
    )
    
    // MARK: - Onboarding Pages
    static let onboardingPages: [OnboardingPage] = [
        OnboardingPage(
            title: "Analyze Your Skin & Hair",
            description: "Take a quick quiz to understand your unique skin and hair type for personalized care.",
            systemImage: "face.smiling",
            bgColor: AppTheme.primaryPurple.opacity(0.1)
        ),
        OnboardingPage(
            title: "Detailed Analysis",
            description: "Get product insights, personalized routines, and diet plans from our curated care database.",
            systemImage: "star.bubble.fill",
            bgColor: AppTheme.accentTeal.opacity(0.1)
        ),
        OnboardingPage(
            title: "Scan & Know",
            description: "Scan any product to instantly check if it's safe for your skin type.",
            systemImage: "camera.viewfinder",
            bgColor: AppTheme.primaryPink.opacity(0.1)
        )
    ]
    
    // MARK: - Daily Tips
    static let dailyTips: [DailyTip] = [
        DailyTip(title: "Stay Hydrated!", description: "Drink more water for healthy skin.", icon: "drop.fill"),
        DailyTip(title: "Sunscreen First!", description: "Apply SPF 30+ every morning.", icon: "sun.max.fill"),
        DailyTip(title: "Sleep Well", description: "7-8 hours of sleep helps skin repair.", icon: "moon.zzz.fill"),
        DailyTip(title: "Clean Pillowcase", description: "Change it weekly to avoid breakouts.", icon: "bed.double.fill"),
        DailyTip(title: "Don't Touch!", description: "Avoid touching your face frequently.", icon: "hand.raised.slash.fill"),
        DailyTip(title: "Eat Greens", description: "Veggies boost your skin glow.", icon: "leaf.fill"),
        DailyTip(title: "Remove Makeup", description: "Never sleep with makeup on!", icon: "sparkles"),
        DailyTip(title: "Vitamin C", description: "Apply in AM for brightening & protection.", icon: "sun.min.fill"),
    ]
    
    // MARK: - Routine Steps (with descriptions & duration)
    static let routineSteps: [RoutineStep] = [
        // Oily Skin - Morning
        RoutineStep(order: 1, name: "Cleanser", description: "Gel-based cleanser to remove overnight oil", timeOfDay: .morning, skinType: .oily, duration: "60 sec"),
        RoutineStep(order: 2, name: "Niacinamide Serum", description: "Controls sebum & minimizes pores", timeOfDay: .morning, skinType: .oily, duration: "30 sec"),
        RoutineStep(order: 3, name: "Oil-Free Moisturizer", description: "Lightweight hydration without clogging pores", timeOfDay: .morning, skinType: .oily, duration: "30 sec"),
        RoutineStep(order: 4, name: "Sunscreen SPF 50", description: "Matte-finish, non-comedogenic SPF", timeOfDay: .morning, skinType: .oily, duration: "30 sec"),
        // Oily Skin - Evening
        RoutineStep(order: 1, name: "Oil Cleanser", description: "Remove sunscreen & makeup effectively", timeOfDay: .evening, skinType: .oily, duration: "60 sec"),
        RoutineStep(order: 2, name: "Salicylic Acid", description: "BHA exfoliant to unclog pores", timeOfDay: .evening, skinType: .oily, duration: "Apply & wait 2 min"),
        RoutineStep(order: 3, name: "Retinol Serum", description: "Anti-aging & acne prevention (2-3x/week)", timeOfDay: .evening, skinType: .oily, duration: "30 sec"),
        RoutineStep(order: 4, name: "Night Gel Cream", description: "Light overnight recovery moisturizer", timeOfDay: .evening, skinType: .oily, duration: "30 sec"),
        
        // Dry Skin - Morning
        RoutineStep(order: 1, name: "Cream Cleanser", description: "Gentle, non-stripping milk cleanser", timeOfDay: .morning, skinType: .dry, duration: "60 sec"),
        RoutineStep(order: 2, name: "Hyaluronic Acid Serum", description: "Draws moisture into skin for deep hydration", timeOfDay: .morning, skinType: .dry, duration: "30 sec"),
        RoutineStep(order: 3, name: "Rich Moisturizer", description: "Ceramide-based cream for barrier repair", timeOfDay: .morning, skinType: .dry, duration: "30 sec"),
        RoutineStep(order: 4, name: "Sunscreen SPF 50", description: "Moisturizing sunscreen with hyaluronic acid", timeOfDay: .morning, skinType: .dry, duration: "30 sec"),
        // Dry Skin - Evening
        RoutineStep(order: 1, name: "Micellar Water", description: "Gentle makeup & impurity removal", timeOfDay: .evening, skinType: .dry, duration: "60 sec"),
        RoutineStep(order: 2, name: "Nourishing Night Cream", description: "Intense overnight hydration treatment", timeOfDay: .evening, skinType: .dry, duration: "30 sec"),
        RoutineStep(order: 3, name: "Facial Oil", description: "Rosehip or argan oil to seal moisture", timeOfDay: .evening, skinType: .dry, duration: "30 sec"),
        
        // Combination Skin - Morning
        RoutineStep(order: 1, name: "Gentle Cleanser", description: "Balanced pH cleanser for mixed skin", timeOfDay: .morning, skinType: .combination, duration: "60 sec"),
        RoutineStep(order: 2, name: "Balancing Toner", description: "Evens out oil & hydration levels", timeOfDay: .morning, skinType: .combination, duration: "30 sec"),
        RoutineStep(order: 3, name: "Lightweight Moisturizer", description: "Gel-cream that hydrates without excess oil", timeOfDay: .morning, skinType: .combination, duration: "30 sec"),
        RoutineStep(order: 4, name: "Sunscreen SPF 40", description: "Lightweight, non-greasy sun protection", timeOfDay: .morning, skinType: .combination, duration: "30 sec"),
        // Combination Skin - Evening
        RoutineStep(order: 1, name: "Double Cleanse", description: "Oil cleanser then water-based cleanser", timeOfDay: .evening, skinType: .combination, duration: "2 min"),
        RoutineStep(order: 2, name: "AHA/BHA Serum", description: "Gentle exfoliation (2x/week)", timeOfDay: .evening, skinType: .combination, duration: "Apply & wait"),
        RoutineStep(order: 3, name: "Hydrating Gel Cream", description: "Non-comedogenic overnight moisture", timeOfDay: .evening, skinType: .combination, duration: "30 sec"),
        
        // Normal Skin - Morning
        RoutineStep(order: 1, name: "Gentle Foaming Cleanser", description: "Light foam cleanser to refresh", timeOfDay: .morning, skinType: .normal, duration: "60 sec"),
        RoutineStep(order: 2, name: "Vitamin C Serum", description: "Antioxidant protection & brightening", timeOfDay: .morning, skinType: .normal, duration: "30 sec"),
        RoutineStep(order: 3, name: "Daily Moisturizer", description: "Balanced daily hydration", timeOfDay: .morning, skinType: .normal, duration: "30 sec"),
        RoutineStep(order: 4, name: "Sunscreen SPF 30", description: "Daily sun protection", timeOfDay: .morning, skinType: .normal, duration: "30 sec"),
        // Normal Skin - Evening
        RoutineStep(order: 1, name: "Gentle Cleanser", description: "Remove the day's impurities", timeOfDay: .evening, skinType: .normal, duration: "60 sec"),
        RoutineStep(order: 2, name: "Peptide Serum", description: "Stimulates collagen production", timeOfDay: .evening, skinType: .normal, duration: "30 sec"),
        RoutineStep(order: 3, name: "Night Moisturizer", description: "Nourishing overnight repair cream", timeOfDay: .evening, skinType: .normal, duration: "30 sec"),
    ]
    
    // MARK: - Products (with ingredients, rating, verdict)
    static let products: [Product] = [
        // Oily Skin
        Product(name: "Gel-Based Cleanser", isSafe: true, skinType: .oily, category: "Cleanser", ingredients: ["Salicylic Acid", "Tea Tree", "Aloe Vera"], rating: 4.5, verdict: "Excellent for controlling excess oil without stripping skin"),
        Product(name: "Niacinamide Serum", isSafe: true, skinType: .oily, category: "Serum", ingredients: ["Niacinamide", "Zinc PCA", "Hyaluronic Acid"], rating: 4.8, verdict: "Gold standard for oily skin — controls sebum and minimizes pores"),
        Product(name: "Oil-Free Moisturizer", isSafe: true, skinType: .oily, category: "Moisturizer", ingredients: ["Hyaluronic Acid", "Glycerin", "Aloe Vera"], rating: 4.3, verdict: "Great lightweight option that hydrates without adding shine"),
        Product(name: "Salicylic Acid Wash", isSafe: true, skinType: .oily, category: "Cleanser", ingredients: ["Salicylic Acid 2%", "Glycerin"], rating: 4.6, verdict: "BHA-powered deep pore cleansing — use 1-2x daily"),
        Product(name: "Clay Mask", isSafe: true, skinType: .oily, category: "Mask", ingredients: ["Kaolin Clay", "Bentonite", "Charcoal"], rating: 4.4, verdict: "Weekly treatment to absorb excess oil and detoxify pores"),
        Product(name: "Coconut Oil", isSafe: false, skinType: .oily, category: "Oil", ingredients: ["Coconut Oil"], rating: 2.1, verdict: "⚠️ Highly comedogenic — will clog pores and worsen breakouts"),
        Product(name: "Alcohol-Based Toner", isSafe: false, skinType: .oily, category: "Toner", ingredients: ["Denatured Alcohol", "Fragrance"], rating: 1.8, verdict: "⚠️ Strips skin and triggers rebound oil production"),
        Product(name: "Heavy Cream Moisturizer", isSafe: false, skinType: .oily, category: "Moisturizer", ingredients: ["Petroleum", "Mineral Oil", "Lanolin"], rating: 2.0, verdict: "⚠️ Too occlusive — traps oil and causes breakouts"),
        
        // Dry Skin
        Product(name: "Cream Cleanser", isSafe: true, skinType: .dry, category: "Cleanser", ingredients: ["Ceramides", "Glycerin", "Hyaluronic Acid"], rating: 4.7, verdict: "Gentle cleansing that maintains moisture barrier"),
        Product(name: "Hyaluronic Acid Serum", isSafe: true, skinType: .dry, category: "Serum", ingredients: ["Hyaluronic Acid", "Vitamin B5", "Aloe"], rating: 4.9, verdict: "Holds 1000x its weight in water — essential for dry skin"),
        Product(name: "Shea Butter Cream", isSafe: true, skinType: .dry, category: "Moisturizer", ingredients: ["Shea Butter", "Squalane", "Ceramides"], rating: 4.6, verdict: "Rich emollient that deeply nourishes and repairs"),
        Product(name: "Rosehip Oil", isSafe: true, skinType: .dry, category: "Oil", ingredients: ["Rosehip Seed Oil", "Vitamin A", "Vitamin C"], rating: 4.5, verdict: "Lightweight oil that repairs and brightens dry skin"),
        Product(name: "Foaming Cleanser", isSafe: false, skinType: .dry, category: "Cleanser", ingredients: ["SLS", "Foaming Agent"], rating: 2.3, verdict: "⚠️ Harsh surfactants strip natural oils from dry skin"),
        Product(name: "Witch Hazel Toner", isSafe: false, skinType: .dry, category: "Toner", ingredients: ["Witch Hazel", "Alcohol"], rating: 2.5, verdict: "⚠️ Astringent properties worsen dryness and irritation"),
        Product(name: "Benzoyl Peroxide", isSafe: false, skinType: .dry, category: "Treatment", ingredients: ["Benzoyl Peroxide 10%"], rating: 2.2, verdict: "⚠️ Very drying — can cause peeling and flaking on dry skin"),
        
        // Combination Skin
        Product(name: "Balanced Cleanser", isSafe: true, skinType: .combination, category: "Cleanser", ingredients: ["Glycerin", "Green Tea", "Ceramides"], rating: 4.4, verdict: "Balanced formula that cleans without over-drying"),
        Product(name: "Lightweight Serum", isSafe: true, skinType: .combination, category: "Serum", ingredients: ["Niacinamide", "Hyaluronic Acid"], rating: 4.5, verdict: "Balances oil production while hydrating dry areas"),
        Product(name: "Gel Moisturizer", isSafe: true, skinType: .combination, category: "Moisturizer", ingredients: ["Aloe Vera", "Hyaluronic Acid", "Squalane"], rating: 4.3, verdict: "Water-gel texture works for both oily and dry zones"),
        Product(name: "Heavy Oils", isSafe: false, skinType: .combination, category: "Oil", ingredients: ["Mineral Oil", "Coconut Oil"], rating: 2.4, verdict: "⚠️ Will make T-zone oilier and clog pores"),
        Product(name: "Harsh Exfoliants", isSafe: false, skinType: .combination, category: "Exfoliant", ingredients: ["Walnut Shell", "Microbeads"], rating: 1.9, verdict: "⚠️ Physical scrubs cause micro-tears — use chemical exfoliants instead"),
        
        // Normal Skin
        Product(name: "Gentle Cleanser", isSafe: true, skinType: .normal, category: "Cleanser", ingredients: ["Chamomile", "Glycerin", "Aloe"], rating: 4.5, verdict: "Perfect everyday gentle cleanser"),
        Product(name: "Vitamin C Serum", isSafe: true, skinType: .normal, category: "Serum", ingredients: ["L-Ascorbic Acid", "Vitamin E", "Ferulic Acid"], rating: 4.8, verdict: "Brightens, protects, and boosts collagen"),
        Product(name: "SPF Moisturizer", isSafe: true, skinType: .normal, category: "Moisturizer", ingredients: ["SPF 30", "Hyaluronic Acid", "Niacinamide"], rating: 4.4, verdict: "2-in-1 hydration + protection for easy routine"),
        Product(name: "Strong Retinoids", isSafe: false, skinType: .normal, category: "Treatment", ingredients: ["Tretinoin 0.1%"], rating: 2.6, verdict: "⚠️ Too strong for normal skin — start with low-dose retinol"),
        Product(name: "Abrasive Scrubs", isSafe: false, skinType: .normal, category: "Exfoliant", ingredients: ["Apricot Kernel", "Microbeads"], rating: 2.1, verdict: "⚠️ Can damage healthy skin barrier — use enzyme exfoliants"),
        
        // --- DERMA RECOMMENDED PRODUCTS ---
        Product(name: "CeraVe Hydrating Cleanser", isSafe: true, skinType: .dry, category: "Cleanser", ingredients: ["Ceramides", "Hyaluronic Acid"], rating: 4.9, verdict: "Dermatologist favorite for maintaining skin barrier"),
        Product(name: "La Roche-Posay Effaclar Duo", isSafe: true, skinType: .oily, category: "Treatment", ingredients: ["Benzoyl Peroxide", "LHA"], rating: 4.7, verdict: "Highly recommended for acne-prone skin"),
        Product(name: "Cetaphil Gentle Skin Cleanser", isSafe: true, skinType: .normal, category: "Cleanser", ingredients: ["Glycerin", "Vitamin B5"], rating: 4.8, verdict: "Classic non-irritating formula for all skin types"),
        Product(name: "Paula's Choice 2% BHA", isSafe: true, skinType: .oily, category: "Exfoliant", ingredients: ["Salicylic Acid"], rating: 4.9, verdict: "The gold standard for chemical exfoliation & clear pores"),
        Product(name: "Neutrogena Hydro Boost", isSafe: true, skinType: .combination, category: "Moisturizer", ingredients: ["Hyaluronic Acid", "Dimethicone"], rating: 4.6, verdict: "Great water-gel texture for combination skin"),
    ]
    
    // MARK: - Diet Items
    static let dietItems: [DietItem] = [
        // Superfoods
        DietItem(name: "Salmon", benefit: "Rich in Omega-3", icon: "fish.fill", category: .superfoods, skinImpact: "High Hydration & Glow", hairImpact: "Scalp Health & Shine"),
        DietItem(name: "Avocado", benefit: "Healthy Fats", icon: "app.gift.fill", category: .superfoods, skinImpact: "Barrier Repair", hairImpact: "Moisture Control"),
        DietItem(name: "Walnuts", benefit: "Zinc & Biotin", icon: "shield.righthalf.filled", category: .superfoods, skinImpact: "Acne Prevention", hairImpact: "Growth & Strength"),
        
        // Greens
        DietItem(name: "Spinach", benefit: "Iron & Folate", icon: "leaf.fill", category: .greens, skinImpact: "Cell Repair & Glow", hairImpact: "Strength & Reduced Fall"),
        DietItem(name: "Kale", benefit: "Vitamin K", icon: "leaf.arrow.triangle.circlepath", category: .greens, skinImpact: "Reduced Dark Circles", hairImpact: "Scalp Circulation"),
        DietItem(name: "Broccoli", benefit: "Vitamin C", icon: "sun.max.fill", category: .greens, skinImpact: "Collagen Boost", hairImpact: "Nourished Follicles"),
        
        // Fruits
        DietItem(name: "Blueberries", benefit: "Antioxidants", icon: "circle.grid.3x3.fill", category: .fruits, skinImpact: "Anti-Aging Glow", hairImpact: "Follicle Protection"),
        DietItem(name: "Oranges", benefit: "Vitamin C", icon: "mouth.fill", category: .fruits, skinImpact: "Brightness", hairImpact: "Iron Absorption"),
        DietItem(name: "Papaya", benefit: "Enzymes", icon: "sparkles", category: .fruits, skinImpact: "Exfoliation", hairImpact: "Scalp Balance"),
        
        // Avoid
        DietItem(name: "Sugary Drinks", benefit: "Spikes Insulin", icon: "drop.triangle.fill", category: .avoid, skinImpact: "High Acne Risk", hairImpact: "Scalp Inflammation"),
        DietItem(name: "Deep Fried Food", benefit: "High Oil Content", icon: "flame.fill", category: .avoid, skinImpact: "Excess Sebum", hairImpact: "Oily Scalp"),
        DietItem(name: "Processed Meat", benefit: "High Sodium", icon: "exclamationmark.shield.fill", category: .avoid, skinImpact: "Puffiness & Dehydration", hairImpact: "Dryness & Dullness")
    ]
    
    // MARK: - Meal Plans
    static let mealPlans: [DailyMealPlan] = [
        DailyMealPlan(
            name: "Clear Skin & Detox",
            goal: "For Oily/Acne-Prone Skin",
            meals: [
                Meal(name: "Green Power Smoothie", description: "Spinach, green apple, ginger, and chia seeds", icon: "🥤", calories: 280, protein: "10g", ingredients: ["Spinach", "Green Apple", "Ginger", "Chia Seeds", "Water"], type: .breakfast),
                Meal(name: "Lemony Chickpea Salad", description: "Quinoa with chickpeas, cucumber, and kale", icon: "🥗", calories: 420, protein: "16g", ingredients: ["Quinoa", "Chickpeas", "Kale", "Cucumber", "Lemon"], type: .lunch),
                Meal(name: "Wild Caught Salmon", description: "Omega-3 rich salmon with steamed asparagus", icon: "🐟", calories: 510, protein: "38g", ingredients: ["Salmon", "Asparagus", "Olive Oil", "Garlic"], type: .dinner),
                Meal(name: "Blueberry Bowl", description: "High antioxidant organic blueberries", icon: "🫐", calories: 110, protein: "2g", ingredients: ["Blueberries", "Walnuts"], type: .snack)
            ]
        ),
        DailyMealPlan(
            name: "Deep Hydration Plan",
            goal: "For Dry/Sensitive Skin",
            meals: [
                Meal(name: "Avocado & Egg Toast", description: "Whole grain bread with avocado and poached egg", icon: "🥑", calories: 380, protein: "14g", ingredients: ["Whole grain bread", "Avocado", "Organic Egg", "Red Pepper Flakes"], type: .breakfast),
                Meal(name: "Hearty Lentil Soup", description: "Slow-cooked lentils with carrots and pumpkin", icon: "🍲", calories: 390, protein: "20g", ingredients: ["Lentils", "Carrots", "Pumpkin", "Onion", "Turmeric"], type: .lunch),
                Meal(name: "Roasted Sweet Potato Bowl", description: "With grilled chicken and creamy tahini", icon: "🍠", calories: 540, protein: "35g", ingredients: ["Sweet Potato", "Chicken Breast", "Tahini", "Spinach"], type: .dinner),
                Meal(name: "Greek Yogurt with Honey", description: "Prebiotics and hydration", icon: "🥣", calories: 160, protein: "12g", ingredients: ["Greek Yogurt", "Honey", "Almonds"], type: .snack)
            ]
        ),
        DailyMealPlan(
            name: "Hair Strength & Shine",
            goal: "For Hair Growth & Vitality",
            meals: [
                Meal(name: "Oatmeal with Berries", description: "Steel-cut oats with strawberries and seeds", icon: "🥣", calories: 320, protein: "12g", ingredients: ["Steel-cut Oats", "Strawberries", "Pumpkin Seeds"], type: .breakfast),
                Meal(name: "Turkey & Spinach Wrap", description: "Lean protein and iron for hair follicles", icon: "🌯", calories: 410, protein: "28g", ingredients: ["Turkey Breast", "Spinach", "Whole Wheat Wrap"], type: .lunch),
                Meal(name: "Beef & Broccoli Stir-fry", description: "Iron and zinc rich dinner", icon: "🥦", calories: 580, protein: "42g", ingredients: ["Lean Beef", "Broccoli", "Soy Sauce", "Sesame Seeds"], type: .dinner),
                Meal(name: "Handful of Brazilian Nuts", description: "Rich in selenium for hair health", icon: "🌰", calories: 180, protein: "4g", ingredients: ["Brazil Nuts", "Dark Chocolate"], type: .snack)
            ]
        )
    ]
    
    // MARK: - Ingredient Database (for product scanning)
    static let ingredientDatabase: [(name: String, description: String)] = [
        ("Salicylic Acid", "BHA that unclogs pores and exfoliates"),
        ("Niacinamide", "Vitamin B3 that controls oil and brightens skin"),
        ("Hyaluronic Acid", "Deep moisture — holds 1000x its weight in water"),
        ("Retinol", "Vitamin A derivative for anti-aging and acne"),
        ("Glycolic Acid", "AHA that exfoliates and brightens"),
        ("Vitamin C", "Antioxidant that brightens and protects from UV"),
        ("Ceramides", "Strengthen skin barrier and retain moisture"),
        ("Zinc", "Anti-inflammatory that controls oil"),
        ("Tea Tree", "Natural antibacterial for acne-prone skin"),
        ("Aloe Vera", "Soothing and hydrating for all skin types"),
        ("Coconut Oil", "Moisturizing but highly comedogenic"),
        ("Mineral Oil", "Occlusive — can clog pores"),
        ("Alcohol", "Drying agent that strips skin"),
        ("Fragrance", "Can cause irritation and sensitivity"),
        ("SLS", "Harsh surfactant that strips natural oils"),
        ("Petroleum", "Heavy occlusive — not for oily skin"),
        ("Benzoyl Peroxide", "Kills acne bacteria but very drying"),
        ("Squalane", "Lightweight oil great for all skin types"),
        ("Peptides", "Stimulate collagen production"),
        ("Argan Oil", "Rich in Vitamin E, great for dry skin"),
        ("Charcoal", "Draws out impurities from pores"),
        ("Lactic Acid", "Gentle AHA for sensitive and dry skin"),
        ("Azelaic Acid", "Reduces redness and treats acne gently"),
        ("Shea Butter", "Rich emollient for very dry skin"),
        ("SPF", "Essential sun protection"),
    ]
    
    // MARK: - Harmful Ingredients by Skin Type
    static func harmfulIngredientsFor(skinType: SkinType) -> [String] {
        switch skinType {
        case .oily: return ["Coconut Oil", "Mineral Oil", "Petroleum", "Alcohol", "Lanolin", "SLS"]
        case .dry: return ["Alcohol", "SLS", "Benzoyl Peroxide", "Witch Hazel", "Fragrance"]
        case .combination: return ["Coconut Oil", "Mineral Oil", "Alcohol", "SLS"]
        case .normal: return ["SLS", "Alcohol", "Fragrance"]
        }
    }
    
    // MARK: - Beneficial Ingredients by Skin Type
    static func beneficialIngredientsFor(skinType: SkinType) -> [String] {
        switch skinType {
        case .oily: return ["Salicylic Acid", "Niacinamide", "Zinc", "Tea Tree", "Charcoal", "Clay"]
        case .dry: return ["Hyaluronic Acid", "Ceramides", "Squalane", "Shea Butter", "Argan Oil", "Aloe Vera"]
        case .combination: return ["Niacinamide", "Hyaluronic Acid", "Green Tea", "Glycerin", "Squalane"]
        case .normal: return ["Vitamin C", "Hyaluronic Acid", "Peptides", "SPF", "Aloe Vera"]
        }
    }
    
    // MARK: - Default Reminders
    static func defaultReminders() -> [SkinReminder] {
        let calendar = Calendar.current
        let morningTime = calendar.date(bySettingHour: 7, minute: 30, second: 0, of: Date()) ?? Date()
        let eveningTime = calendar.date(bySettingHour: 21, minute: 0, second: 0, of: Date()) ?? Date()
        let waterTime = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: Date()) ?? Date()
        let spfTime = calendar.date(bySettingHour: 10, minute: 0, second: 0, of: Date()) ?? Date()
        
        return [
            SkinReminder(title: "Morning Routine 🌅", time: morningTime, icon: "sun.max.fill", isEnabled: true, timeOfDay: .morning),
            SkinReminder(title: "Evening Routine 🌙", time: eveningTime, icon: "moon.fill", isEnabled: true, timeOfDay: .evening),
            SkinReminder(title: "Drink Water 💧", time: waterTime, icon: "drop.fill", isEnabled: true, timeOfDay: .morning),
            SkinReminder(title: "Reapply Sunscreen ☀️", time: spfTime, icon: "sun.max.fill", isEnabled: false, timeOfDay: .morning),
        ]
    }
    
    // MARK: - Quiz Questions
    static let skinQuizQuestions: [QuizQuestion] = [
        QuizQuestion(
            question: "How does your face feel after washing?",
            options: ["Tight & dry", "Oily within an hour", "Oily in T-zone, dry on cheeks", "Comfortable & balanced"]
        ),
        QuizQuestion(
            question: "How often do you get breakouts?",
            options: ["Rarely", "Frequently", "Mostly on forehead & nose", "Occasionally"]
        ),
        QuizQuestion(
            question: "How do your pores look?",
            options: ["Barely visible", "Large & visible", "Large on nose, small on cheeks", "Medium sized"]
        ),
        QuizQuestion(
            question: "How does your skin react to new products?",
            options: ["Gets irritated easily", "Usually fine", "Depends on the area", "Mostly fine"]
        ),
    ]
    
    static let hairQuizQuestions: [QuizQuestion] = [
        QuizQuestion(
            question: "How quickly does your hair get greasy?",
            options: ["After 3+ days", "Within a day", "2 days"]
        ),
        QuizQuestion(
            question: "How does your hair feel after air-drying?",
            options: ["Frizzy & rough", "Flat & limp", "Soft & manageable"]
        ),
    ]
    
    // MARK: - Hair Care Products (Full Matrix)
    static let hairProducts: [HairProduct] = [
        // DRY HAIR
        HairProduct(name: "Hydra-Moist Shampoo", category: .shampoo, benefit: "Restores moisture", scalpImpact: "Soothing", strengthImpact: "Mid-shaft hydration", hairType: .dry, hairIssue: .hairFall, rating: 4.8, icon: "drop.fill"),
        HairProduct(name: "Creamy Shea Conditioner", category: .conditioner, benefit: "Deep detangling", scalpImpact: "Moisture seal", strengthImpact: "Fiber smoothing", hairType: .dry, hairIssue: .frizz, rating: 4.6, icon: "plus.circle.fill"),
        HairProduct(name: "Argan Shine Serum", category: .serum, benefit: "Glossy finish", scalpImpact: "None", strengthImpact: "Surface protection", hairType: .dry, hairIssue: .frizz, rating: 4.7, icon: "sparkles"),
        HairProduct(name: "Coconut Sleep Oil", category: .oil, benefit: "Overnight repair", scalpImpact: "Deep nourishment", strengthImpact: "Elasticity boost", hairType: .dry, hairIssue: .breakage, rating: 4.9, icon: "moon.stars.fill"),
        HairProduct(name: "Butter Deep Mask", category: .mask, benefit: "Intense hydration", scalpImpact: "Scalp relief", strengthImpact: "Structural repair", hairType: .dry, hairIssue: .breakage, rating: 4.8, icon: "mouth.fill"),

        // OILY HAIR
        HairProduct(name: "Scalp Purge Shampoo", category: .shampoo, benefit: "Controls sebum", scalpImpact: "Antifungal defense", strengthImpact: "Clean roots", hairType: .oily, hairIssue: .scalpOil, rating: 4.7, icon: "drop.triangle.fill"),
        HairProduct(name: "Weightless Conditioner", category: .conditioner, benefit: "Light hydration", scalpImpact: "None", strengthImpact: "Softness", hairType: .oily, hairIssue: .scalpOil, rating: 4.4, icon: "flame.fill"),
        HairProduct(name: "Mattifying Mist", category: .serum, benefit: "Reduces shine", scalpImpact: "Oil absorption", strengthImpact: "None", hairType: .oily, hairIssue: .dandruff, rating: 4.6, icon: "wind"),
        HairProduct(name: "Tea Tree Scalp Oil", category: .oil, benefit: "Balances scalp", scalpImpact: "Antiseptic action", strengthImpact: "Follicle health", hairType: .oily, hairIssue: .dandruff, rating: 4.8, icon: "leaf.fill"),
        HairProduct(name: "Clay Detox Mask", category: .mask, benefit: "Deep pore cleanse", scalpImpact: "Toxin removal", strengthImpact: "None", hairType: .oily, hairIssue: .scalpOil, rating: 4.7, icon: "circle.grid.3x3.fill"),

        // CURLY HAIR
        HairProduct(name: "Co-Wash Cleanser", category: .shampoo, benefit: "Gentle cleanse", scalpImpact: "Barrier protection", strengthImpact: "Curl retention", hairType: .curly, hairIssue: .frizz, rating: 4.9, icon: "bubbles.and.sparkles"),
        HairProduct(name: "Curl Definition Conditioner", category: .conditioner, benefit: "Enhances loops", scalpImpact: "None", strengthImpact: "Snap-back elasticity", hairType: .curly, hairIssue: .frizz, rating: 4.7, icon: "spiral"),
        HairProduct(name: "Anti-Humidity Serum", category: .serum, benefit: "Frizz shield", scalpImpact: "None", strengthImpact: "Surface seal", hairType: .curly, hairIssue: .frizz, rating: 4.8, icon: "cloud.rain.fill"),
        HairProduct(name: "Mango Butter Oil", category: .oil, benefit: "Locks moisture", scalpImpact: "Soothing", strengthImpact: "Pattern strength", hairType: .curly, hairIssue: .breakage, rating: 4.6, icon: "sun.max.fill"),
        HairProduct(name: "Bounce Back Mask", category: .mask, benefit: "Deep curl repair", scalpImpact: "Hydration", strengthImpact: "Mid-shaft reinforcement", hairType: .curly, hairIssue: .hairFall, rating: 4.8, icon: "person.2.fill"),

        // STRAIGHT HAIR
        HairProduct(name: "Volume Boost Shampoo", category: .shampoo, benefit: "Adds body", scalpImpact: "Root lift", strengthImpact: "None", hairType: .straight, hairIssue: .hairFall, rating: 4.5, icon: "arrow.up.circle"),
        HairProduct(name: "Silk Finish Conditioner", category: .conditioner, benefit: "Mirror shine", scalpImpact: "None", strengthImpact: "Fiber alignment", hairType: .straight, hairIssue: .breakage, rating: 4.6, icon: "burst.fill"),
        HairProduct(name: "Lightweight Gloss Serum", category: .serum, benefit: "Non-greasy shine", scalpImpact: "None", strengthImpact: "Heat protection", hairType: .straight, hairIssue: .frizz, rating: 4.7, icon: "sparkles"),
        HairProduct(name: "Rosemary Root Oil", category: .oil, benefit: "Stimulates roots", scalpImpact: "Increased circulation", strengthImpact: "New growth", hairType: .straight, hairIssue: .hairFall, rating: 4.8, icon: "leaf.fill"),
        HairProduct(name: "Weightless Volume Mask", category: .mask, benefit: "Nourishes without weigh", scalpImpact: "None", strengthImpact: "Core strength", hairType: .straight, hairIssue: .hairFall, rating: 4.4, icon: "cloud.fill"),

        // DAMAGED HAIR
        HairProduct(name: "Bond Repair Shampoo", category: .shampoo, benefit: "Rebuilds structure", scalpImpact: "Barrier repair", strengthImpact: "Core structural repair", hairType: .damaged, hairIssue: .breakage, rating: 4.9, icon: "bandage.fill"),
        HairProduct(name: "Intense Recover Conditioner", category: .conditioner, benefit: "Fills gaps in fiber", scalpImpact: "None", strengthImpact: "Split end mending", hairType: .damaged, hairIssue: .breakage, rating: 4.8, icon: "cross.case.fill"),
        HairProduct(name: "Keratin Infusion Serum", category: .serum, benefit: "Heat shield", scalpImpact: "None", strengthImpact: "High-heat resistance", hairType: .damaged, hairIssue: .breakage, rating: 4.7, icon: "flame.fill"),
        HairProduct(name: "Castor Strength Oil", category: .oil, benefit: "Thickens hair", scalpImpact: "Densely nutritious", strengthImpact: "Shaft thickening", hairType: .damaged, hairIssue: .hairFall, rating: 4.9, icon: "drop.fill"),
        HairProduct(name: "Emergency Recovery Mask", category: .mask, benefit: "Rescues brittle hair", scalpImpact: "Soothing", strengthImpact: "Maximum durability", hairType: .damaged, hairIssue: .breakage, rating: 4.9, icon: "checkmark.shield.fill"),
    ]
    
    // MARK: - Hair Care Routines (Complete Matrix)
    static let hairRoutineSteps: [HairRoutineStep] = [
        // DRY HAIR
        HairRoutineStep(order: 1, name: "Gentle Detangle", description: "Use a wide-tooth comb to prevent breakage.", routineType: .morning, hairType: .dry, duration: "2 min"),
        HairRoutineStep(order: 2, name: "Leave-In Cream", description: "Apply to ends to seal moisture for the day.", routineType: .morning, hairType: .dry, duration: "1 min"),
        HairRoutineStep(order: 1, name: "Hydrating Wash", description: "Use sulfate-free shampoo focused on roots.", routineType: .washDay, hairType: .dry, duration: "5 min"),
        HairRoutineStep(order: 2, name: "Deep Conditioning", description: "Leave conditioner for 5 mins before rinsing.", routineType: .washDay, hairType: .dry, duration: "5 min"),
        HairRoutineStep(order: 3, name: "Microfiber Dry", description: "Pat dry gently to avoid friction damage.", routineType: .washDay, hairType: .dry, duration: "10 min"),
        HairRoutineStep(order: 1, name: "Hot Oil Treatment", description: "Warm oil and massage into scalp and ends.", routineType: .weekly, hairType: .dry, duration: "30 min"),
        HairRoutineStep(order: 2, name: "Intense Moisture Mask", description: "Apply thick mask for deep nourishment.", routineType: .weekly, hairType: .dry, duration: "20 min"),

        // OILY HAIR
        HairRoutineStep(order: 1, name: "Scalp Massage", description: "Stimulate blood flow without adding oil.", routineType: .morning, hairType: .oily, duration: "2 min"),
        HairRoutineStep(order: 2, name: "Dry Shampoo", description: "Refresh roots to absorb morning sebum.", routineType: .morning, hairType: .oily, duration: "1 min"),
        HairRoutineStep(order: 1, name: "Clarifying Wash", description: "Focus on thorough scalp cleansing.", routineType: .washDay, hairType: .oily, duration: "5 min"),
        HairRoutineStep(order: 2, name: "Lightweight Condition", description: "Ends only! Avoid the scalp area.", routineType: .washDay, hairType: .oily, duration: "3 min"),
        HairRoutineStep(order: 3, name: "Cold Rinse", description: "Seal cuticles and refresh the scalp.", routineType: .washDay, hairType: .oily, duration: "30 sec"),
        HairRoutineStep(order: 1, name: "Scalp Scrub", description: "Exfoliate to remove build-up and flakes.", routineType: .weekly, hairType: .oily, duration: "10 min"),
        HairRoutineStep(order: 2, name: "Clay Treatment", description: "Balance oil production with a clay mask.", routineType: .weekly, hairType: .oily, duration: "15 min"),

        // CURLY HAIR
        HairRoutineStep(order: 1, name: "Refresh Mist", description: "Spray water/conditioner mix to reactivate curls.", routineType: .morning, hairType: .curly, duration: "2 min"),
        HairRoutineStep(order: 2, name: "Curl Cream", description: "Scrunch in cream for definition.", routineType: .morning, hairType: .curly, duration: "3 min"),
        HairRoutineStep(order: 1, name: "Co-Wash Cleansing", description: "Gently wash while maintaining natural oils.", routineType: .washDay, hairType: .curly, duration: "5 min"),
        HairRoutineStep(order: 2, name: "Squish to Condish", description: "Scrunch conditioner into wet hair.", routineType: .washDay, hairType: .curly, duration: "10 min"),
        HairRoutineStep(order: 3, name: "Plopping", description: "Wrap hair in a T-shirt to dry curls.", routineType: .washDay, hairType: .curly, duration: "20 min"),
        HairRoutineStep(order: 1, name: "Steam Treatment", description: "Use steam to help mask penetrate curls.", routineType: .weekly, hairType: .curly, duration: "15 min"),
        HairRoutineStep(order: 2, name: "Pattern Reset Mask", description: "Rebuild curl structure and elasticity.", routineType: .weekly, hairType: .curly, duration: "30 min"),

        // STRAIGHT HAIR
        HairRoutineStep(order: 1, name: "Root Lift Brush", description: "Brush away from scalp for volume.", routineType: .morning, hairType: .straight, duration: "3 min"),
        HairRoutineStep(order: 2, name: "Weightless Serum", description: "Add shine without losing body.", routineType: .morning, hairType: .straight, duration: "1 min"),
        HairRoutineStep(order: 1, name: "Volumizing Wash", description: "Cleans hair without heavy residues.", routineType: .washDay, hairType: .straight, duration: "4 min"),
        HairRoutineStep(order: 2, name: "Detangling Rinse", description: "Use a very light conditioner.", routineType: .washDay, hairType: .straight, duration: "2 min"),
        HairRoutineStep(order: 3, name: "Air Dry", description: "Let hair dry naturally for maximum shine.", routineType: .washDay, hairType: .straight, duration: "30 min"),
        HairRoutineStep(order: 1, name: "Glossing Treatment", description: "Boost shine with a specialized gloss.", routineType: .weekly, hairType: .straight, duration: "10 min"),
        HairRoutineStep(order: 2, name: "Strength Rinse", description: "Rice water or protein rinse for body.", routineType: .weekly, hairType: .straight, duration: "5 min"),

        // DAMAGED HAIR
        HairRoutineStep(order: 1, name: "Protection Spray", description: "Daily shield against environmental stress.", routineType: .morning, hairType: .damaged, duration: "30 sec"),
        HairRoutineStep(order: 2, name: "Oil Seal", description: "Tiny drop of oil on split ends.", routineType: .morning, hairType: .damaged, duration: "1 min"),
        HairRoutineStep(order: 1, name: "Bond Building Wash", description: "Specialized shampoo for fragile hair.", routineType: .washDay, hairType: .damaged, duration: "5 min"),
        HairRoutineStep(order: 2, name: "Elasticity Repair", description: "Focus on strengthening the mid-lengths.", routineType: .washDay, hairType: .damaged, duration: "5 min"),
        HairRoutineStep(order: 3, name: "Towel Wrap", description: "Very gentle wrap, no rubbing.", routineType: .washDay, hairType: .damaged, duration: "5 min"),
        HairRoutineStep(order: 1, name: "Overnight Repair Patch", description: "Intense treatment applied while sleeping.", routineType: .weekly, hairType: .damaged, duration: "8 hours"),
        HairRoutineStep(order: 2, name: "Bond Multiplier Mask", description: "Professional grade structural repair.", routineType: .weekly, hairType: .damaged, duration: "20 min"),
    ]
    
    // MARK: - Helpers
    static func routineFor(skinType: SkinType, timeOfDay: TimeOfDay) -> [RoutineStep] {
        routineSteps
            .filter { $0.skinType == skinType && $0.timeOfDay == timeOfDay }
            .sorted { $0.order < $1.order }
    }
    
    static func productsFor(skinType: SkinType, safe: Bool) -> [Product] {
        products.filter { $0.skinType == skinType && $0.isSafe == safe }
    }
    
    static func dietItemsFor(skinType: SkinType, category: DietCategory? = nil) -> [DietItem] {
        var items = dietItems
        if let category = category {
            items = items.filter { $0.category == category }
        }
        return items
    }
    
    static func randomTip() -> DailyTip {
        dailyTips.randomElement() ?? dailyTips[0]
    }
}
