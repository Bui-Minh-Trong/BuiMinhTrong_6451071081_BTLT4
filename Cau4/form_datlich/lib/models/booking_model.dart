import 'package:flutter/material.dart';

class BookingModel {
  DateTime? date;
  TimeOfDay? time;
  String? service;

  BookingModel({this.date, this.time, this.service});
}