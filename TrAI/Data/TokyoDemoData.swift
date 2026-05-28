import CoreLocation
import Foundation

enum TokyoDemoData {
    static let defaultTrip = classicTokyoTrip

    static var allTripsByVariant: [TripVariant: Trip] {
        [
            .classicTokyo: classicTokyoTrip,
            .animeGaming: animeGamingTrip,
            .budgetFriendly: budgetFriendlyTrip,
            .foodFocused: foodFocusedTrip,
            .relaxed: relaxedTrip,
            .nightViews: nightViewsTrip
        ]
    }

    static var classicTokyoTrip: Trip {
        Trip(
            destination: "Tokyo, Japan",
            title: "Classic Tokyo",
            subtitle: "Three days of culture, food, shopping, and skyline views.",
            days: [
                TripDay(
                    dayNumber: 1,
                    title: "Classic Tokyo Icons",
                    shortDescription: "Start with Shibuya energy, peaceful Meiji Shrine, Harajuku style, and Tokyo Tower at sunset.",
                    places: [
                        shibuyaCrossing(time: "09:30"),
                        meijiShrine(time: "10:45"),
                        takeshitaStreet(time: "12:15"),
                        omotesando(time: "14:00"),
                        tokyoTower(time: "17:30"),
                        roppongiHills(time: "19:00")
                    ],
                    estimatedBudget: "JPY 13,000",
                    estimatedWalkingTime: "95 min",
                    routeColor: .cyan
                ),
                TripDay(
                    dayNumber: 2,
                    title: "Culture and Food",
                    shortDescription: "Explore old Tokyo in Asakusa, street snacks, parks, electronics, and a polished Ginza evening.",
                    places: [
                        sensoJi(time: "09:30"),
                        nakamiseStreet(time: "10:45"),
                        uenoPark(time: "13:00"),
                        akihabara(time: "15:30"),
                        ginza(time: "18:00")
                    ],
                    estimatedBudget: "JPY 11,500",
                    estimatedWalkingTime: "80 min",
                    routeColor: .purple
                ),
                TripDay(
                    dayNumber: 3,
                    title: "Modern Tokyo",
                    shortDescription: "Mix seafood, immersive digital art, waterfront views, and a bright Shinjuku finale.",
                    places: [
                        tsukijiOuterMarket(time: "09:00"),
                        teamLabPlanets(time: "11:30"),
                        odaiba(time: "14:00"),
                        rainbowBridgeView(time: "16:30"),
                        shinjuku(time: "19:00")
                    ],
                    estimatedBudget: "JPY 15,000",
                    estimatedWalkingTime: "75 min",
                    routeColor: .blue
                )
            ],
            totalBudget: "JPY 39,500",
            variant: .classicTokyo,
            generatedSummary: "A balanced 3-day Tokyo route with famous landmarks, food streets, culture, shopping, and evening viewpoints."
        )
    }

    static var animeGamingTrip: Trip {
        Trip(
            destination: "Tokyo, Japan",
            title: "Anime & Gaming Tokyo",
            subtitle: "A Tokyo route rebuilt around anime stores, gaming arcades, manga culture, and pop districts.",
            days: [
                TripDay(
                    dayNumber: 1,
                    title: "Akihabara Deep Dive",
                    shortDescription: "Spend the day around electric town, arcades, anime shops, and collectible stores.",
                    places: [
                        akihabara(time: "10:00"),
                        kandaMyojin(time: "12:00"),
                        uenoPark(time: "14:00"),
                        ginza(time: "17:00")
                    ],
                    estimatedBudget: "JPY 12,000",
                    estimatedWalkingTime: "65 min",
                    routeColor: .pink
                ),
                TripDay(
                    dayNumber: 2,
                    title: "Manga and Pop Culture",
                    shortDescription: "Move from Nakano Broadway to Ikebukuro and finish with Shibuya nightlife.",
                    places: [
                        nakanoBroadway(time: "10:30"),
                        ikebukuro(time: "13:30"),
                        shibuyaCrossing(time: "17:30"),
                        shibuyaSky(time: "19:00")
                    ],
                    estimatedBudget: "JPY 14,500",
                    estimatedWalkingTime: "70 min",
                    routeColor: .purple
                )
            ],
            totalBudget: "JPY 26,500",
            variant: .animeGaming,
            generatedSummary: "The itinerary now focuses on anime, gaming, manga shopping, and bright pop-culture districts."
        )
    }

