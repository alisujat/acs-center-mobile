import 'package:intl/intl.dart';

String dateConverter() {
  final now = DateTime.now();
  final addedDate = now.add(const Duration(days: 3));

  // Format as: Tuesday, 14 April
  final formattedDate = DateFormat('EEEE, d MMMM').format(addedDate);
  return formattedDate;

}
