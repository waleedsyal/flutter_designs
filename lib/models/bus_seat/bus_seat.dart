import '../../constants/enums.dart';

class BusSeat {
  final String seatNumber;
  final SeatStatus status;
  final SeatGender? gender;

  const BusSeat({
    required this.seatNumber,
    this.status = SeatStatus.available,
    this.gender,
  });
}