    static var budgetFriendlyTrip: Trip {
        Trip(
            destination: "Tokyo, Japan",
            title: "Budget-Friendly Tokyo",
            subtitle: "A cheaper route with parks, temples, markets, and free neighborhood walks.",
            days: [
                TripDay(
                    dayNumber: 1,
                    title: "Free Classics",
                    shortDescription: "Use free landmarks and walkable districts instead of expensive observation decks.",
                    places: [
                        meijiShrine(time: "09:30"),
                        yoyogiPark(time: "11:00"),
                        takeshitaStreet(time: "13:00"),
                        shibuyaCrossing(time: "16:00")
                    ],
                    estimatedBudget: "JPY 5,500",
                    estimatedWalkingTime: "70 min",
                    routeColor: .cyan
                ),
                TripDay(
                    dayNumber: 2,
                    title: "Markets and Old Tokyo",
                    shortDescription: "Focus on Asakusa, Ueno, and affordable street food areas.",
                    places: [
                        sensoJi(time: "09:30"),
                        nakamiseStreet(time: "10:30"),
                        uenoPark(time: "13:00"),
                        ameyokoMarket(time: "15:30")
                    ],
                    estimatedBudget: "JPY 6,000",
                    estimatedWalkingTime: "60 min",
                    routeColor: .orange
                )
            ],
            totalBudget: "JPY 11,500",
            variant: .budgetFriendly,
            generatedSummary: "The route now avoids expensive tickets and uses free sights, markets, parks, and street food."
        )
    }

    static var foodFocusedTrip: Trip {
        Trip(
            destination: "Tokyo, Japan",
            title: "Food-Focused Tokyo",
            subtitle: "A route rebuilt around markets, snacks, ramen, sushi, and local food areas.",
            days: [
                TripDay(
                    dayNumber: 1,
                    title: "Markets and Local Snacks",
                    shortDescription: "Start with seafood, then move through old Tokyo snacks and a busy market street.",
                    places: [
                        tsukijiOuterMarket(time: "09:00"),
                        sensoJi(time: "12:00"),
                        nakamiseStreet(time: "13:00"),
                        ameyokoMarket(time: "16:00")
                    ],
                    estimatedBudget: "JPY 12,500",
                    estimatedWalkingTime: "70 min",
                    routeColor: .orange
                ),
                TripDay(
                    dayNumber: 2,
                    title: "Ramen and City Nights",
                    shortDescription: "Add ramen, sweets, and evening districts with lots of casual food options.",
                    places: [
                        tokyoRamenStreet(time: "11:30"),
                        harajukuCrepes(time: "14:00"),
                        shinjuku(time: "18:00"),
                        omoideYokocho(time: "19:30")
                    ],
                    estimatedBudget: "JPY 13,000",
                    estimatedWalkingTime: "65 min",
                    routeColor: .pink
                )
            ],
            totalBudget: "JPY 25,500",
            variant: .foodFocused,
            generatedSummary: "The itinerary now highlights seafood, ramen, street snacks, sweets, and casual night food."
        )
    }

    static var relaxedTrip: Trip {
        Trip(
            destination: "Tokyo, Japan",
            title: "Relaxed Tokyo",
            subtitle: "A slower route with fewer stops, grouped by area to reduce walking and transfers.",
            days: [
                TripDay(
                    dayNumber: 1,
                    title: "Shibuya and Harajuku",
                    shortDescription: "Keep the day compact with nearby places and more time to rest.",
                    places: [
                        meijiShrine(time: "10:30"),
                        yoyogiPark(time: "12:00"),
                        takeshitaStreet(time: "14:30"),
                        shibuyaCrossing(time: "17:30")
                    ],
                    estimatedBudget: "JPY 8,500",
                    estimatedWalkingTime: "45 min",
                    routeColor: .cyan
                ),
                TripDay(
                    dayNumber: 2,
                    title: "Asakusa at an Easy Pace",
                    shortDescription: "A focused old-Tokyo day with fewer stops and longer breaks.",
                    places: [
                        sensoJi(time: "10:30"),
                        nakamiseStreet(time: "12:00"),
                        uenoPark(time: "15:00")
                    ],
                    estimatedBudget: "JPY 7,500",
                    estimatedWalkingTime: "40 min",
                    routeColor: .purple
                )
            ],
            totalBudget: "JPY 16,000",
            variant: .relaxed,
            generatedSummary: "The updated route has fewer stops per day, shorter walking time, and more relaxed pacing."
        )
    }

