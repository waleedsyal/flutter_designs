class Bus {
  final int id;
  final String operatorName;
  final String busType;
  final String from;
  final String to;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final double price;
  final double rating;
  final int totalSeats;

  const Bus({
    required this.id,
    required this.operatorName,
    required this.busType,
    required this.from,
    required this.to,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.price,
    required this.rating,
    this.totalSeats = 36,
  });
}
