# Dart Explicit Lints

A collection of custom Dart linting rules designed to enforce stricter and more explicit programming patterns. This package helps make Dart a more verbose and safer language when handling `async` and `Future` types.

## Features

- **`no_async_closure_in_void_context`**: Prevents passing a function that returns a `Future` into a parameter expecting a `void Function()`. This avoids accidentally unawaited futures, unhandled exceptions, and race conditions where a callback's async work is forgotten by the caller.

## Getting started

Add the package to your `dev_dependencies` in `pubspec.yaml`:

```yaml
dev_dependencies:
  dart_explicit_lints: ^0.1.0
```

Enable the plugin in your `analysis_options.yaml`:

```yaml
analyzer:
  plugins:
    - dart_explicit_lints

plugins:
  dart_explicit_lints:
    diagnostics:
      no_async_closure_in_void_context: true
```

## Usage

When enabled, the analyzer will automatically flag async closures passed to void parameters:

```dart
// Bad: Passing an async closure to a void callback
class ElevatedButton {
    final void Function() onPressed;
    final Widget child;

    ElevatedButton({required this.onPressed, required this.child});
}

ElevatedButton(
    onPressed: () async {
        await doSomething();
    }, // LINT: Do not pass a function that returns a Future into a parameter expecting a void function.
    child: Text('Submit'),
);

// Good: The callback type should be explicitly updated to Future<void> Function() if possible.
class ElevatedButton {
    final Future<void> Function() onPressed;
    final Widget child;

    ElevatedButton({required this.onPressed, required this.child});
}

ElevatedButton(
    onPressed: () async {
        await doSomething();
    },
    child: Text('Submit'),
);
```
