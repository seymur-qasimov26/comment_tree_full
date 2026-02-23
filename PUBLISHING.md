# Publishing Guide for Comment Tree Full

This guide will help you publish the `comment_tree_full` package to pub.dev.

## Pre-Publishing Checklist

Before publishing, ensure you have completed the following:

### 1. Update Package Information

- [ ] Update `pubspec.yaml` with correct version number
- [ ] Update `pubspec.yaml` with your GitHub repository URL
- [ ] Update `pubspec.yaml` with your homepage URL
- [ ] Ensure description is clear and concise (60-180 characters)

### 2. Documentation

- [ ] Complete README.md with examples
- [ ] Add CHANGELOG.md with version history
- [ ] Include LICENSE file (MIT recommended)
- [ ] Create example app in `example/` directory
- [ ] Add inline documentation to all public APIs

### 3. Code Quality

- [ ] Run `flutter analyze` and fix all issues
- [ ] Run `flutter test` and ensure all tests pass
- [ ] Format code with `dart format .`
- [ ] Ensure no TODO or FIXME comments in production code

### 4. Package Structure

```
comment_tree_full/
├── lib/
│   ├── comment_tree_full.dart (main export file)
│   └── src/
│       ├── models/
│       ├── widgets/
│       └── utils/
├── example/
│   ├── lib/
│   │   └── main.dart
│   └── pubspec.yaml
├── test/
├── CHANGELOG.md
├── LICENSE
├── README.md
├── README_TR.md (Turkish)
└── pubspec.yaml
```

## Publishing Steps

### Step 1: Verify Package

Run the following command to check if your package is ready:

```bash
flutter pub publish --dry-run
```

This will validate your package without actually publishing it.

### Step 2: Fix Any Issues

Address any warnings or errors from the dry-run:

- Missing documentation
- Invalid pubspec.yaml
- Missing files
- Code analysis issues

### Step 3: Publish to pub.dev

Once the dry-run is successful:

```bash
flutter pub publish
```

You'll be asked to confirm. Type 'y' to proceed.

### Step 4: Verify Publication

After publishing:

1. Visit https://pub.dev/packages/comment_tree_full
2. Check that all information is correct
3. Verify examples are displayed properly
4. Test installation in a new project

## Version Management

Follow [Semantic Versioning](https://semver.org/):

- **MAJOR** version (1.0.0): Breaking changes
- **MINOR** version (0.1.0): New features, backwards compatible
- **PATCH** version (0.0.1): Bug fixes, backwards compatible

### Example Version History

```
0.1.0 - Initial release
0.1.1 - Bug fixes
0.2.0 - Added new features
1.0.0 - First stable release
```

## Updating the Package

When releasing a new version:

1. Update version in `pubspec.yaml`
2. Update `CHANGELOG.md` with changes
3. Commit changes to git
4. Create a git tag: `git tag v0.1.1`
5. Push tag: `git push origin v0.1.1`
6. Run `flutter pub publish`

## Common Issues

### Issue: "Package validation failed"

**Solution**: Run `flutter pub publish --dry-run` and fix reported issues.

### Issue: "Missing documentation"

**Solution**: Add dartdoc comments to all public APIs:

```dart
/// A widget that displays a comment tree.
///
/// Example:
/// ```dart
/// CommentTreeWidget(
///   comments: myComments,
///   config: myConfig,
/// )
/// ```
class CommentTreeWidget extends StatefulWidget {
  // ...
}
```

### Issue: "Invalid homepage URL"

**Solution**: Ensure the URL in `pubspec.yaml` is valid and accessible.

### Issue: "Package name already exists"

**Solution**: Choose a different package name in `pubspec.yaml`.

## Best Practices

1. **Test thoroughly** before publishing
2. **Keep dependencies minimal** - only include what's necessary
3. **Document everything** - users should understand how to use your package
4. **Respond to issues** - maintain your package after publishing
5. **Follow Flutter guidelines** - https://dart.dev/guides/libraries/create-library-packages
6. **Use semantic versioning** - makes it easier for users to upgrade
7. **Keep examples updated** - ensure they work with the latest version

## Maintenance

After publishing:

- Monitor issues on GitHub
- Respond to questions on pub.dev
- Keep dependencies updated
- Release bug fixes promptly
- Plan new features based on user feedback

## Resources

- [Pub.dev Publishing Guide](https://dart.dev/tools/pub/publishing)
- [Package Layout Conventions](https://dart.dev/tools/pub/package-layout)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Package Development](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)

## Support

For help with publishing:

- [Pub.dev Help](https://pub.dev/help)
- [Flutter Discord](https://discord.gg/flutter)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
