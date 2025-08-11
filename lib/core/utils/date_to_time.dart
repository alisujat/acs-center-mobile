import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

String formatTimeFromTimestamp(Timestamp? timestamp, {String format = 'HH:mm'}) {
  if (timestamp == null) return '';
  final dateTime = timestamp.toDate();
  return DateFormat(format).format(dateTime);
}
