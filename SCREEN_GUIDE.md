# Scholar Path - Screen Flow Guide

## 📱 Application Flow

```
Splash Screen (3 seconds)
    ↓
Login Screen
    ↓
Main Screen (Bottom Navigation)
    ├── Home Tab
    ├── Statistics Tab
    ├── Notifications Tab
    └── Profile Tab
```

## 🎨 Screen Details

### 1. Splash Screen
**Duration**: 3 seconds
**Elements**:
- Large circular gradient icon (blue to purple)
- "Scholar Path" title (36px, bold, white)
- "Your Academic Journey" subtitle (16px, gray)
- Fade-in animations
- Cosmic gradient background

**Navigation**: Auto-navigates to Login Screen

---

### 2. Login Screen
**Purpose**: User authentication
**Elements**:
- Circular gradient icon (100px)
- "Welcome Back" title
- "Sign in to continue your journey" subtitle
- Email input field with validation
- Password input field with validation
- "Sign In" button (yellow)
- "Forgot Password?" link

**Validation Rules**:
- Email must contain @
- Password minimum 6 characters

**Navigation**: → Main Screen (after successful login)

---

### 3. Main Screen - Home Tab
**Purpose**: Dashboard overview
**Elements**:

**Header**:
- "Welcome, Scholar" title
- User full name subtitle

**Three Large Cards** (140px height each):

1. **Lycée Card** (Purple gradient)
   - Icon: School/Education
   - Title: "Lycée"
   - Subtitle: "High School Records"

2. **Université Card** (Cyan gradient)
   - Icon: University building
   - Title: "Université"
   - Subtitle: "University Management"

3. **Statistiques Card** (Pink gradient)
   - Icon: Bar chart
   - Title: "Statistiques"
   - Subtitle: "Academic Analytics"

**Current Trajectory Section**:
- Title: "Current Trajectory"
- Three circular progress indicators:
  - GPA (3.8/4.0) - Cyan
  - Academic Score (16.4/20) - Yellow
  - Progress (78.5%) - Purple

---

### 4. Main Screen - Statistics Tab
**Purpose**: Academic performance visualization
**Elements**:

**GPA Evolution Chart**:
- Line chart showing 6 months of data
- Smooth curved line
- Gradient fill below line
- Interactive data points
- X-axis: Months (Jan-Jun)
- Y-axis: GPA (0-4.0)

**Subject Performance Section**:
- List of subjects with horizontal progress bars
- Subject name on left
- Percentage on right (yellow)
- Progress bar (yellow) on gray background
- Example subjects:
  - Mathematics: 92.5%
  - Physics: 80.0%
  - Computer Science: 95.0%
  - English: 77.5%

---

### 5. Main Screen - Notifications Tab
**Purpose**: Academic alerts and updates
**Elements**:

**Notification Cards** (Glassmorphic):
Each notification contains:
- Colored icon (left) - based on type
- Title (bold white)
- Message (gray)
- Time stamp (e.g., "2h ago")

**Notification Types**:
1. **Grade** (Yellow icon)
   - "New Grade Available"
   - Grade posting alerts

2. **Exam** (Cyan icon)
   - "Exam Reminder"
   - Upcoming exam notifications

3. **Assignment** (Purple icon)
   - "Assignment Deadline"
   - Due date reminders

---

### 6. Main Screen - Profile Tab
**Purpose**: User profile and settings
**Elements**:

**Header**:
- Large circular avatar (100px) with gradient
- User full name (24px, bold)
- Academic level (16px, gray)

**Information Card** (Glassmorphic):
- Email address with icon
- GPA with icon
- Academic score with icon
- Dividers between rows

**Settings Card** (Glassmorphic):
- "Settings" title
- Dark Mode (always enabled, check icon)
- Notifications (chevron right)
- Privacy (chevron right)

**Logout Button**:
- Full width
- Red theme
- Semi-transparent background

---