    static var nightViewsTrip: Trip {
        Trip(
            destination: "Tokyo, Japan",
            title: "Tokyo Night Views",
            subtitle: "A skyline-focused route with towers, rooftops, waterfront views, and neon streets.",
            days: [
                TripDay(
                    dayNumber: 1,
                    title: "Skyline Highlights",
                    shortDescription: "Build toward sunset with Tokyo Tower, Roppongi, and Shibuya Sky.",
                    places: [
                        omotesando(time: "13:00"),
                        tokyoTower(time: "16:30"),
                        roppongiHills(time: "18:00"),
                        shibuyaSky(time: "20:00")
                    ],
                    estimatedBudget: "JPY 16,500",
                    estimatedWalkingTime: "60 min",
                    routeColor: .purple
                ),
                TripDay(
                    dayNumber: 2,
                    title: "Waterfront and Neon",
                    shortDescription: "Combine Odaiba waterfront views with a bright Shinjuku evening.",
                    places: [
                        teamLabPlanets(time: "14:00"),
                        odaiba(time: "16:30"),
                        rainbowBridgeView(time: "18:30"),
                        shinjuku(time: "20:30")
                    ],
                    estimatedBudget: "JPY 17,000",
                    estimatedWalkingTime: "65 min",
                    routeColor: .blue
                )
            ],
            totalBudget: "JPY 33,500",
            variant: .nightViews,
            generatedSummary: "The route now focuses on sunset timing, skyline viewpoints, waterfront views, and neon districts."
        )
    }
}

private extension TokyoDemoData {
    static func shibuyaCrossing(time: String) -> Place {
        place(
            "Shibuya Crossing",
            .landmark,
            lat: 35.6595,
            lon: 139.7005,
            time: time,
            duration: "45 min",
            cost: "Free",
            icon: "figure.walk",
            tags: ["Iconic", "Photos", "City energy"],
            description: "The famous scramble crossing that shows Tokyo at its busiest and most cinematic.",
            reason: "It is a strong opening stop for a first Tokyo route and works perfectly for presentation visuals."
        )
    }

    static func meijiShrine(time: String) -> Place {
        place(
            "Meiji Shrine",
            .culture,
            lat: 35.6764,
            lon: 139.6993,
            time: time,
            duration: "70 min",
            cost: "Free",
            icon: "building.columns",
            tags: ["Culture", "Quiet", "History"],
            description: "A peaceful shrine surrounded by a large forest next to Harajuku.",
            reason: "It balances the busy city stops with a calm cultural experience."
        )
    }

    static func takeshitaStreet(time: String) -> Place {
        place(
            "Takeshita Street",
            .shopping,
            lat: 35.6717,
            lon: 139.7030,
            time: time,
            duration: "60 min",
            cost: "JPY 2,000",
            icon: "bag",
            tags: ["Fashion", "Snacks", "Youth culture"],
            description: "A colorful Harajuku street known for fashion, sweets, and pop culture.",
            reason: "It matches interests like shopping, food, and photo spots."
        )
    }

    static func omotesando(time: String) -> Place {
        place(
            "Omotesando",
            .shopping,
            lat: 35.6652,
            lon: 139.7124,
            time: time,
            duration: "60 min",
            cost: "JPY 1,500",
            icon: "sparkles",
            tags: ["Design", "Shopping", "Cafes"],
            description: "A stylish avenue with architecture, cafes, and design-focused stores.",
            reason: "It adds a modern design contrast after Harajuku."
        )
    }

    static func tokyoTower(time: String) -> Place {
        place(
            "Tokyo Tower",
            .nightView,
            lat: 35.6586,
            lon: 139.7454,
            time: time,
            duration: "75 min",
            cost: "JPY 1,500",
            icon: "tower",
            tags: ["View", "Landmark", "Sunset"],
            description: "A classic Tokyo landmark with warm lights and skyline views.",
            reason: "It creates a memorable evening moment and a clear route highlight."
        )
    }

    static func roppongiHills(time: String) -> Place {
        place(
            "Roppongi Hills",
            .nightView,
            lat: 35.6605,
            lon: 139.7292,
            time: time,
            duration: "90 min",
            cost: "JPY 2,500",
            icon: "binoculars",
            tags: ["Skyline", "Night view", "City lights"],
            description: "A modern complex with restaurants, art, and one of Tokyo's best viewpoints.",
            reason: "It finishes the day with a polished skyline view."
        )
    }

    static func sensoJi(time: String) -> Place {
        place(
            "Senso-ji Temple",
            .culture,
            lat: 35.7148,
            lon: 139.7967,
            time: time,
            duration: "75 min",
            cost: "Free",
            icon: "building.columns",
            tags: ["Temple", "Old Tokyo", "Culture"],
            description: "Tokyo's oldest temple and one of the most recognizable places in Asakusa.",
            reason: "It gives the itinerary a strong cultural anchor."
        )
    }

