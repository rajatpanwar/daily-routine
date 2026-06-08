# Daily Routine Reminder App - Installation & Setup Guide

## 📱 About the App
A comprehensive Flutter Android app that sends daily notifications for your routine activities including medicines, meals, gym, water reminders, and custom events.

## ✨ Features Implemented

### 1. **User Authentication**
   - Sign up with email, password, and optional phone number
   - Secure login system
   - User session persistence

### 2. **Medicine Reminders**
   - Add medicine reminders with disease/condition information
   - Specify time and days for each medicine
   - Get notified with medicine name and disease info

### 3. **Meal Reminders**
   - Breakfast reminder
   - Lunch reminder
   - Dinner reminder
   - Customizable times

### 4. **Gym & Protein Reminders**
   - Gym workout reminders
   - Protein reminder (1 hour before gym)
   - Set time and days

### 5. **Water Intake Reminder**
   - Office water reminders every 20/30/45/60 minutes
   - Pause during meal times (1 hour duration)
   - Configurable intervals

### 6. **Alcohol/Special Events**
   - Add one-time reminders for specific dates
   - Perfect for scheduled drinking or special events

### 7. **Smart Pause Logic**
   - Water reminders automatically pause during lunch/dinner
   - Configurable meal times
   - Prevents notification spam during meals

### 8. **User-Friendly Interface**
   - Clean Material Design UI
   - Dashboard showing today's reminders
   - Easy reminder setup with emoji indicators
   - Toggle reminders on/off
   - View reminder details

## 📦 Installation Instructions

### Prerequisites
- Android phone with Android 5.0 or higher
- USB cable (for connecting to PC)
- OR USB debugging enabled for wireless transfer

### Step 1: Get the APK File
The APK file is located at:
```
C:\Users\Rajat Panwar\flutterproject\flutter_application_1\build\app\outputs\flutter-apk\app-release.apk
```

### Step 2: Transfer APK to Your Phone

**Option A: Using USB Cable**
1. Connect your Android phone to your PC with USB cable
2. Enable USB Debugging on your phone:
   - Settings → Developer Options → USB Debugging
3. Copy the APK file to your phone using file explorer
4. Navigate to the file on your phone and tap to install

**Option B: Using Cloud Transfer**
1. Upload the APK to Google Drive, OneDrive, or email it to yourself
2. Download it on your Android phone
3. Open the downloaded file and install

**Option C: Using Flutter CLI (Recommended)**
```bash
cd C:\Users\Rajat Panwar\flutterproject\flutter_application_1
flutter install build/app/outputs/flutter-apk/app-release.apk
```

### Step 3: Install the App
1. When prompted on your phone, tap "Install"
2. Wait for installation to complete
3. Tap "Open" to launch the app

## 🚀 Getting Started

### First Launch
1. Tap "Sign Up" to create an account
   - Enter your name
   - Enter email (use a unique email)
   - Create a password
   - Confirm password
   - (Optional) Add phone number

2. After signup, you'll be logged in automatically

### Adding Your First Reminder

1. **Tap the "+" button** (floating action button) at the bottom right

2. **Select Reminder Type:**
   - 💊 **Medicine** - For medications with disease info
   - 🍳 **Breakfast** - Morning meal
   - 🍽️ **Lunch** - Noon meal
   - 🍴 **Dinner** - Evening meal
   - 💪 **Gym** - Workout time
   - 🥤 **Protein** - Pre-workout protein
   - 💧 **Water** - Stay hydrated
   - 🍻 **Alcohol** - Special drink events
   - ⏰ **Custom** - Any other reminder

3. **Enter Details:**
   - **Title:** Name of the reminder (e.g., "Aspirin")
   - **Description:** Additional details (optional)
   - **Time:** Select time using time picker
   - **Days:** Select which days to repeat:
     - For recurring: Select Sunday-Saturday
     - For one-time: Select a specific date (alcohol type)

4. **Special Options:**
   - **For Medicine:** Enter disease/condition name
   - **For Water:** 
     - Set interval (15, 20, 30, 45, 60 minutes)
     - Check "Pause during meal times" to skip during lunch/dinner
   - **For Alcohol:** Select a specific date for one-time reminder

5. **Tap "Save Reminder"**

## 📋 Example Setup

### Morning Routine
```
Time: 7:00 AM
- Medicine (Aspirin for Headache)
- Breakfast reminder

Time: 7:30 AM  
- Protein shake reminder
- Gym reminder
```

### Work Hours
```
Time: 9:00 AM - 5:00 PM
- Water reminders every 20 minutes
- (Automatically pauses during lunch 12:00-1:00 PM)
```

### Afternoon/Evening
```
Time: 12:00 PM
- Lunch reminder

Time: 6:00 PM
- Medicine (second dose)

Time: 7:00 PM
- Dinner reminder
```

## 🎯 Managing Reminders

### View All Reminders
- Go to Home screen
- Scroll to see all reminders for today
- Pull down to refresh

### Toggle Reminder On/Off
- On the home screen, swipe right on any reminder
- Tap the toggle switch to enable/disable

### View Reminder Details
- Tap on any reminder in the list
- View all details including:
  - Type and time
  - Repeat schedule
  - Special notes
  - Status (Active/Inactive)

### Delete a Reminder
- View reminder details
- Tap the trash icon at the top right
- Confirm deletion

## 📱 Phone Permissions

The app requires these Android permissions:
- **POST_NOTIFICATIONS** - To send notifications
- **INTERNET** - For potential cloud features
- **SCHEDULE_EXACT_ALARM** - For precise reminder timing

When you first launch the app or add a water reminder, you may be asked to grant these permissions. **Tap "Allow"** to enable reminders.

## ⚠️ Troubleshooting

### Reminders Not Working
1. **Check Notification Settings:**
   - Settings → Apps → Daily Reminder → Notifications → Toggle "Allow notifications"
   
2. **Check Battery Optimization:**
   - Settings → Battery → Battery optimization → Find "Daily Reminder"
   - Select "Not optimized" (or remove from optimization)

3. **Check Do Not Disturb:**
   - Ensure app isn't muted in Do Not Disturb mode

4. **Restart the App:**
   - Close and reopen the Daily Reminder app

### Can't Login
- Verify you entered the correct email and password
- Ensure you've completed signup first

### App Crashes on Startup
- Clear app cache: Settings → Apps → Daily Reminder → Storage → Clear Cache
- Uninstall and reinstall the app

## 📞 Support

For issues or feature requests, check:
1. Android app is updated to latest version
2. Your phone has enough storage space
3. Your Android version is 5.0 or higher

## 🎨 Customization Tips

### Best Times to Set Reminders
- **Medicine:** Align with your actual medicine schedule
- **Water:** Every 20-30 minutes during work hours
- **Meals:** 30 minutes before eating (if you prefer early notice)
- **Gym:** 1 hour before your workout (for protein)

### Recurring vs One-Time
- **Recurring:** Select specific days (Mon, Tue, etc.) for daily/weekly routines
- **One-Time:** Use alcohol reminder type for special events or dates

## 🔐 Data Privacy

All your reminder data is stored locally on your phone:
- No cloud storage (by default)
- No data shared with servers
- Your privacy is protected

## 🎉 You're All Set!

Start using the Daily Reminder app to stay on top of your daily routine. Enjoy better health and productivity!

---

**Version:** 1.0.0
**Last Updated:** June 2026
