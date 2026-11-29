import 'dart:math';

import 'package:flutter/material.dart';

import '../constants/enums.dart';
import '../models/models.dart';

class BusProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool _isBooking = false;
  DateTime _selectedDate = DateTime.now();
  List<Bus> _buses = [];
  final Map<int, List<BusSeat>> _seatsByBus = {};
  int? _selectedSeatBusId;
  String? _selectedSeatNumber;
  SeatGender _selectedGender = SeatGender.male;

  static const List<Bus> _catalog = [
    Bus(
      id: 1,
      operatorName: 'Silver Line Express',
      busType: 'AC Sleeper (2+1)',
      from: 'New York',
      to: 'Boston',
      departureTime: '08:00 AM',
      arrivalTime: '02:30 PM',
      duration: '6h 30m',
      price: 45,
      rating: 4.6,
      totalSeats: 36,
    ),
    Bus(
      id: 2,
      operatorName: 'Golden Coach Travels',
      busType: 'Non-AC Seater (2+2)',
      from: 'New York',
      to: 'Boston',
      departureTime: '09:30 AM',
      arrivalTime: '04:15 PM',
      duration: '6h 45m',
      price: 28,
      rating: 4.1,
      totalSeats: 40,
    ),
    Bus(
      id: 3,
      operatorName: 'Metro Link Express',
      busType: 'AC Seater (2+2)',
      from: 'New York',
      to: 'Boston',
      departureTime: '11:00 AM',
      arrivalTime: '05:20 PM',
      duration: '6h 20m',
      price: 35,
      rating: 4.4,
      totalSeats: 40,
    ),
    Bus(
      id: 4,
      operatorName: 'Comfort Cruiser Lines',
      busType: 'AC Sleeper (2+1)',
      from: 'New York',
      to: 'Boston',
      departureTime: '09:45 PM',
      arrivalTime: '04:30 AM',
      duration: '6h 45m',
      price: 52,
      rating: 4.8,
      totalSeats: 30,
    ),
  ];

  bool get isLoading => _isLoading;

  bool get isBooking => _isBooking;

  DateTime get selectedDate => _selectedDate;

  List<Bus> get buses => _buses;

  SeatGender get selectedGender => _selectedGender;

  Future<void> fetchBuses(DateTime date) async {
    _isLoading = true;
    _selectedDate = date;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 700));
    _buses = _catalog;
    _isLoading = false;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    if (_isSameDay(date, _selectedDate)) return;
    fetchBuses(date);
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<BusSeat> seatsFor(Bus bus) =>
      _seatsByBus.putIfAbsent(bus.id, () => _generateSeats(bus));

  List<BusSeat> _generateSeats(Bus bus) {
    final random = Random(bus.id * 17 + _selectedDate.day);
    const columns = ['A', 'B', 'C', 'D'];
    return List.generate(bus.totalSeats, (index) {
      final row = (index ~/ 4) + 1;
      final column = columns[index % 4];
      final isBooked = random.nextDouble() < 0.35;
      return BusSeat(
        seatNumber: '$row$column',
        status: isBooked ? SeatStatus.booked : SeatStatus.available,
        gender:
            isBooked
                ? (random.nextBool() ? SeatGender.male : SeatGender.female)
                : null,
      );
    });
  }

  BusSeat? selectedSeat(Bus bus) {
    if (_selectedSeatBusId != bus.id || _selectedSeatNumber == null) {
      return null;
    }
    return seatsFor(
      bus,
    ).firstWhere((s) => s.seatNumber == _selectedSeatNumber);
  }

  void setGender(SeatGender gender) {
    _selectedGender = gender;
    if (_selectedSeatBusId != null && _selectedSeatNumber != null) {
      final seats = _seatsByBus[_selectedSeatBusId]!;
      final index = seats.indexWhere((s) => s.seatNumber == _selectedSeatNumber);
      if (index != -1) {
        seats[index] = BusSeat(
          seatNumber: seats[index].seatNumber,
          status: SeatStatus.selected,
          gender: gender,
        );
      }
    }
    notifyListeners();
  }

  void toggleSeat(Bus bus, BusSeat seat) {
    if (seat.status == SeatStatus.booked) return;
    final seats = seatsFor(bus);
    final index = seats.indexWhere((s) => s.seatNumber == seat.seatNumber);

    if (seats[index].status == SeatStatus.selected) {
      seats[index] = BusSeat(seatNumber: seat.seatNumber);
      _selectedSeatBusId = null;
      _selectedSeatNumber = null;
    } else {
      final previousIndex = seats.indexWhere(
        (s) => s.status == SeatStatus.selected,
      );
      if (previousIndex != -1) {
        seats[previousIndex] = BusSeat(
          seatNumber: seats[previousIndex].seatNumber,
        );
      }
      seats[index] = BusSeat(
        seatNumber: seat.seatNumber,
        status: SeatStatus.selected,
        gender: _selectedGender,
      );
      _selectedSeatBusId = bus.id;
      _selectedSeatNumber = seat.seatNumber;
    }
    notifyListeners();
  }

  Future<void> confirmBooking(Bus bus) async {
    _isBooking = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 900));
    final seats = seatsFor(bus);
    final index = seats.indexWhere((s) => s.seatNumber == _selectedSeatNumber);
    if (index != -1) {
      seats[index] = BusSeat(
        seatNumber: seats[index].seatNumber,
        status: SeatStatus.booked,
        gender: seats[index].gender,
      );
    }
    _selectedSeatBusId = null;
    _selectedSeatNumber = null;
    _isBooking = false;
    notifyListeners();
  }
}
