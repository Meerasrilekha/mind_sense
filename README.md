# MindSense - Psychological Wellness Tracker

A Flutter application for tracking daily psychological wellness with insights and analytics.

## Features

- **Onboarding**: 3-slide introduction with theme toggle
- **Dashboard**: Today's risk score, mini charts, and navigation
- **Daily Log**: Comprehensive form for mood, sleep, stress, and habits
- **AI Insights**: Mock AI-generated recommendations after logging
- **History**: Calendar view of past entries
- **Analytics**: Charts and statistics for trends
- **Settings**: Theme, accessibility, and data management

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd mind_sense
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run -d chrome  # For web
   flutter run            # For mobile device/emulator
   ```

## Dependencies

- `fl_chart`: For charts and graphs
- `provider`: For state management

## Architecture

- **Models**: Data structures (WellnessEntry)
- **Providers**: State management (WellnessProvider)
- **Screens**: UI components for each screen
- **Widgets**: Reusable UI components

## Accessibility

- Readable font sizes (min 14sp)
- Color contrast compliant
- Semantic labels for screen readers
- High contrast mode option

## Mock Data

The app includes 14 days of mock data for demonstration. All data is stored in-memory and resets on app restart.

## Future Enhancements

- Backend integration for data persistence
- Real AI model for insights
- Push notifications for reminders
- Export functionality
- Multi-language support

## Screenshots

(Add screenshots here when available)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit changes
4. Push to branch
5. Create Pull Request

## License

This project is licensed under the MIT License.
