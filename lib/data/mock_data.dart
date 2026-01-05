import '../models/models.dart';

List<Slot> generateSlots() {
  final List<Slot> slots = [];
  final random = Random();
  for (int i = 7; i <= 22; i++) {
    String getFormattedTime(int h) {
      final period = (h < 12 || h == 24) ? "AM" : "PM";
      int displayHour = h % 12;
      if (displayHour == 0) displayHour = 12;
      return "$displayHour $period";
    }

    final startTime = getFormattedTime(i);
    final endTime = getFormattedTime(i + 1);
    final time = "$startTime - $endTime";

    final isHappyHour = i >= 13 && i < 16;
    slots.add(Slot(time: time, booked: random.nextDouble() < 0.1, isHappyHour: isHappyHour));
  }
  return slots;
}

final List<Turf> mockTurfs = [
  Turf(
    id: 1,
    name: "Elite Sports Arena",
    area: "Anna Nagar",
    distance: "1.2 km",
    rating: 4.8,
    image: "https://images.unsplash.com/photo-1543884841-76a020146747?q=80&w=1000&auto=format&fit=crop",
    sports: ["Cricket", "Football"],
    price: 1200,
    offerPrice: 960,
    isOffer: true,
    contact: "+91 98765 43210",
    manager: "Kumar",
    lat: 9.9252,
    lng: 78.1198,
    slots: generateSlots(),
  ),
  // ... more turfs can be added here mirroring data.js
];

final List<Category> mockCategories = [
  Category(id: 'all', name: 'All'),
  Category(id: 'cricket', name: 'Cricket'),
  Category(id: 'football', name: 'Football'),
  Category(id: 'badminton', name: 'Badminton'),
];
