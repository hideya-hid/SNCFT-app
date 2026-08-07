import 'package:flutter/material.dart';

class TimetableWidget extends StatefulWidget {
  final String line;
  final ScrollController scrollController;

  const TimetableWidget(
      {super.key, required this.line, required this.scrollController});

  @override
  State<TimetableWidget> createState() => _TimetableWidgetState();
}

class _TimetableWidgetState extends State<TimetableWidget> {
  bool _isAllerSelected = true;

  // Horaires statiques par ligne et sens
  static const Map<String, Map<String, List<Map<String, String>>>> _timetables =
      {
    'banlieue': {
      'aller': [
        {'dep': '04:30', 'arr': '05:23', 'train': 'A-101', 'via': 'Ne passe pas par Lycée Rades'},
        {'dep': '05:00', 'arr': '05:57', 'train': '-103', 'via': 'Ne passe pas par Lycée Rades'},
        {'dep': '05:30', 'arr': '06:24', 'train': '-105', 'via': 'Ne passe pas par Lycée Rades'},
        {'dep': '05:55', 'arr': '06:52', 'train': 'A-109', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:00', 'arr': '06:57', 'train': 'C-126', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:20', 'arr': '07:18', 'train': 'D-128', 'via': 'Ne passe pas par Lycée Rades'},
        {'dep': '06:30', 'arr': '07:27', 'train': 'D-132', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '06:40', 'arr': '07:37', 'train': 'C-130', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:00', 'arr': '07:57', 'train': 'B-134', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:15', 'arr': '08:16', 'train': 'D-138', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:30', 'arr': '08:27', 'train': 'A-136', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:35', 'arr': '08:32', 'train': 'A-140', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '07:50', 'arr': '08:47', 'train': 'D-144', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '08:00', 'arr': '08:58', 'train': 'B-148', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '08:10', 'arr': '09:07', 'train': 'A-152', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '08:30', 'arr': '09:24', 'train': 'D-156', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:00', 'arr': '09:56', 'train': 'B-160', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:20', 'arr': '10:17', 'train': 'A-166', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:30', 'arr': '10:26', 'train': 'B-168', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '09:40', 'arr': '10:37', 'train': 'A-174', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '10:00', 'arr': '10:56', 'train': 'D-178', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '10:20', 'arr': '11:16', 'train': 'A-182', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '10:30', 'arr': '11:27', 'train': 'B-186', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '10:50', 'arr': '11:47', 'train': 'B-192', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:00', 'arr': '11:57', 'train': 'B-196', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:20', 'arr': '13:49', 'train': 'A-202', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:30', 'arr': '14:05', 'train': 'A-206', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '11:40', 'arr': '14:24', 'train': 'A-210', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:00', 'arr': '14:44', 'train': 'A-214', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:20', 'arr': '15:17', 'train': 'B-218', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:30', 'arr': '15:41', 'train': 'A-222', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:40', 'arr': '16:02', 'train': 'A-226', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '12:55', 'arr': '16:26', 'train': 'A-230', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '13:20', 'arr': '16:41', 'train': 'A-232', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '13:30', 'arr': '17:09', 'train': 'B-236', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '13:40', 'arr': '17:33', 'train': 'A-240', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:00', 'arr': '17:57', 'train': 'A-244', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:20', 'arr': '18:24', 'train': 'B-248', 'via': 'Jbel Jelloud \u00b7 Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:30', 'arr': '18:44', 'train': 'A-250', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:35', 'arr': '19:14', 'train': 'A-252', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '14:50', 'arr': '19:44', 'train': 'A-254', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '15:00', 'arr': '20:14', 'train': 'A-256', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '15:20', 'arr': '20:44', 'train': 'A-258', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '15:30', 'arr': '21:14', 'train': 'A-260', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '15:35', 'arr': '21:44', 'train': 'A-262', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '16:00', 'arr': '22:14', 'train': 'A-264', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '16:30', 'arr': '22:44', 'train': 'A-266', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '17:00', 'arr': '23:14', 'train': 'A-268', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '17:30', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '18:00', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '18:30', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '19:00', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '19:30', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '20:00', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '20:30', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '21:00', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '21:30', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '22:00', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
        {'dep': '22:50', 'arr': '23:44', 'train': 'A-270', 'via': 'Bori Cedria \u00b7 Hammam Lif \u00b7 Ez-Zahra \u00b7 Rades'},
      ],
      'retour': [
        {'dep': '04:30', 'arr': '05:07', 'train': 'A-101', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '05:00', 'arr': '05:34', 'train': 'B-103', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
        {'dep': '05:30', 'arr': '05:54', 'train': 'A-105', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria'},
        {'dep': '05:40', 'arr': '06:15', 'train': 'B-111', 'via': 'Rades \u00b7 Ez-Zahra \u00b7 Hammam Lif \u00b7 Bori Cedria \u00b7 Jbel Jelloud'},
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
        {
          'dep': '13:05',
          'arr': '19:36',
          'train': '5/73',
          'via': 'Sousse · Sfax · Maharès'
        },
        {
          'dep': '14:45',
          'arr': '17:54',
          'train': '5-22/77',
          'via': 'Sousse · Monastir'
        },
        {
          'dep': '15:15',
          'arr': '17:54',
          'train': '5-12/79 (A)',
          'via': 'Hammam Lif · Enfidha'
        },
        {
          'dep': '17:20',
          'arr': '22:18',
          'train': '5/87',
          'via': 'Sousse · El Jem'
        },
        {
          'dep': '21:15',
          'arr': '04:25+1',
          'train': '5/97',
          'via': 'Sousse · Sfax'
        },
      ],
      'retour': [
        {
          'dep': '00:05',
          'arr': '07:22',
          'train': '5/90',
          'via': 'Sfax · Sousse'
        },
        {
          'dep': '05:10',
          'arr': '07:44',
          'train': '12-5/52 (B)',
          'via': 'Enfidha · Grombalia'
        },
        {
          'dep': '04:45',
          'arr': '08:51',
          'train': '22-5/54',
          'via': 'Monastir · Sousse'
        },
        {
          'dep': '05:15',
          'arr': '10:09',
          'train': '5/58',
          'via': 'El Jem · Sousse'
        },
        {
          'dep': '10:50',
          'arr': '18:20',
          'train': '5/76',
          'via': 'Sfax · El Jem · Sousse'
        },
      ],
    },
    'gl-tozeur': {
      'aller': [
        {
          'dep': '07:25',
          'arr': '18:30',
          'train': '5-13/57',
          'via': 'Hammam Lif · Sousse · Sfax · Gafsa'
        },
      ],
      'retour': [
        {
          'dep': '06:00',
          'arr': '16:31',
          'train': '13-5/72',
          'via': 'Gafsa · Sfax · Sousse'
        },
      ],
    },
    'no-ghardimaou': {
      'aller': [
        {
          'dep': '06:25',
          'arr': '10:26',
          'train': '7',
          'via': 'Béja · Jendouba'
        },
        {
          'dep': '13:00',
          'arr': '17:06',
          'train': '13',
          'via': 'Béja · Jendouba'
        },
        {
          'dep': '16:45',
          'arr': '20:46',
          'train': '17',
          'via': 'Béja · Jendouba'
        },
      ],
      'retour': [
        {
          'dep': '04:25',
          'arr': '08:17',
          'train': '8',
          'via': 'Jendouba · Béja'
        },
        {
          'dep': '08:35',
          'arr': '12:40',
          'train': '12',
          'via': 'Jendouba · Béja'
        },
        {
          'dep': '12:10',
          'arr': '16:04',
          'train': '14',
          'via': 'Jendouba · Béja'
        },
      ],
    },
    'no-annaba': {
      'aller': [
        {
          'dep': '08:25',
          'arr': '18:20',
          'train': 'TM1(A)',
          'via': 'Béja · Ghardimaou · Annaba'
        },
      ],
      'retour': [
        {
          'dep': '09:00',
          'arr': '16:04',
          'train': 'TM2(B)',
          'via': 'Souk Ahras · Ghardimaou · Béja'
        },
      ],
    },
    'biz': {
      'aller': [
        {
          'dep': '06:00',
          'arr': '08:15',
          'train': 'BIZ-01',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '08:00',
          'arr': '10:15',
          'train': 'BIZ-03',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '12:00',
          'arr': '14:15',
          'train': 'BIZ-05',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '16:00',
          'arr': '18:15',
          'train': 'BIZ-07',
          'via': 'Manouba · Mateur'
        },
        {
          'dep': '19:00',
          'arr': '21:15',
          'train': 'BIZ-09',
          'via': 'Manouba · Mateur'
        },
      ],
      'retour': [
        {
          'dep': '05:30',
          'arr': '07:45',
          'train': 'BIZ-02',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '07:30',
          'arr': '09:45',
          'train': 'BIZ-04',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '13:00',
          'arr': '15:15',
          'train': 'BIZ-06',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '17:00',
          'arr': '19:15',
          'train': 'BIZ-08',
          'via': 'Mateur · Manouba'
        },
        {
          'dep': '20:00',
          'arr': '22:15',
          'train': 'BIZ-10',
          'via': 'Mateur · Manouba'
        },
      ],
    },
  };

  List<Map<String, String>> get _currentSchedule {
    final lineData = _timetables[widget.line] ?? _timetables['banlieue']!;
    return lineData[_isAllerSelected ? 'aller' : 'retour'] ?? [];
  }

  String _getLineLabel() {
    switch (widget.line) {
      case 'banlieue':
        return _isAllerSelected ? 'Tunis → Erriadh' : 'Erriadh → Tunis';
      case 'gl-gabes':
        return 'Tunis ↔ Gabès';
      case 'gl-tozeur':
        return 'Tunis ↔ Tozeur';
      case 'no-ghardimaou':
        return 'Tunis ↔ Ghardimaou';
      case 'no-annaba':
        return 'Tunis ↔ Annaba';
      case 'biz':
        return _isAllerSelected ? 'Tunis → Bizerte' : 'Bizerte → Tunis';
      default:
        return '';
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

  @override
  Widget build(BuildContext context) {
    final schedule = _currentSchedule;

    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sélecteur de sens
          Row(
            children: [
              Expanded(child: _buildDirectionButton('SENS ALLER', true)),
              const SizedBox(width: 10),
              Expanded(child: _buildDirectionButton('SENS RETOUR', false)),
            ],
          ),
          const SizedBox(height: 16),

          // Ligne info
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Row(
              children: [
                const Icon(Icons.route, size: 16, color: Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                Text(
                  _getLineLabel(),
                  style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                Text(
                  '${schedule.length} trains',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Liste des trains
          if (schedule.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text('Aucun horaire disponible',
                    style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            for (final entry in schedule) _buildTimetableRow(entry),
        ],
      ),
    );
  }

  Widget _buildDirectionButton(String text, bool isAller) {
    final isActive = _isAllerSelected == isAller;
    return GestureDetector(
      onTap: () => setState(() => _isAllerSelected = isAller),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFF59E0B)
              : Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive
                ? const Color(0xFFF59E0B)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimetableRow(Map<String, String> entry) {
    final isSoon = _isNowOrSoon(entry['dep']!);
    final routeInfo = entry['via'] ?? entry['ne passe pas par'] ?? '—';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isSoon
            ? const Color(0xFFF59E0B).withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSoon
              ? const Color(0xFFF59E0B).withValues(alpha: 0.4)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          // Numéro train
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isSoon
                  ? const Color(0xFFF59E0B).withValues(alpha: 0.2)
                  : Colors.white.withValues(alpha: 0.05),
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
          // Départ
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('DÉPART',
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
                      'via $routeInfo',
                      style: const TextStyle(color: Colors.grey, fontSize: 9),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                        child: Divider(color: Colors.white12, thickness: 1)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Arrivée
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('ARRIVÉE',
                  style: TextStyle(
                      color: Colors.grey, fontSize: 9, letterSpacing: 0.5)),
              Text(
                entry['arr']!,
                style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ],
          ),
          if (isSoon) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('Bientôt',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }
}
