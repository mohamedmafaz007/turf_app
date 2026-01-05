import 'package:flutter/material.dart';
import '../models/models.dart';
import '../utils/theme.dart';

class BookingScreen extends StatefulWidget {
  final Turf turf;

  const BookingScreen({super.key, required this.turf});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int? _startSlotIdx;
  int? _endSlotIdx;
  List<int> _selectedIndices = [];
  bool _isFullPayment = false;
  bool _paymentStep = false;

  @override
  Widget build(BuildContext context) {
    if (_paymentStep) {
      return _buildPaymentStep();
    }
    return _buildBookingStep();
  }

  Widget _buildBookingStep() {
    final now = DateTime.now();
    final bookingDate = now.hour >= 22 ? now.add(const Duration(days: 1)) : now;
    final isToday = bookingDate.day == now.day;

    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.chevron_left, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                const Text('Booking Step 1', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
              ],
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                border: Border.all(color: AppColors.primary.withOpacity(0.1)),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('BOOKING FOR', style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1)),
                      Text('${bookingDate.day} ${_getMonth(bookingDate.month)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                    ],
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('LIVE NOW', style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: widget.turf.slots.length,
              itemBuilder: (context, index) {
                final slot = widget.turf.slots[index];
                final slotStartHour = index + 7;
                final isCompleted = isToday && slotStartHour < now.hour;
                final isUnavailable = slot.booked || isCompleted;
                final isSelected = _selectedIndices.contains(index);

                return GestureDetector(
                  onTap: isUnavailable ? null : () {
                    setState(() {
                      if (_selectedIndices.contains(index)) {
                        _selectedIndices.remove(index);
                      } else {
                        _selectedIndices.add(index);
                        _selectedIndices.sort();
                      }
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isUnavailable ? Colors.red.withOpacity(0.05) : (isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.bgCard),
                      border: Border.all(color: isSelected ? AppColors.primary : Colors.white.withOpacity(0.05)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(slot.time, style: TextStyle(fontWeight: FontWeight.w800, color: isUnavailable ? AppColors.textGray : Colors.white)),
                        if (isCompleted) const Text('COMPLETED', style: TextStyle(fontSize: 9, color: AppColors.danger, fontWeight: FontWeight.w900)),
                        if (slot.booked && !isCompleted) const Text('BOOKED', style: TextStyle(fontSize: 9, color: AppColors.danger, fontWeight: FontWeight.w900)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            if (_selectedIndices.isNotEmpty)
              ElevatedButton(
                onPressed: () => setState(() => _paymentStep = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Confirm Slots', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentStep() {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => _paymentStep = false),
                  child: const Icon(Icons.chevron_left, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                const Text('Confirm Booking', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
              ],
            ),
            // ... Simplified payment details similar to JS ...
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('PAY & BOOK', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}
