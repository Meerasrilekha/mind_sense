# TODO: Fix Dart Errors and Warnings in Flutter Project

## Information Gathered
- Ran `flutter analyze` and identified several errors and warnings:
  - Type errors: `int` cannot be assigned to `double` for parameters like `EdgeInsets`, `fontSize`, `size`, etc.
  - Deprecated members: `WillPopScope`, `value` in TextFormField (though code uses `initialValue`), `activeColor` in Switch.
  - Undefined named parameter: `semanticLabel` in IconButton.
  - Unused local variable: `isDark` in `_buildNavButton`.
  - Info: `child` argument should be last (may be false positive).
- Files affected: `analytics_screen.dart`, `dashboard_screen.dart`, `insights_screen.dart`, `log_form_screen.dart`, `onboarding_screen.dart`, `settings_screen.dart`.

## Plan
1. Fix type mismatches: Change `int` literals to `double` for `EdgeInsets`, `TextStyle.fontSize`, `Icon.size`, `SizedBox.height`, `CircularProgressIndicator.strokeWidth`, `LineChartBarData.barWidth`.
2. Remove unused variable `isDark` in `dashboard_screen.dart`.
3. Replace `semanticLabel` with `tooltip` in `insights_screen.dart`.
4. Remove deprecated `activeColor` from Switch in `onboarding_screen.dart`.
5. Replace deprecated `WillPopScope` with `PopScope` in `log_form_screen.dart` and adjust logic (remove async pop prevention for simplicity).
6. Ensure all changes maintain functionality.

## Dependent Files to Edit
- `lib/screens/analytics_screen.dart`
- `lib/screens/dashboard_screen.dart`
- `lib/screens/insights_screen.dart`
- `lib/screens/log_form_screen.dart`
- `lib/screens/onboarding_screen.dart`
- `lib/screens/settings_screen.dart`

## Followup Steps
- Run `flutter analyze` again to verify all issues are resolved.
- Test the app to ensure no runtime errors.
- If new errors appear, address them.