### 7. Bottom Navigation
**Position**: Bottom of screen
**Style**: Floating glassmorphic card with rounded corners
**Items** (4 tabs):

1. **Home**
   - Icon: House
   - Active: Filled icon, cyan color
   - Inactive: Outlined icon, gray color

2. **Statistics**
   - Icon: Bar chart
   - Active: Filled icon, cyan color
   - Inactive: Outlined icon, gray color

3. **Notifications**
   - Icon: Bell
   - Active: Filled icon, cyan color
   - Inactive: Outlined icon, gray color

4. **Profile**
   - Icon: Person
   - Active: Filled icon, cyan color
   - Inactive: Outlined icon, gray color

**Animation**: Smooth fade transition between tabs

---

## 🎨 Design Specifications

### Spacing
- Screen padding: 20px
- Card margin bottom: 16-20px
- Section spacing: 30px
- Element spacing: 8-16px

### Border Radius
- Cards: 20-24px
- Buttons: 16-20px
- Input fields: 16px
- Avatar: Circle (50%)

### Shadows
- Blur radius: 20px
- Offset: (0, 10)
- Opacity: 0.2-0.3

### Glassmorphism Effect
- Backdrop blur: 10px
- White overlay: 10% opacity on top, 5% on bottom
- Border: 1px white at 10% opacity

### Animations
- Fade duration: 300-800ms
- Slide duration: 300ms
- All at 60fps

---

## 🎯 User Flow Examples

### First Time User
1. Open app → Splash Screen (3s)
2. Auto-navigate to Login Screen
3. Enter email and password
4. Tap "Sign In"
5. Navigate to Home Tab
6. Explore the three main cards
7. View Current Trajectory metrics

### Returning User
1. Open app → Splash Screen (3s)
2. Auto-login if remembered
3. Directly to Home Tab
4. Check notifications badge
5. Switch to Notifications Tab
6. Read new notifications

### Checking Performance
1. Navigate to Statistics Tab
2. View GPA evolution chart
3. Scroll down to see subject performance
4. Analyze progress bars

### Managing Profile
1. Navigate to Profile Tab
2. View personal information
3. Check settings options
4. Tap Logout to sign out

---

## 📊 Sample Data Included

### Student Profile
- Name: John Scholar
- Email: john.scholar@email.com
- Level: University - Year 2
- GPA: 3.8/4.0
- Score: 16.4/20
- Progress: 78.5%

### Grades (4 subjects)
- Mathematics: 18.5/20 (92.5%)
- Physics: 16.0/20 (80.0%)
- Computer Science: 19.0/20 (95.0%)
- English: 15.5/20 (77.5%)

### Notifications (3 items)
- New grade posted (2h ago)
- Exam reminder (5h ago)
- Assignment deadline (1d ago)

---

## 🎨 Color Usage Guide

### Primary Cyan (#00D4FF)
- Active navigation items
- Primary buttons
- Chart lines
- Progress indicators
- Icon backgrounds

### Secondary Purple (#6C63FF)
- Card gradients
- Secondary actions
- Progress indicators
- Decorative elements

### Accent Yellow (#FFD600)
- CTA buttons
- Important metrics
- Grade highlights
- Action items

### Background Dark (#07142A)
- App background
- Screen backgrounds
- Deep shadows

### Card Navy (#0F2240)
- Card backgrounds
- Input fields
- Bottom navigation
- Elevated surfaces

---

## ✨ Animation Details

### Splash Screen
- Logo: Fade in + scale (800ms)
- Title: Fade up (800ms, delay 300ms)
- Subtitle: Fade up (800ms, delay 500ms)

### Login Screen
- All elements: Sequential fade up (100ms intervals)

### Home Screen Cards
- Staggered fade up (100ms delay between cards)

### Tab Transitions
- Fade transition (300ms)
- Smooth cross-fade between screens

### Progress Indicators
- Animated fill on load
- Smooth rotation
- Value counting animation

---

This guide provides a complete visual reference for the Scholar Path application!
