import 'package:flutter/foundation.dart';

/// Who the visitor says they are. It only changes the words shown.
enum Audience { alumni, student }

/// State of the landing page.
@immutable
class LandingState {
  const LandingState({
    this.audience = Audience.alumni,
    this.openStep = 0,
    this.eventOpen = false,
  });
  final Audience audience;

  /// Which step of the journey is open, 0 to [journeySteps] - 1.
  final int openStep;
  final bool eventOpen;

  LandingState copyWith({Audience? audience, int? openStep, bool? eventOpen}) =>
      LandingState(
        audience: audience ?? this.audience,
        openStep: openStep ?? this.openStep,
        eventOpen: eventOpen ?? this.eventOpen,
      );
}

const journeySteps = 4;

/// A headline with its date, copied from ocsar.bracu.ac.bd in December 2026.
/// Fixed text: it does not update by itself.
@immutable
class Headline {
  const Headline(this.title, this.date);
  final String title;
  final String date;
}

const notices = [
  Headline('18th Convocation | Gown Distribution & Alumni Relations Desk', 'November 27, 2026'),
  Headline('RS Alumni Picnic 2027 | Register Now!', 'October 1, 2026'),
  Headline('CSE Accreditation | Calling All BRACU CS/CSE Alumni!', 'September 28, 2026'),
];

const news = [
  Headline('BRACUAAA Crowned Champions of the First Ever All Alumni Futsal Tournament in Sydney', 'December 7, 2026'),
  Headline('BRAC University Alumni Celebrate Silver Jubilee in Sydney', 'November 7, 2026'),
  Headline('RS Alumni Picnic 2027: Regular Registration Now Open Following Successful Early Bird Phase', 'November 1, 2026'),
  Headline('BRAC University Hosts Alumni Open House Ahead of RS Alumni Picnic 2027', 'October 29, 2026'),
  Headline('OCSAR Organizes BRAC University Silver Jubilee National Career Fair 2026, Connecting Graduates with Leading Employers', 'October 25, 2026'),
  Headline('Kick-off Meeting with Student Volunteers Held for RS Alumni Picnic 2027', 'October 14, 2026'),
];

final picnicDay = DateTime(2027, 1, 8);

/// Whole days from [now] to the picnic; null once the day has passed.
int? daysToPicnic(DateTime now) {
  final d = DateTime.utc(picnicDay.year, picnicDay.month, picnicDay.day)
      .difference(DateTime.utc(now.year, now.month, now.day))
      .inDays;
  return d < 0 ? null : d;
}