    static func nakamiseStreet(time: String) -> Place {
        place(
            "Nakamise Street",
            .food,
            lat: 35.7119,
            lon: 139.7964,
            time: time,
            duration: "50 min",
            cost: "JPY 1,500",
            icon: "fork.knife",
            tags: ["Street food", "Souvenirs", "Asakusa"],
            description: "A traditional shopping street with snacks and souvenirs leading to Senso-ji.",
            reason: "It naturally adds food and souvenir stops right after the temple."
        )
    }

    static func uenoPark(time: String) -> Place {
        place(
            "Ueno Park",
            .nature,
            lat: 35.7156,
            lon: 139.7745,
            time: time,
            duration: "80 min",
            cost: "Free",
            icon: "leaf",
            tags: ["Park", "Museums", "Relax"],
            description: "A large park with museums, ponds, open space, and seasonal scenery.",
            reason: "It adds a slower green break between busy neighborhoods."
        )
    }

    static func akihabara(time: String) -> Place {
        place(
            "Akihabara",
            .anime,
            lat: 35.6984,
            lon: 139.7730,
            time: time,
            duration: "120 min",
            cost: "JPY 4,000",
            icon: "gamecontroller",
            tags: ["Anime", "Gaming", "Electronics"],
            description: "Tokyo's electric town, famous for anime shops, arcades, and electronics.",
            reason: "It makes the route feel customizable for anime and gaming interests."
        )
    }

    static func ginza(time: String) -> Place {
        place(
            "Ginza",
            .shopping,
            lat: 35.6717,
            lon: 139.7650,
            time: time,
            duration: "90 min",
            cost: "JPY 2,500",
            icon: "bag",
            tags: ["Shopping", "Architecture", "Dinner"],
            description: "An elegant shopping and dining district with wide streets and premium stores.",
            reason: "It gives the day a clean evening finish after older Tokyo neighborhoods."
        )
    }

    static func tsukijiOuterMarket(time: String) -> Place {
        place(
            "Tsukiji Outer Market",
            .food,
            lat: 35.6655,
            lon: 139.7707,
            time: time,
            duration: "90 min",
            cost: "JPY 3,500",
            icon: "fish",
            tags: ["Seafood", "Breakfast", "Market"],
            description: "A busy food market known for sushi, seafood bowls, and small vendors.",
            reason: "It creates a strong food-focused start to the day."
        )
    }

    static func teamLabPlanets(time: String) -> Place {
        place(
            "teamLab Planets",
            .experience,
            lat: 35.6491,
            lon: 139.7898,
            time: time,
            duration: "100 min",
            cost: "JPY 3,800",
            icon: "camera.filters",
            tags: ["Digital art", "Immersive", "Photos"],
            description: "An immersive digital art museum with rooms designed for movement, light, and reflection.",
            reason: "It adds a futuristic experience that looks impressive in a demo itinerary."
        )
    }

    static func odaiba(time: String) -> Place {
        place(
            "Odaiba",
            .experience,
            lat: 35.6267,
            lon: 139.7768,
            time: time,
            duration: "100 min",
            cost: "JPY 2,000",
            icon: "water.waves",
            tags: ["Waterfront", "Modern", "Shopping"],
            description: "A modern waterfront area with malls, open spaces, and bay views.",
            reason: "It adds variety with a slower waterfront atmosphere."
        )
    }

    static func rainbowBridgeView(time: String) -> Place {
        place(
            "Rainbow Bridge View",
            .nightView,
            lat: 35.6350,
            lon: 139.7630,
            time: time,
            duration: "45 min",
            cost: "Free",
            icon: "camera",
            tags: ["View", "Waterfront", "Photos"],
            description: "A scenic viewpoint toward Rainbow Bridge and the Tokyo skyline.",
            reason: "It gives the map route a beautiful visual ending near the bay."
        )
    }

    static func shinjuku(time: String) -> Place {
        place(
            "Shinjuku",
            .nightView,
            lat: 35.6938,
            lon: 139.7034,
            time: time,
            duration: "120 min",
            cost: "JPY 3,500",
            icon: "moon.stars",
            tags: ["Neon", "Dinner", "Nightlife"],
            description: "A bright evening district with restaurants, neon streets, and city energy.",
            reason: "It is a strong final-night stop for the presentation story."
        )
    }

    static func kandaMyojin(time: String) -> Place {
        place(
            "Kanda Myojin Shrine",
            .culture,
            lat: 35.7021,
            lon: 139.7679,
            time: time,
            duration: "45 min",
            cost: "Free",
            icon: "building.columns",
            tags: ["Shrine", "Anime nearby", "Culture"],
            description: "A historic shrine close to Akihabara that often appears in pop culture routes.",
            reason: "It connects the anime route with a real cultural stop."
        )
    }

