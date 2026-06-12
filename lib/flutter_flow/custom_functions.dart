import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

String? formatDate(String? input) {
  if (input == null || input.isEmpty) return '';
  try {
    DateTime dateTime = DateTime.parse(input);
    String day = dateTime.day.toString().padLeft(2, '0');
    String month = dateTime.month.toString().padLeft(2, '0');
    String year = dateTime.year.toString();
    return '$day-$month-$year';
  } catch (e) {
    return null;
  }
}

List<int> generateIndexList(int? count) {
  return List<int>.generate(count!, (index) => index + 1);
}

String formatDateWithSuffix(String isoDate) {
  try {
    final DateTime date = DateTime.parse(isoDate);
    final int day = date.day;

    String getDaySuffix(int day) {
      if (day >= 11 && day <= 13) {
        return 'th';
      }
      switch (day % 10) {
        case 1:
          return 'st';
        case 2:
          return 'nd';
        case 3:
          return 'rd';
        default:
          return 'th';
      }
    }

    final String suffix = getDaySuffix(day);
    final String monthYear = DateFormat('MMMM yyyy').format(date);

    return '$day$suffix $monthYear';
  } catch (e) {
    return 'Invalid date';
  }
}

String shortenText(
  String text,
  int maxLength,
) {
  // wirte a function to shorten the text when reaching certain amount of characters
  if (text.length <= maxLength) {
    return text;
  }
  return text.substring(0, maxLength) + '...';
}

String? formatDateISO(String input) {
  try {
    List<String> parts = input.split('-');
    if (parts.length != 3) return null;

    String day = parts[0].padLeft(2, '0');
    String month = parts[1].padLeft(2, '0');
    String year = parts[2];

    return '$year-$month-$day';
  } catch (e) {
    return null;
  }
}

String jsonStringify(dynamic jsonMap) {
  String jsonString = jsonEncode(jsonMap);
  return jsonString;
}

dynamic mergeJsonMaps(
  dynamic param1,
  dynamic param2,
) {
  return {
    ...(param1 as Map<String, dynamic>),
    ...(param2 as Map<String, dynamic>)
  };
}

String? formatWithComma(String? value) {
  if (value == null || value.isEmpty) return '';

  try {
    final num number = num.parse(value);
    return NumberFormat('#,###').format(number);
  } catch (e) {
    return value; // If parsing fails, return the original string
  }
}

String? checkDateLabel(String date) {
  final parts = date.split('-');
  if (parts.length != 3) return date;

  final inputDate = DateTime(
    int.parse(parts[0]), // year
    int.parse(parts[1]), // month
    int.parse(parts[2]), // day
  );
  String day = parts[2].padLeft(2, '0');
  String month = parts[1].padLeft(2, '0');
  String year = parts[0];

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(Duration(days: 1));

  if (inputDate == today) {
    return 'Today';
  } else if (inputDate == yesterday) {
    return 'Yesterday';
  } else {
    return '$day-$month-$year';
  }
}

int? getArrayLength(List<dynamic>? array) {
  return array?.length;
}

bool hasBlankOrNull(List<String>? values) {
  for (var value in values!) {
    if (value.trim().isEmpty) {
      return true;
    }
  }
  return false;
}

String? generateEmailWithSuffix(
  String input,
  String input2,
) {
  try {
    DateTime dateTime = DateTime.parse(input);
    String day = dateTime.day.toString();
    String month = dateTime.month.toString();
    String year = dateTime.year.toString();
    final suffix = '$day$month$year';
    final emailParts = input2.split('@');
    if (emailParts.length != 2) return null;

    final modifiedEmail = '${emailParts[0]}+$suffix@${emailParts[1]}';
    return modifiedEmail;
  } catch (e) {
    return null;
  }
}

DateTime? minus30years() {
  final now = DateTime.now();
  return DateTime(
      now.year - 30, now.month, now.day, now.hour, now.minute, now.second);
}
