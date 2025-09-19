# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application implementing Clean Architecture principles for currency service demonstration. The app demonstrates currency selection, currency amount handling, and mathematical operations with proper decimal precision.

## Development Commands

### Running the app
```bash
flutter run
```

### Building the app
```bash
# For Android
flutter build apk
flutter build appbundle

# For iOS
flutter build ios
```

### Testing
```bash
# Run all tests
flutter test

# Run a specific test file
flutter test test/widget_test.dart
```

### Code analysis and formatting
```bash
# Analyze code for issues
flutter analyze

# Format code
dart format .

# Check formatting without modifying files
dart format --set-exit-if-changed .
```

### Dependencies
```bash
# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Check outdated dependencies
flutter pub outdated
```

## Project Structure

The application follows Clean Architecture pattern with the following structure:

### Core Structure
- `lib/main.dart`: Application entry point
- `lib/app/app_initialization.dart`: App initialization logic
- `lib/di/service_locator.dart`: Dependency injection setup using get_it

### Clean Architecture Layers

#### Domain Layer (`lib/features/currency/domain/`)
- `entities/`: Core business objects (Currency, CurrencyAmount)
- `repositories/`: Repository interfaces
- `usecases/`: Business logic use cases (GetCurrentCurrency, SetCurrency, WatchCurrency)

#### Data Layer (`lib/features/currency/data/`)
- `datasources/`: Data source interfaces and implementations
- `repositories/`: Repository implementations
- `models/`: Data transfer objects (currently using entities directly)

#### Presentation Layer (`lib/features/currency/presentation/`)
- `pages/`: UI screens (CurrencyDemoPage)
- `widgets/`: Reusable UI components

### Core/Shared
- `lib/core/`: Shared core functionality
  - `errors/`: Custom exception classes
  - `usecases/`: Base use case interfaces
- `lib/shared/`: Shared utilities and extensions
- `lib/arch/`: Architecture components (storage abstractions, Result pattern, BLoC base classes)

### Dependencies
- `pubspec.yaml`: Project configuration with dependencies:
  - `get_it`: Dependency injection
  - `shared_preferences`: Local storage
  - `decimal`: Precise decimal calculations
  - `currency_text_input_formatter`: Currency input formatting
  - `equatable`: Value equality
  - `intl`: Internationalization
  - `flutter_bloc`: State management using BLoC pattern
  - `loader_overlay`: Loading indicators and overlays
  - Flutter SDK requirement: ^3.8.1

## Architecture Notes

The app implements Clean Architecture with:

### Key Features
- Currency selection (UAH, USD)
- Precise decimal-based currency amount calculations
- Currency amount formatting and display
- Mathematical operations on currency amounts
- Persistent currency preference storage

### Architecture Principles
- **Separation of Concerns**: Each layer has distinct responsibilities
- **Dependency Inversion**: Dependencies point inward toward the domain
- **Use Cases**: Business logic encapsulated in specific use cases
- **Repository Pattern**: Data access abstraction
- **Dependency Injection**: Managed by get_it service locator
- **Railway-Oriented Programming**: Error handling using Result pattern for predictable error flows

### Data Flow
1. UI calls use cases
2. Use cases interact with repositories
3. Repositories use data sources
4. Data sources handle storage/API calls

### Key Components
- **Currency Entity**: Enum with currency properties (symbol, code, decimal places)
- **CurrencyAmount Entity**: Value object for monetary amounts with operations
- **CurrencyRepository**: Manages currency state and persistence
- **Use Cases**: GetCurrentCurrency, SetCurrency, WatchCurrency
- **Dependency Injection**: Configured in service_locator.dart
- **Result Pattern**: Railway-oriented programming for error handling (`lib/arch/domain/result/result.dart`)

### Error Handling Strategy
The app uses a hybrid approach for error handling:
- **Result Pattern**: Used in data layer operations (e.g., `getCurrency()`) for functional error handling
- **Traditional Exceptions**: Used in domain/presentation layers where appropriate
- **Graceful Fallbacks**: Default values (e.g., default currency) when data operations fail

## BLoC Architecture Components

The app includes a comprehensive BLoC architecture framework located in `lib/arch/bloc/`:

### Base Classes
- **BaseBloc<Event, State, SR>**: Foundation for all Bloc classes with built-in progress tracking, failure handling, and single result (SR) support
- **BaseCubit<State, SR>**: Foundation for all Cubit classes with similar capabilities

### Mixins
- **SingleResultBlocMixin/SingleResultCubitMixin**: Handle one-time results (navigation, alerts, etc.)
- **ProgressStreamMixin**: Manages loading states and progress indicators
- **FailureStreamMixin**: Centralizes error/failure handling across the app
- **BlocBuildersMixin**: Provides utility methods for building UI components

### Core Components
- **AppBlocObserver**: Global observer for debugging and monitoring BLoC events
- **StreamListener**: Custom stream listening utilities
- **BlocTypedefs**: Type definitions for consistency across BLoC implementations

### Domain Models
- **BaseProgressState/DefaultProgressState**: Progress state management (`lib/arch/domain/progress_state/`)
- **Failure**: Base failure class for error handling (`lib/arch/domain/failure/`)
- **ApiFailure/CanceledRequestFailure**: Specific failure types for network operations

## BLoC/Cubit Implementation Guide

### State Management Rules

The project uses a specific BLoC architecture pattern with strict conventions that must be followed:

