import 'package:flutter/material.dart';

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Center(
              child: Text(
                'Past Tickets',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            _ticketCard('13 Mar 2026', '6:11 am'),
            _ticketCard('12 Mar 2026', '6:16 am'),
            _ticketCard('11 Mar 2026', '6:13 am'),
            _ticketCard('10 Mar 2026', '6:13 am'),
            _ticketCard('9 Mar 2026', '6:12 am'),
          ],
        ),
      ),
    );
  }

  Widget _ticketCard(String date, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          /// BUS ICON PLACEHOLDER
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xffF0F0F0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.directions_bus,
              size: 36,
              color: Color(0xffAAAAAA),
            ),
          ),

          const SizedBox(width: 12),

          /// ROUTE INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Wimco Nagar Depot',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                const Text(
                  '↘ High Court',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 12),
                Text(
                  '$date  •  $time',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          /// PRICE + STATUS
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹ 24',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Expired',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
