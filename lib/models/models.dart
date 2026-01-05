import 'dart:math';

class Slot {
  final String time;
  final bool booked;
  final bool isHappyHour;

  Slot({
    required this.time,
    required this.booked,
    required this.isHappyHour,
  });
}

class Turf {
  final int id;
  final String name;
  final String area;
  final String distance;
  final double rating;
  final String image;
  final List<String> sports;
  final int price;
  final int offerPrice;
  final bool isOffer;
  final String contact;
  final String manager;
  final double lat;
  final double lng;
  final List<Slot> slots;

  Turf({
    required this.id,
    required this.name,
    required this.area,
    required this.distance,
    required this.rating,
    required this.image,
    required this.sports,
    required this.price,
    required this.offerPrice,
    required this.isOffer,
    required this.contact,
    required this.manager,
    required this.lat,
    required this.lng,
    required this.slots,
  });
}

class Tournament {
  final int id;
  final String name;
  final String turf;
  final String date;
  final int entryFee;
  final int prize;
  final String image;

  Tournament({
    required this.id,
    required this.name,
    required this.turf,
    required this.date,
    required this.entryFee,
    required this.prize,
    required this.image,
  });
}

class Category {
  final String id;
  final String name;

  Category({required this.id, required this.name});
}

class Booking {
  final int id;
  final Turf turf;
  final String date;
  final String time;
  final String status;

  Booking({
    required this.id,
    required this.turf,
    required this.date,
    required this.time,
    required this.status,
  });
}