    static func nakanoBroadway(time: String) -> Place {
        place(
            "Nakano Broadway",
            .anime,
            lat: 35.7090,
            lon: 139.6657,
            time: time,
            duration: "110 min",
            cost: "JPY 3,500",
            icon: "gamecontroller",
            tags: ["Manga", "Collectibles", "Retro"],
            description: "A shopping complex famous for manga, figures, vintage toys, and collectibles.",
            reason: "It makes the anime scenario clearly different from the classic route."
        )
    }

    static func ikebukuro(time: String) -> Place {
        place(
            "Ikebukuro Sunshine City",
            .anime,
            lat: 35.7295,
            lon: 139.7199,
            time: time,
            duration: "120 min",
            cost: "JPY 4,000",
            icon: "sparkles.tv",
            tags: ["Anime", "Shopping", "Indoor"],
            description: "A large entertainment and shopping area with anime stores and themed attractions.",
            reason: "It adds another pop-culture district without repeating Akihabara."
        )
    }

    static func shibuyaSky(time: String) -> Place {
        place(
            "Shibuya Sky",
            .nightView,
            lat: 35.6585,
            lon: 139.7020,
            time: time,
            duration: "75 min",
            cost: "JPY 2,500",
            icon: "binoculars",
            tags: ["Skyline", "Sunset", "Photos"],
            description: "A rooftop observation deck above Shibuya with wide city views.",
            reason: "It is perfect when the user asks for more night views."
        )
    }

    static func yoyogiPark(time: String) -> Place {
        place(
            "Yoyogi Park",
            .nature,
            lat: 35.6717,
            lon: 139.6949,
            time: time,
            duration: "70 min",
            cost: "Free",
            icon: "tree",
            tags: ["Park", "Relaxed", "Free"],
            description: "A spacious park near Harajuku, useful for a slower and cheaper route.",
            reason: "It reduces cost and gives the route more breathing room."
        )
    }

    static func ameyokoMarket(time: String) -> Place {
        place(
            "Ameyoko Market",
            .food,
            lat: 35.7099,
            lon: 139.7747,
            time: time,
            duration: "70 min",
            cost: "JPY 2,000",
            icon: "cart",
            tags: ["Market", "Street food", "Budget"],
            description: "A lively market street near Ueno with snacks, small shops, and casual food.",
            reason: "It supports both cheaper and food-focused route changes."
        )
    }

    static func tokyoRamenStreet(time: String) -> Place {
        place(
            "Tokyo Ramen Street",
            .food,
            lat: 35.6812,
            lon: 139.7671,
            time: time,
            duration: "70 min",
            cost: "JPY 2,000",
            icon: "takeoutbag.and.cup.and.straw",
            tags: ["Ramen", "Lunch", "Station"],
            description: "A collection of ramen shops inside Tokyo Station.",
            reason: "It makes the food scenario easy to explain and recognizable."
        )
    }

    static func harajukuCrepes(time: String) -> Place {
        place(
            "Harajuku Crepes",
            .food,
            lat: 35.6715,
            lon: 139.7033,
            time: time,
            duration: "40 min",
            cost: "JPY 1,000",
            icon: "birthday.cake",
            tags: ["Dessert", "Harajuku", "Snack"],
            description: "A quick dessert stop for one of Harajuku's most famous street snacks.",
            reason: "It adds a light food stop that looks fun in the route cards."
        )
    }

    static func omoideYokocho(time: String) -> Place {
        place(
            "Omoide Yokocho",
            .food,
            lat: 35.6935,
            lon: 139.6996,
            time: time,
            duration: "80 min",
            cost: "JPY 4,000",
            icon: "fork.knife.circle",
            tags: ["Dinner", "Local food", "Night"],
            description: "A narrow Shinjuku alley area with small casual restaurants and evening atmosphere.",
            reason: "It gives the food route a memorable final dinner scene."
        )
    }

    static func place(
        _ name: String,
        _ category: PlaceCategory,
        lat: CLLocationDegrees,
        lon: CLLocationDegrees,
        time: String,
        duration: String,
        cost: String,
        icon: String,
        tags: [String],
        description: String,
        reason: String
    ) -> Place {
        Place(
            name: name,
            category: category,
            description: description,
            coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon),
            arrivalTime: time,
            duration: duration,
            estimatedCost: cost,
            systemImageName: icon,
            tags: tags,
            reasonToVisit: reason,
            mapsSearchQuery: "\(name), Tokyo, Japan"
        )
    }
}
