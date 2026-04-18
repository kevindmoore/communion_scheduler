// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i13;
import 'package:communion_scheduler/core/database/app_database.dart' as _i15;
import 'package:communion_scheduler/screens/home_screen.dart' as _i6;
import 'package:communion_scheduler/screens/main_shell_screen.dart' as _i7;
import 'package:communion_scheduler/screens/onboarding/onboarding_screen.dart'
    as _i8;
import 'package:communion_scheduler/screens/schedule/assign_volunteer_screen.dart'
    as _i1;
import 'package:communion_scheduler/screens/schedule/schedule_screen.dart'
    as _i9;
import 'package:communion_scheduler/screens/services/floor_plan_setup_screen.dart'
    as _i5;
import 'package:communion_scheduler/screens/services/services_screen.dart'
    as _i10;
import 'package:communion_scheduler/screens/settings/edit_position_screen.dart'
    as _i2;
import 'package:communion_scheduler/screens/settings/edit_service_screen.dart'
    as _i3;
import 'package:communion_scheduler/screens/settings/settings_screen.dart'
    as _i11;
import 'package:communion_scheduler/screens/volunteers/edit_volunteer_screen.dart'
    as _i4;
import 'package:communion_scheduler/screens/volunteers/volunteers_screen.dart'
    as _i12;
import 'package:flutter/material.dart' as _i14;

/// generated route for
/// [_i1.AssignVolunteerScreen]
class AssignVolunteerRoute
    extends _i13.PageRouteInfo<AssignVolunteerRouteArgs> {
  AssignVolunteerRoute({
    _i14.Key? key,
    required DateTime date,
    required _i15.ServiceConfig service,
    required _i15.ServingPosition position,
    int? currentVolunteerId,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         AssignVolunteerRoute.name,
         args: AssignVolunteerRouteArgs(
           key: key,
           date: date,
           service: service,
           position: position,
           currentVolunteerId: currentVolunteerId,
         ),
         initialChildren: children,
       );

  static const String name = 'AssignVolunteerRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AssignVolunteerRouteArgs>();
      return _i1.AssignVolunteerScreen(
        key: args.key,
        date: args.date,
        service: args.service,
        position: args.position,
        currentVolunteerId: args.currentVolunteerId,
      );
    },
  );
}

class AssignVolunteerRouteArgs {
  const AssignVolunteerRouteArgs({
    this.key,
    required this.date,
    required this.service,
    required this.position,
    this.currentVolunteerId,
  });

  final _i14.Key? key;

  final DateTime date;

  final _i15.ServiceConfig service;

  final _i15.ServingPosition position;

  final int? currentVolunteerId;

  @override
  String toString() {
    return 'AssignVolunteerRouteArgs{key: $key, date: $date, service: $service, position: $position, currentVolunteerId: $currentVolunteerId}';
  }
}

/// generated route for
/// [_i2.EditPositionScreen]
class EditPositionRoute extends _i13.PageRouteInfo<EditPositionRouteArgs> {
  EditPositionRoute({
    _i14.Key? key,
    required _i15.ServiceConfig service,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         EditPositionRoute.name,
         args: EditPositionRouteArgs(key: key, service: service),
         initialChildren: children,
       );

  static const String name = 'EditPositionRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditPositionRouteArgs>();
      return _i2.EditPositionScreen(key: args.key, service: args.service);
    },
  );
}

class EditPositionRouteArgs {
  const EditPositionRouteArgs({this.key, required this.service});

  final _i14.Key? key;

  final _i15.ServiceConfig service;

  @override
  String toString() {
    return 'EditPositionRouteArgs{key: $key, service: $service}';
  }
}

/// generated route for
/// [_i3.EditServiceScreen]
class EditServiceRoute extends _i13.PageRouteInfo<EditServiceRouteArgs> {
  EditServiceRoute({
    _i14.Key? key,
    _i15.ServiceConfig? service,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         EditServiceRoute.name,
         args: EditServiceRouteArgs(key: key, service: service),
         initialChildren: children,
       );

  static const String name = 'EditServiceRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditServiceRouteArgs>(
        orElse: () => const EditServiceRouteArgs(),
      );
      return _i3.EditServiceScreen(key: args.key, service: args.service);
    },
  );
}

class EditServiceRouteArgs {
  const EditServiceRouteArgs({this.key, this.service});

