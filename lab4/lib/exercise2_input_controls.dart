import 'package:flutter/material.dart';

/// Exercise 2: Slider, Switch, RadioListTile, Date/Time pickers.
class Exercise2InputControlsPage extends StatefulWidget {
  const Exercise2InputControlsPage({super.key});

  @override
  State<Exercise2InputControlsPage> createState() =>
      _Exercise2InputControlsPageState();
}

class _Exercise2InputControlsPageState extends State<Exercise2InputControlsPage> {
  double _quantity = 2;
  bool _notificationsOn = true;
  String _deliveryOption = 'standard';
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateLabel = _selectedDate == null
        ? 'Chưa chọn'
        : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}';
    final timeLabel = _selectedTime == null
        ? 'Chưa chọn'
        : _selectedTime!.format(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 2 – Input Controls')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Slider – chọn số lượng
          Text('Quantity: ${_quantity.round()} kg',
              style: const TextStyle(fontWeight: FontWeight.w600)),
          Slider(
            value: _quantity,
            min: 1,
            max: 10,
            divisions: 9,
            label: '${_quantity.round()} kg',
            onChanged: (v) => setState(() => _quantity = v),
          ),
          const SizedBox(height: 16),

          // Switch – bật/tắt thông báo
          SwitchListTile(
            title: const Text('Order notifications'),
            subtitle: const Text('Nhận thông báo khi đơn hàng cập nhật'),
            value: _notificationsOn,
            onChanged: (v) => setState(() => _notificationsOn = v),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('Delivery speed',
                style: TextStyle(fontWeight: FontWeight.w600)),
          ),

          // RadioListTile – chọn một trong nhiều (groupValue/onChanged theo API Lab)
          // ignore: deprecated_member_use
          RadioListTile<String>(
            title: const Text('Standard (2–3 days)'),
            value: 'standard',
            // ignore: deprecated_member_use
            groupValue: _deliveryOption,
            // ignore: deprecated_member_use
            onChanged: (v) => setState(() => _deliveryOption = v!),
          ),
          // ignore: deprecated_member_use
          RadioListTile<String>(
            title: const Text('Express (same day)'),
            value: 'express',
            // ignore: deprecated_member_use
            groupValue: _deliveryOption,
            // ignore: deprecated_member_use
            onChanged: (v) => setState(() => _deliveryOption = v!),
          ),
          const SizedBox(height: 16),

          // Pickers – ngày và giờ giao hàng
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Delivery date'),
            subtitle: Text(dateLabel),
            onTap: _pickDate,
          ),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: const Text('Delivery time'),
            subtitle: Text(timeLabel),
            onTap: _pickTime,
          ),
          const SizedBox(height: 24),
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'Summary: ${_quantity.round()} kg · '
                '${_notificationsOn ? "Notify ON" : "Notify OFF"} · '
                '$_deliveryOption · $dateLabel · $timeLabel',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
