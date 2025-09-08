# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Development Commands

### Running the Application
```bash
# Open the application in your default browser
open index.html

# Serve locally with Python (if available)
python3 -m http.server 8000
# Then visit http://localhost:8000

# Serve locally with Node.js (if http-server is installed)
npx http-server -p 8000
```

### Version Control
```bash
# Check git status
git status

# View recent commits
git --no-pager log --oneline -10

# Add and commit changes
git add .
git commit -m "Description of changes"

# Push to remote
git push origin main
```

### Testing and Validation
```bash
# Open index.html in multiple browsers for testing
open -a "Google Chrome" index.html
open -a "Safari" index.html
open -a "Firefox" index.html

# Validate HTML (if html5validator is available)
html5validator index.html

# Check for JavaScript errors in browser console
# Open browser dev tools (F12) and check Console tab
```

## Code Architecture

### Application Structure
This is a **single-page application (SPA)** built with vanilla JavaScript, HTML, and CSS. The entire application is contained within a single `index.html` file using an embedded architecture pattern.

### Key Components

#### Data Layer
- **Storage**: Uses `localStorage` for client-side persistence
- **Data Structure**: Array of card objects with `front`, `back`, and `created` properties
- **State Management**: Global `cards` array with save/render pattern

#### UI Components
- **Input Form**: Two-field form for creating flashcards (front/back)
- **Card Grid**: CSS Grid layout displaying all flashcards
- **Card Component**: Individual flashcard with flip functionality and delete button
- **Controls**: Export/Import buttons for data backup/restore

#### Core Functionality
1. **Card Management**: Add, delete, clear all cards
2. **Card Interaction**: Click-to-flip with visual state changes  
3. **Data Persistence**: Automatic localStorage saving after each operation
4. **Import/Export**: JSON file-based backup system using Blob API
5. **Keyboard Navigation**: Enter key support and accessibility features

### Styling Architecture
- **CSS Custom Properties**: Consistent theming with `--bg`, `--panel`, `--text`, etc.
- **Glassmorphism Design**: Modern glass-like visual effects with backdrop filters
- **Responsive Grid**: Auto-fitting card layout that adapts to screen size
- **Dark Theme**: Primary design uses dark colors with cyan/purple accents

### Event Handling Pattern
The application uses event delegation and closure patterns:
```javascript path=null start=null
// Each card maintains its own flipped state via closure
function render() {
  cards.forEach((card, index) => {
    let flipped = false; // Closure variable
    function flip() {
      flipped = !flipped;
      updateCard();
    }
  });
}
```

### Accessibility Features
- ARIA labels and roles for screen readers
- Keyboard navigation support (Enter, Space, Tab)
- Focus management after card creation
- Screen reader announcements for dynamic content

## Development Guidelines

### Making Changes to UI
- All styles are embedded in the `<style>` tag in the document head
- CSS custom properties are defined in `:root` for consistent theming
- Maintain the responsive grid layout when adding new UI elements

### Extending Functionality  
- New features should follow the save/render pattern for data consistency
- Use the existing `cards` array structure or extend card objects carefully
- Maintain localStorage compatibility when changing data structures

### File Structure Context
This is intentionally a single-file application for simplicity and portability. When making changes:
- Keep all code within `index.html`
- Maintain the embedded CSS and JavaScript structure
- Preserve the self-contained nature of the application

### Browser Compatibility
The app uses modern JavaScript features and CSS:
- ES6+ features (arrow functions, const/let, template literals)
- CSS Grid and Flexbox
- File API and Blob URLs
- localStorage API

Ensure new code maintains compatibility with modern browsers (Chrome 60+, Firefox 55+, Safari 12+).
