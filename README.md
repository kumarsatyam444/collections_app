# Collections App - Flutter

A production-quality Flutter application showcasing an accordion-style Collections screen with smooth animations and responsive design. Fully compatible with Flutter Web.

## Features

✅ **Accordion Collections List** - Expand/collapse product collections with smooth animations
✅ **Responsive Design** - Works seamlessly on mobile and web platforms
✅ **Network Images** - Displays high-quality product images from Unsplash
✅ **Smart Image Overflow** - Shows "+N" overlay for additional images when collapsed
✅ **Single Expansion** - Only one collection can be expanded at a time
✅ **Smooth Animations** - Arrow rotation and content expansion with AnimatedRotation
✅ **Error Handling** - Gracefully handles image loading errors
✅ **Material Design 3** - Modern UI with rounded corners and elevation
✅ **Null Safety** - Fully null-safe code

## Folder Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   └── collections_screen.dart    # Main collections screen with state management
├── widgets/
│   └── collection_card.dart       # Reusable collection card widget
└── models/
    └── collection_model.dart      # Data model for collections
```

## Project Structure

- **main.dart**: Application entry point with MaterialApp configuration
- **collections_screen.dart**: StatefulWidget managing accordion state and collection data
- **collection_card.dart**: Reusable card widget for each collection with image grid
- **collection_model.dart**: Data model with null-safety support

## Getting Started

### Prerequisites
- Flutter SDK (latest version)
- Dart SDK (included with Flutter)

### Run Locally

1. **Clone or navigate to project directory:**
```bash
cd collections_app
```

2. **Get dependencies:**
```bash
flutter pub get
```

3. **Run on mobile emulator/device:**
```bash
flutter run
```

4. **Run on web (Chrome):**
```bash
flutter run -d chrome
```

## Building for Web

### Enable Web Support
```bash
flutter config --enable-web
```

### Build Web App
```bash
flutter build web
```

This creates an optimized production build in the `build/web/` directory.

## Deployment

### Option 1: GitHub Pages

1. Push code to GitHub repository
2. Enable GitHub Pages in repository settings
3. Set source to `gh-pages` branch
4. Build and push web build:

```bash
flutter build web
git add build/web/
git commit -m "Deploy web build"
git push
```

### Option 2: Netlify

1. Connect GitHub repository to Netlify
2. Set build command: `flutter build web`
3. Set publish directory: `build/web`
4. Deploy automatically on push

### Option 3: Vercel

1. Connect GitHub repository to Vercel
2. Framework: Other
3. Build command: `flutter build web`
4. Output directory: `build/web`
5. Deploy

## Key Implementation Details

### State Management
- Uses `StatefulWidget` with single `expandedIndex` variable
- Prevents multiple simultaneous expansions
- Automatic collapse when new card is tapped

### Animations
- `AnimatedRotation` for arrow direction toggle
- Smooth 300ms duration transitions
- Content visibility controlled by conditional rendering

### Image Handling
- Network images from Unsplash (men wearing shirts/t-shirts)
- Graceful error handling with fallback UI
- Loading indicators for better UX
- Rounded corners on all images

### Responsive Design
- Horizontal scroll for collapsed view (5 images max visible)
- 3-column grid for expanded view
- Adapts to different screen sizes
- Web-safe MaterialApp layout

## Performance Optimizations

- `NeverScrollableScrollPhysics` for nested GridView
- `shrinkWrap: true` to prevent layout issues
- Efficient image loading with proper error handling
- Minimal widget rebuilds with targeted state updates

## Browser Compatibility

- ✅ Chrome (Fully tested)
- ✅ Firefox
- ✅ Safari
- ✅ Edge

## Troubleshooting

### Images not loading
- Check internet connection
- Unsplash URLs may have CORS restrictions on some browsers
- Use alternative image CDN if needed

### Web app not scrolling
- Ensure MaterialApp uses proper layout
- Check for platform-specific imports

### Build errors
- Run `flutter clean` then `flutter pub get`
- Update Flutter: `flutter upgrade`

## Technical Stack

- **Language**: Dart
- **Framework**: Flutter (latest)
- **Design Pattern**: StatefulWidget with local state
- **Architecture**: Clean folder structure with separation of concerns
- **Image Source**: Unsplash API (free images)
- **Deployment**: Static hosting (GitHub Pages/Netlify/Vercel)

## Live Demo

Once deployed, access at:
- GitHub Pages: `https://[username].github.io/collections_app`
- Netlify: `https://[app-name].netlify.app`
- Vercel: `https://[app-name].vercel.app`

## Future Enhancements

- Add filters and search functionality
- Implement pagination for large collections
- Add animation for smooth height changes using AnimatedSize
- LocalStorage for user preferences
- Dark mode support
- Product detail page navigation

## License

MIT License - Feel free to use this project for learning and development.

## Author

Created as a production-quality Flutter assignment meeting all internship requirements.
