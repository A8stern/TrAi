import SwiftUI

struct TripView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel: TripViewModel
    @State private var detailsPlace: Place?

    init(trip: Trip) {
        _viewModel = StateObject(wrappedValue: TripViewModel(trip: trip))
    }

    var body: some View {
        ZStack {
            background

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        TripMapView(
                            day: viewModel.selectedDay,
                            selectedPlaceID: viewModel.selectedPlaceID
                        ) { place in
                            withAnimation(.snappy) {
                                viewModel.selectPlace(place)
                            }
                        }

                        TripSummaryView(
                            trip: viewModel.trip,
                            day: viewModel.selectedDay,
                            stopsText: viewModel.totalStopsText
                        )

                        DaySelectorView(
                            days: viewModel.trip.days,
                            selectedDayIndex: viewModel.selectedDayIndex
                        ) { index in
                            withAnimation(.snappy) {
                                viewModel.selectDay(at: index)
                            }
                        }

                        placesSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 110)
                }
            }

            VStack {
                Spacer()
                chatButton
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 18)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .onChange(of: router.currentTrip) { _, newTrip in
            guard let newTrip, newTrip.id != viewModel.trip.id else { return }
            withAnimation(.snappy) {
                viewModel.updateTrip(newTrip)
            }
        }
        .sheet(item: $detailsPlace) { place in
            PlaceDetailsView(
                place: place,
                routeColor: viewModel.selectedDay.routeColor
            ) {
                withAnimation(.snappy) {
                    viewModel.selectPlace(place)
                }
            }
        }
    }

    private var background: some View {
        AirPageBackground()
    }

    private var header: some View {
        HStack(spacing: 14) {
            Button {
                router.reset()
            } label: {
                Image(systemName: "house")
                    .font(.headline)
                    .frame(width: 42, height: 42)
                    .foregroundStyle(AirTheme.Colors.midnightInk)
                    .background(AirTheme.Colors.cloudCanvas, in: Circle())
                    .overlay(Circle().stroke(AirTheme.Colors.border, lineWidth: 1))
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 3) {
                Text(viewModel.trip.title)
                    .font(.title2.bold())
                    .foregroundStyle(AirTheme.Colors.midnightInk)

                Text(viewModel.trip.destination)
                    .font(.subheadline)
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.58))
            }

            Spacer()

            Text(viewModel.trip.variant.displayName)
                .font(.caption.weight(.bold))
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .foregroundStyle(AirTheme.Colors.midnightInk)
                .background(AirTheme.Colors.cloudCanvas, in: Capsule())
                .overlay(Capsule().stroke(AirTheme.Colors.border, lineWidth: 1))
        }
        .padding(.horizontal, 20)
        .padding(.top, 18)
        .padding(.bottom, 14)
    }

    private var placesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Places for day \(viewModel.selectedDay.dayNumber)")
                    .font(.headline)
                    .foregroundStyle(AirTheme.Colors.midnightInk)

                Spacer()

                Text(viewModel.selectedDay.estimatedWalkingTime)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.62))
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(Array(viewModel.selectedDay.places.enumerated()), id: \.element.id) { index, place in
                        PlaceCardView(
                            place: place,
                            index: index + 1,
                            isSelected: viewModel.selectedPlaceID == place.id,
                            routeColor: viewModel.selectedDay.routeColor
                        ) {
                            withAnimation(.snappy) {
                                viewModel.selectPlace(place)
                            }
                            detailsPlace = place
                        }
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }

    private var chatButton: some View {
        Button {
            router.showChat()
        } label: {
            AirOutlinedButtonLabel(title: "Refine in chat", systemImage: "message")
                .background(AirTheme.Colors.cloudCanvas, in: RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

private struct TripSummaryView: View {
    let trip: Trip
    let day: TripDay
    let stopsText: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text(day.title)
                    .font(.title3.bold())
                    .foregroundStyle(AirTheme.Colors.midnightInk)

                Text(day.shortDescription)
                    .font(.subheadline)
                    .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.64))
                    .lineSpacing(3)
            }

            HStack(spacing: 10) {
                SummaryPill(iconName: "mappin.and.ellipse", title: stopsText)
                SummaryPill(iconName: "wallet.pass", title: day.estimatedBudget)
                SummaryPill(iconName: "figure.walk", title: day.estimatedWalkingTime)
            }

            Text(trip.generatedSummary)
                .font(.footnote)
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.54))
                .lineSpacing(3)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .airCard(padding: 18)
    }
}

private struct DaySelectorView: View {
    let days: [TripDay]
    let selectedDayIndex: Int
    let onSelectDay: (Int) -> Void

    var body: some View {
        HStack(spacing: 10) {
            ForEach(Array(days.enumerated()), id: \.element.id) { index, day in
                Button {
                    onSelectDay(index)
                } label: {
                    VStack(spacing: 4) {
                        Text("Day \(day.dayNumber)")
                            .font(.headline)
                        Text("\(day.places.count) stops")
                            .font(.caption)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .foregroundStyle(selectedDayIndex == index ? AirTheme.Colors.midnightInk : AirTheme.Colors.midnightInk.opacity(0.58))
                    .background(
                        selectedDayIndex == index ? AirTheme.Colors.cloudCanvas : AirTheme.Colors.vaporGray,
                        in: RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: AirTheme.Radius.button, style: .continuous)
                            .stroke(selectedDayIndex == index ? AirTheme.Colors.vividAzure : AirTheme.Colors.border, lineWidth: selectedDayIndex == index ? 1.5 : 1)
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct PlaceCardView: View {
    let place: Place
    let index: Int
    let isSelected: Bool
    let routeColor: RouteColor
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 13) {
                HStack {
                    Text("\(index)")
                        .font(.caption.bold())
                        .frame(width: 28, height: 28)
                        .foregroundStyle(.white)
                        .background(AirTheme.Colors.skyBlue, in: Circle())

                    Spacer()

                    Image(systemName: place.systemImageName)
                        .font(.headline)
                        .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.72))
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text(place.arrivalTime)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(AirTheme.Colors.vividAzure)

                    Text(place.name)
                        .font(.headline)
                        .foregroundStyle(AirTheme.Colors.midnightInk)
                        .lineLimit(2)

                    Text(place.description)
                        .font(.caption)
                        .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.60))
                        .lineLimit(3)
                }

                HStack {
                    Label(place.estimatedCost, systemImage: "wallet.pass")
                    Spacer()
                    Text(place.duration)
                }
                .font(.caption2.weight(.semibold))
                .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.55))
            }
            .frame(width: 230, height: 220, alignment: .topLeading)
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(isSelected ? AirTheme.Colors.cloudCanvas : AirTheme.Colors.vaporGray)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AirTheme.Radius.card, style: .continuous)
                    .stroke(isSelected ? AirTheme.Colors.vividAzure : AirTheme.Colors.border, lineWidth: isSelected ? 1.5 : 1)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct SummaryPill: View {
    let iconName: String
    let title: String

    var body: some View {
        Label(title, systemImage: iconName)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .foregroundStyle(AirTheme.Colors.midnightInk.opacity(0.86))
            .background(AirTheme.Colors.cloudCanvas, in: Capsule())
    }
}

#Preview {
    TripView(trip: TokyoDemoData.defaultTrip)
        .environmentObject(AppRouter())
}