#### 1. BLoC Structure Components

All BLoC implementations require exactly four components:

1. **State** (`*_state.dart`): Freezed data class representing the current state
2. **Event** (`*_event.dart`): Freezed sealed class for all possible events
3. **Single Results** (`*_sr.dart`): Freezed sealed class for one-time results (dialogs, navigation)
4. **BLoC** (`*_bloc.dart`): The main BLoC class extending BaseBloc

#### 2. BLoC Implementation Rules

**✅ Correct BLoC Structure:**
```dart
// State - Single data class with all required fields
@freezed
abstract class CurrencyBlocState with _$CurrencyBlocState {
  const factory CurrencyBlocState({
    required CurrencyAmount amount,  // Use domain entities in state
  }) = _CurrencyBlocState;
}

// Events - Sealed class with all possible events
@freezed
class CurrencyBlocEvent with _$CurrencyBlocEvent {
  const factory CurrencyBlocEvent.init() = InitEvent;
  const factory CurrencyBlocEvent.setCurrency(Currency currency) = SetCurrencyEvent;
  const factory CurrencyBlocEvent.updateAmount(String amount) = UpdateAmountEvent;
  // ... more events
}

// Single Results - For one-time actions
@freezed
abstract class CurrencyBlocSR with _$CurrencyBlocSR {
  const factory CurrencyBlocSR.showOperationResult({
    required CurrencyAmount result,
    required String operation,
  }) = _ShowOperationResult;

  const factory CurrencyBlocSR.initFields(String value) = _InitFieldsSR;
}

// BLoC - Extends BaseBloc (not BaseCubit)
class CurrencyBloc extends BaseBloc<CurrencyBlocEvent, CurrencyBlocState, CurrencyBlocSR> {
  CurrencyBloc() : super(CurrencyBlocState(amount: CurrencyAmount.empty())) {
    on<InitEvent>(_onInit);
    on<SetCurrencyEvent>(_onSetCurrency);
    // Register all event handlers
  }

  // Use addSr() for single results
  void _onInit(InitEvent event, Emitter<CurrencyBlocState> emit) {
    // Business logic
    addSr(CurrencyBlocSR.initFields(value));
  }

  // Use onFailure() for error handling
  void _onSetCurrency(SetCurrencyEvent event, Emitter<CurrencyBlocState> emit) {
    try {
      // Business logic
    } catch (e) {
      onFailure(MyFailure());
    }
  }
}
```

#### 3. Screen Integration Rules

**✅ Correct Screen Pattern:**
```dart
class MyPageState extends BaseState<MyBlocState, MyBloc, MyBlocSR, MyPage> {
  @override
  MyBloc createBloc() => MyBloc();  

  @override
  void onBlocCreated(BuildContext context, MyBloc bloc) {
    bloc.add(const MyBlocEvent.init());  // Initialize BLoC
    super.onBlocCreated(context, bloc);
  }

  @override
  void onSR(BuildContext context, MyBlocSR sr) {
    sr.when(
      showDialog: (message) {
        // Handle dialog display
      },
      initFields: (value) {
        // Initialize form fields
      },
    );
    super.onSR(context, sr);
  }

  @override
  void onFailure(BuildContext context, Failure failure) {
    // Handle errors (show snackbar, etc.)
    super.onFailure(context, failure);
  }

  @override
  Widget buildWidget(BuildContext context) {
    return BlocBuilder<MyBloc, MyBlocState>(
      builder: (context, state) {
        return YourWidget();
      },
    );
  }
}
```

#### 4. Widget Integration Rules

**✅ Correct Widget Event Dispatching:**
```dart
// In extracted widgets, use this pattern to dispatch events:
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _blocOf(context).add(MyEvent()),
      child: Text('Button'),
    );
  }

  // Helper method for accessing BLoC
  MyBloc _blocOf(BuildContext context) => context.read<MyBloc>();
}
```

### Key Patterns and Conventions

#### ❌ DON'T:
- Use `context.read<MyBloc>().add()` directly - use helper method `_blocOf(context)`
- Add BLoC instances to `getIt` service locator
- Use `emitSR()` or `emitFailure()` - these methods don't exist
- Create BLoC with manual `BlocProvider` - use `BaseState` pattern
- Mix state management approaches within one feature

#### ✅ DO:
- Use `addSr(MySR())` for single results
- Use `onFailure(MyFailure())` for error handling
- Use `blocOf(context).add()` in BaseState screens
- Use `_blocOf(context).add()` helper in extracted widgets
- Initialize BLoC in `onBlocCreated()` with init event if needed
- Handle single results in `onSR()` method
- Handle failures in `onFailure()` method

### State Design Principles

1. **Single Source of Truth**: Use domain entities in state (e.g., `CurrencyAmount` instead of separate `currency` and `amountText`)
2. **Immutability**: All state objects must be immutable (use Freezed)
3. **Type Safety**: Leverage strong typing throughout BLoC components
4. **Event-Driven**: All state changes must happen through events
5. **Clean Separation**: Keep UI concerns separate from business logic

### Architecture Flow

```
UI Event → BLoC Event → Business Logic → State Update → UI Rebuild
                    ↓
               Single Result → onSR() Handler → UI Action (Dialog/Navigation)
                    ↓
                 Failure → onFailure() Handler → Error Display
```

This pattern ensures predictable state management, proper error handling, and clean separation of concerns while maintaining the benefits of Clean Architecture.