  final _i14.Key? key;

  final _i15.ServiceConfig? service;

  @override
  String toString() {
    return 'EditServiceRouteArgs{key: $key, service: $service}';
  }
}

/// generated route for
/// [_i4.EditVolunteerScreen]
class EditVolunteerRoute extends _i13.PageRouteInfo<EditVolunteerRouteArgs> {
  EditVolunteerRoute({
    _i14.Key? key,
    _i15.Volunteer? volunteer,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         EditVolunteerRoute.name,
         args: EditVolunteerRouteArgs(key: key, volunteer: volunteer),
         initialChildren: children,
       );

  static const String name = 'EditVolunteerRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditVolunteerRouteArgs>(
        orElse: () => const EditVolunteerRouteArgs(),
      );
      return _i4.EditVolunteerScreen(key: args.key, volunteer: args.volunteer);
    },
  );
}

class EditVolunteerRouteArgs {
  const EditVolunteerRouteArgs({this.key, this.volunteer});

  final _i14.Key? key;

  final _i15.Volunteer? volunteer;

  @override
  String toString() {
    return 'EditVolunteerRouteArgs{key: $key, volunteer: $volunteer}';
  }
}

/// generated route for
/// [_i5.FloorPlanSetupScreen]
class FloorPlanSetupRoute extends _i13.PageRouteInfo<void> {
  const FloorPlanSetupRoute({List<_i13.PageRouteInfo>? children})
    : super(FloorPlanSetupRoute.name, initialChildren: children);

  static const String name = 'FloorPlanSetupRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i5.FloorPlanSetupScreen();
    },
  );
}

/// generated route for
/// [_i6.HomeScreen]
class HomeRoute extends _i13.PageRouteInfo<void> {
  const HomeRoute({List<_i13.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i6.HomeScreen();
    },
  );
}

/// generated route for
/// [_i7.MainShellScreen]
class MainShellRoute extends _i13.PageRouteInfo<void> {
  const MainShellRoute({List<_i13.PageRouteInfo>? children})
    : super(MainShellRoute.name, initialChildren: children);

  static const String name = 'MainShellRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i7.MainShellScreen();
    },
  );
}

/// generated route for
/// [_i8.OnboardingScreen]
class OnboardingRoute extends _i13.PageRouteInfo<void> {
  const OnboardingRoute({List<_i13.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i8.OnboardingScreen();
    },
  );
}

/// generated route for
/// [_i9.ScheduleScreen]
class ScheduleRoute extends _i13.PageRouteInfo<ScheduleRouteArgs> {
  ScheduleRoute({
    _i14.Key? key,
    required DateTime date,
    List<_i13.PageRouteInfo>? children,
  }) : super(
         ScheduleRoute.name,
         args: ScheduleRouteArgs(key: key, date: date),
         initialChildren: children,
       );

  static const String name = 'ScheduleRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScheduleRouteArgs>();
      return _i9.ScheduleScreen(key: args.key, date: args.date);
    },
  );
}

class ScheduleRouteArgs {
  const ScheduleRouteArgs({this.key, required this.date});

  final _i14.Key? key;

  final DateTime date;

  @override
  String toString() {
    return 'ScheduleRouteArgs{key: $key, date: $date}';
  }
}

/// generated route for
/// [_i10.ServicesScreen]
class ServicesRoute extends _i13.PageRouteInfo<void> {
  const ServicesRoute({List<_i13.PageRouteInfo>? children})
    : super(ServicesRoute.name, initialChildren: children);

  static const String name = 'ServicesRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i10.ServicesScreen();
    },
  );
}

/// generated route for
/// [_i11.SettingsScreen]
class SettingsRoute extends _i13.PageRouteInfo<void> {
  const SettingsRoute({List<_i13.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i11.SettingsScreen();
    },
  );
}

/// generated route for
/// [_i12.VolunteersScreen]
class VolunteersRoute extends _i13.PageRouteInfo<void> {
  const VolunteersRoute({List<_i13.PageRouteInfo>? children})
    : super(VolunteersRoute.name, initialChildren: children);

  static const String name = 'VolunteersRoute';

  static _i13.PageInfo page = _i13.PageInfo(
    name,
    builder: (data) {
      return const _i12.VolunteersScreen();
    },
  );
}
