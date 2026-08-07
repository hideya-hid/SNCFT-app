import 'package:flutter/material.dart';
import '../data/lines_data.dart';

class StationTimetablesScreen extends StatefulWidget {
  final String stationName;
  final String stationLine;

  const StationTimetablesScreen({
    super.key,
    required this.stationName,
    required this.stationLine,
  });

  @override
  State<StationTimetablesScreen> createState() =>
      _StationTimetablesScreenState();
}

class _StationTimetablesScreenState extends State<StationTimetablesScreen> {
  ScrollController _allerController = ScrollController();
  ScrollController _retourController = ScrollController();

  // Timetables data (same as in timetable_widget.dart)
  static const Map<String, Map<String, List<Map<String, String>>>> _timetables =
      {
    'banlieue': {
      'aller': [
        {'dep': '04:25', 'arr': '05:02', 'train': 'A-102', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '05:00', 'arr': '05:44', 'train': 'B-108', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '05:30', 'arr': '06:14', 'train': 'A-110', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '05:55', 'arr': '06:47', 'train': 'B-114', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:10', 'arr': '07:07', 'train': 'C-126', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:25', 'arr': '07:16', 'train': 'D-128', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:40', 'arr': '07:37', 'train': 'D-132', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:50', 'arr': '07:41', 'train': 'C-130', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:10', 'arr': '08:06', 'train': 'B-134', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:25', 'arr': '08:21', 'train': 'D-138', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:45', 'arr': '08:44', 'train': 'A-136', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '08:00', 'arr': '08:54', 'train': 'A-140', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '08:15', 'arr': '09:06', 'train': 'D-144', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '08:40', 'arr': '09:39', 'train': 'B-148', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:00', 'arr': '09:45', 'train': 'A-152', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:15', 'arr': '10:06', 'train': 'D-156', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:30', 'arr': '10:16', 'train': 'B-160', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:55', 'arr': '10:45', 'train': 'A-166', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '10:20', 'arr': '11:16', 'train': 'B-168', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '10:45', 'arr': '11:36', 'train': 'A-174', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:10', 'arr': '12:01', 'train': 'D-178', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:30', 'arr': '12:14', 'train': 'A-182', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:50', 'arr': '12:38', 'train': 'B-186', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:10', 'arr': '13:08', 'train': 'B-192', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:40', 'arr': '13:35', 'train': 'B-196', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '13:00', 'arr': '13:49', 'train': 'A-202', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '13:20', 'arr': '14:05', 'train': 'A-206', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '13:40', 'arr': '14:24', 'train': 'A-210', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:00', 'arr': '14:44', 'train': 'A-214', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:30', 'arr': '15:17', 'train': 'B-218', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:50', 'arr': '15:41', 'train': 'A-222', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '15:15', 'arr': '16:02', 'train': 'A-226', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '15:40', 'arr': '16:26', 'train': 'A-230', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '16:00', 'arr': '16:41', 'train': 'A-232', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '16:25', 'arr': '17:09', 'train': 'B-236', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '16:50', 'arr': '17:33', 'train': 'A-240', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '17:15', 'arr': '17:57', 'train': 'A-244', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '17:40', 'arr': '18:24', 'train': 'B-248', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '18:00', 'arr': '18:44', 'train': 'A-250', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '18:30', 'arr': '19:14', 'train': 'A-252', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '19:00', 'arr': '19:44', 'train': 'A-254', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '19:30', 'arr': '20:14', 'train': 'A-256', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '20:00', 'arr': '20:44', 'train': 'A-258', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '20:30', 'arr': '21:14', 'train': 'A-260', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '21:00', 'arr': '21:44', 'train': 'A-262', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '21:30', 'arr': '22:14', 'train': 'A-264', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '22:00', 'arr': '22:44', 'train': 'A-266', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '22:30', 'arr': '23:14', 'train': 'A-268', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '23:00', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
      ],
      'retour': [
        {'dep': '04:30', 'arr': '05:07', 'train': 'A-101', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '04:50', 'arr': '05:34', 'train': 'B-103', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '05:10', 'arr': '05:54', 'train': 'A-105', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '05:24', 'arr': '06:15', 'train': 'B-111', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '05:40', 'arr': '06:24', 'train': 'A-113', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '05:50', 'arr': '06:41', 'train': 'A-115', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '06:00', 'arr': '06:54', 'train': 'D-119', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '06:10', 'arr': '07:01', 'train': 'A-117', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '06:20', 'arr': '07:10', 'train': 'A-121', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '06:30', 'arr': '07:20', 'train': 'A-123', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '06:45', 'arr': '07:36', 'train': 'B-125', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '07:00', 'arr': '07:54', 'train': 'D-129', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '07:15', 'arr': '08:05', 'train': 'A-131', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '07:30', 'arr': '08:24', 'train': 'B-133', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '07:45', 'arr': '08:38', 'train': 'A-135', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '08:00', 'arr': '08:48', 'train': 'A-137', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '08:15', 'arr': '09:01', 'train': 'B-141', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '08:30', 'arr': '09:14', 'train': 'A-143', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '08:45', 'arr': '09:29', 'train': 'A-145', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '09:00', 'arr': '09:41', 'train': 'A-147', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '09:15', 'arr': '09:54', 'train': 'A-149', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '09:30', 'arr': '10:07', 'train': 'A-151', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '09:45', 'arr': '10:24', 'train': 'A-153', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '10:00', 'arr': '10:41', 'train': 'A-155', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '10:20', 'arr': '11:03', 'train': 'B-157', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '10:40', 'arr': '11:17', 'train': 'A-161', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '11:00', 'arr': '11:41', 'train': 'A-163', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '11:20', 'arr': '12:07', 'train': 'B-165', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '11:40', 'arr': '12:21', 'train': 'A-169', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '12:00', 'arr': '12:41', 'train': 'A-171', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '12:20', 'arr': '13:01', 'train': 'A-173', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '12:40', 'arr': '13:24', 'train': 'A-175', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '13:00', 'arr': '13:41', 'train': 'A-177', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '13:20', 'arr': '14:01', 'train': 'A-179', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '13:40', 'arr': '14:21', 'train': 'A-181', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '14:00', 'arr': '14:41', 'train': 'A-183', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '14:20', 'arr': '15:01', 'train': 'A-185', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '14:40', 'arr': '15:21', 'train': 'A-187', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '15:00', 'arr': '15:41', 'train': 'A-189', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '15:20', 'arr': '16:01', 'train': 'A-191', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '15:40', 'arr': '16:21', 'train': 'A-193', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '16:00', 'arr': '16:41', 'train': 'A-195', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '16:20', 'arr': '17:01', 'train': 'A-197', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '16:40', 'arr': '17:21', 'train': 'A-199', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '17:00', 'arr': '17:41', 'train': 'A-201', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '17:20', 'arr': '18:01', 'train': 'A-203', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '17:40', 'arr': '18:21', 'train': 'A-205', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '18:00', 'arr': '18:41', 'train': 'A-207', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '18:20', 'arr': '19:01', 'train': 'A-209', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '18:40', 'arr': '19:21', 'train': 'A-211', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '19:00', 'arr': '19:41', 'train': 'A-213', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '19:20', 'arr': '20:01', 'train': 'A-215', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '19:40', 'arr': '20:21', 'train': 'A-217', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '20:00', 'arr': '20:41', 'train': 'A-219', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '20:30', 'arr': '21:11', 'train': 'A-221', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '21:00', 'arr': '21:41', 'train': 'A-223', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '21:30', 'arr': '22:11', 'train': 'A-225', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '22:00', 'arr': '22:41', 'train': 'A-227', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
      ],
    },
    'gl-gabes': {
      'aller': [
        {'dep': '06:00', 'arr': '12:30', 'train': 'GL-5/01', 'via': 'Sousse \u00b7 Sfax'},
        {'dep': '08:30', 'arr': '15:00', 'train': 'GL-5/05', 'via': 'Sousse \u00b7 Sfax'},
        {'dep': '13:00', 'arr': '19:30', 'train': 'GL-5/09', 'via': 'Sousse \u00b7 Sfax'},
        {'dep': '18:00', 'arr': '00:30+1', 'train': 'GL-5/13', 'via': 'Sousse \u00b7 Sfax'},
      ],
      'retour': [
        {'dep': '05:30', 'arr': '12:00', 'train': 'GL-5/02', 'via': 'Sfax \u00b7 Sousse'},
        {'dep': '09:00', 'arr': '15:30', 'train': 'GL-5/06', 'via': 'Sfax \u00b7 Sousse'},
        {'dep': '14:00', 'arr': '20:30', 'train': 'GL-5/10', 'via': 'Sfax \u00b7 Sousse'},
        {'dep': '19:30', 'arr': '02:00+1', 'train': 'GL-5/14', 'via': 'Sfax \u00b7 Sousse'},
      ],
    },
    'gl-tozeur': {
      'aller': [
        {'dep': '07:00', 'arr': '17:30', 'train': 'GL-5/57', 'via': 'Sousse \u00b7 Sfax \u00b7 Gafsa'},
        {'dep': '19:00', 'arr': '05:30+1', 'train': 'GL-5/59', 'via': 'Sousse \u00b7 Sfax \u00b7 Gafsa'},
      ],
      'retour': [
        {'dep': '06:00', 'arr': '16:30', 'train': 'GL-5/58', 'via': 'Gafsa \u00b7 Sfax \u00b7 Sousse'},
        {'dep': '18:00', 'arr': '04:30+1', 'train': 'GL-5/60', 'via': 'Gafsa \u00b7 Sfax \u00b7 Sousse'},
      ],
    },
    'no-ghardimaou': {
      'aller': [
        {'dep': '06:30', 'arr': '10:15', 'train': 'NO-TM3', 'via': 'Manouba \u00b7 Beja'},
        {'dep': '11:00', 'arr': '14:45', 'train': 'NO-TM5', 'via': 'Manouba \u00b7 Beja'},
        {'dep': '17:00', 'arr': '20:45', 'train': 'NO-TM7', 'via': 'Manouba \u00b7 Beja'},
      ],
      'retour': [
        {'dep': '05:30', 'arr': '09:15', 'train': 'NO-TM4', 'via': 'Beja \u00b7 Manouba'},
        {'dep': '12:00', 'arr': '15:45', 'train': 'NO-TM6', 'via': 'Beja \u00b7 Manouba'},
        {'dep': '18:00', 'arr': '21:45', 'train': 'NO-TM8', 'via': 'Beja \u00b7 Manouba'},
      ],
    },
    'no-annaba': {
      'aller': [
        {'dep': '07:00', 'arr': '14:30', 'train': 'NO-TM1', 'via': 'Beja \u00b7 Jendouba'},
        {'dep': '19:00', 'arr': '02:30+1', 'train': 'NO-TM2', 'via': 'Beja \u00b7 Jendouba'},
      ],
      'retour': [
        {'dep': '06:00', 'arr': '13:30', 'train': 'NO-TM1R', 'via': 'Souk Ahras \u00b7 Jendouba'},
        {'dep': '17:00', 'arr': '00:30+1', 'train': 'NO-TM2R', 'via': 'Souk Ahras \u00b7 Jendouba'},
      ],
    },
    'biz': {
      'aller': [
        {'dep': '06:00', 'arr': '08:15', 'train': 'BIZ-01', 'via': 'Manouba \u00b7 Mateur'},
        {'dep': '08:00', 'arr': '10:15', 'train': 'BIZ-03', 'via': 'Manouba \u00b7 Mateur'},
        {'dep': '12:00', 'arr': '14:15', 'train': 'BIZ-05', 'via': 'Manouba \u00b7 Mateur'},
        {'dep': '16:00', 'arr': '18:15', 'train': 'BIZ-07', 'via': 'Manouba \u00b7 Mateur'},
        {'dep': '19:00', 'arr': '21:15', 'train': 'BIZ-09', 'via': 'Manouba \u00b7 Mateur'},
      ],
      'retour': [
        {'dep': '05:30', 'arr': '07:45', 'train': 'BIZ-02', 'via': 'Mateur \u00b7 Manouba'},
        {'dep': '07:30', 'arr': '09:45', 'train': 'BIZ-04', 'via': 'Mateur \u00b7 Manouba'},
        {'dep': '13:00', 'arr': '15:15', 'train': 'BIZ-06', 'via': 'Mateur \u00b7 Manouba'},
        {'dep': '17:00', 'arr': '19:15', 'train': 'BIZ-08', 'via': 'Mateur \u00b7 Manouba'},
        {'dep': '20:00', 'arr': '22:15', 'train': 'BIZ-10', 'via': 'Mateur \u00b7 Manouba'},
      ],
    },
  };

  // Map station name to line key
  String _findStationLine(String stationName) {
    // Try exact match first
    if (widget.stationLine.toLowerCase().contains('banlieue')) return 'banlieue';
    if (widget.stationLine.toLowerCase().contains('gabes') ||
        widget.stationLine.toLowerCase().contains('gab\u00e8s')) return 'gl-gabes';
    if (widget.stationLine.toLowerCase().contains('tozeur')) return 'gl-tozeur';
    if (widget.stationLine.toLowerCase().contains('ghardimaou')) return 'no-ghardimaou';
    if (widget.stationLine.toLowerCase().contains('annaba')) return 'no-annaba';
    if (widget.stationLine.toLowerCase().contains('bizerte')) return 'biz';

    // Fallback: search in all lines
    for (final entry in LinesData.allLines.entries) {
      final stations = entry.value;
      for (final station in stations) {
        if (station.name.toLowerCase() == stationName.toLowerCase()) {
          return entry.key;
        }
      }
    }
    return 'banlieue';
  }

  List<Map<String, String>> _filterSchedule(
      List<Map<String, String>> schedule, bool isAller) {
    // For banlieue line, filter by via station matching the current station
    if (widget.stationLine.toLowerCase().contains('banlieue')) {
      return schedule.where((entry) {
        // Simple heuristic: show trains that pass through or near this station
        return true; // Show all for banlieue since all trains pass through all stations
      }).toList();
    }
    return schedule;
  }

  String _getLineLabel(String lineKey) {
    switch (lineKey) {
      case 'banlieue':
        return 'Tunis \u2194 Erriadh';
      case 'gl-gabes':
        return 'Tunis \u2194 Gab\u00e8s';
      case 'gl-tozeur':
        return 'Tunis \u2194 Tozeur';
      case 'no-ghardimaou':
        return 'Tunis \u2194 Ghardimaou';
      case 'no-annaba':
        return 'Tunis \u2194 Annaba';
      case 'biz':
        return 'Tunis \u2194 Bizerte';
      default:
        return widget.stationLine;
    }
  }

  @override
  void dispose() {
    _allerController.dispose();
    _retourController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lineKey = _findStationLine(widget.stationName);
    final lineData = _timetables[lineKey];
    final allerSchedule = _filterSchedule(lineData?['aller'] ?? [], true);
    final retourSchedule = _filterSchedule(lineData?['retour'] ?? [], false);
    final lineLabel = _getLineLabel(lineKey);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0F172A),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.stationName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                lineLabel,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          bottom: const TabBar(
            indicatorColor: Color(0xFFF59E0B),
            labelColor: Color(0xFFF59E0B),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'Aller'),
              Tab(text: 'Retour'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildScheduleList(allerSchedule, _allerController, lineKey),
            _buildScheduleList(retourSchedule, _retourController, lineKey),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleList(
      List<Map<String, String>> schedule,
      ScrollController controller,
      String lineKey) {
    if (schedule.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text(
            'Aucun horaire disponible pour cette gare',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ),
      );
    }

    return ListView.builder(
      controller: controller,
      padding: const EdgeInsets.all(16),
      itemCount: schedule.length,
      itemBuilder: (context, index) {
        final entry = schedule[index];
        final isSoon = _isNowOrSoon(entry['dep']!);
        final destination = _getDestination(entry['via'] ?? '', lineKey);

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isSoon
                ? const Color(0xFFF59E0B).withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSoon
                  ? const Color(0xFFF59E0B).withValues(alpha: 0.4)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            children: [
              // Train number
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isSoon
                      ? const Color(0xFFF59E0B).withValues(alpha: 0.2)
                      : Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  entry['train']!,
                  style: TextStyle(
                    color: isSoon ? const Color(0xFFF59E0B) : Colors.grey,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Departure time
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('D\u00c9PART',
                      style: TextStyle(
                          color: Colors.grey, fontSize: 9, letterSpacing: 0.5)),
                  Text(
                    entry['dep']!,
                    style: TextStyle(
                      color: isSoon ? const Color(0xFFF59E0B) : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Expanded(
                            child: Divider(color: Colors.white12, thickness: 1)),
                        const SizedBox(width: 6),
                        Text(
                          'via ${entry['via']}',
                          style: const TextStyle(color: Colors.grey, fontSize: 9),
                        ),
                        const SizedBox(width: 6),
                        const Expanded(
                            child: Divider(color: Colors.white12, thickness: 1)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('ARRIV\u00c9E ',
                            style: TextStyle(color: Colors.grey, fontSize: 9)),
                        Text(
                          entry['arr']!,
                          style: TextStyle(
                            color: isSoon ? const Color(0xFFF59E0B) : Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '\u2192 $destination',
                      style: TextStyle(
                        color: isSoon
                            ? const Color(0xFFF59E0B)
                            : Colors.white.withValues(alpha: 0.5),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Time indicator
              if (isSoon)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.access_time,
                      color: Color(0xFFF59E0B), size: 16),
                ),
            ],
          ),
        );
      },
    );
  }

  String _getDestination(String via, String lineKey) {
    switch (lineKey) {
      case 'banlieue':
        return via.contains('Rades') ? 'Erriadh' : 'Erriadh';
      case 'gl-gabes':
        return 'Gab\u00e8s';
      case 'gl-tozeur':
        return 'Tozeur';
      case 'no-ghardimaou':
        return 'Ghardimaou';
      case 'no-annaba':
        return 'Annaba';
      case 'biz':
        return 'Bizerte';
      default:
        return 'Destination';
    }
  }

  bool _isNowOrSoon(String depTime) {
    final now = TimeOfDay.now();
    final parts = depTime.split(':');
    if (parts.length < 2) return false;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    final depMin = h * 60 + m;
    final nowMin = now.hour * 60 + now.minute;
    return depMin >= nowMin && depMin <= nowMin + 60;
  }
}