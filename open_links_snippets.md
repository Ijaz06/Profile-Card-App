# Opening the email app and a web link

## Flutter (package: url_launcher)
```dart
import 'package:url_launcher/url_launcher.dart';

Future<void> openEmail() async {
  final uri = Uri(scheme: 'mailto', path: 'you@example.com', query: 'subject=Hello');
  if (!await launchUrl(uri)) { /* show a SnackBar: no email app found */ }
}

Future<void> openLinkedIn() async {
  final uri = Uri.parse('https://www.linkedin.com/in/your-profile');
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
```
Android 11+: add this inside <manifest> in android/app/src/main/AndroidManifest.xml, or the links may not open:
```xml
<queries>
  <intent><action android:name="android.intent.action.SENDTO" /><data android:scheme="mailto" /></intent>
  <intent><action android:name="android.intent.action.VIEW" /><data android:scheme="https" /></intent>
</queries>
```

## React Native (Expo)
```js
import { Linking, Alert } from 'react-native';
const openEmail = () => Linking.openURL('mailto:you@example.com?subject=Hello').catch(() => Alert.alert('No email app found'));
const openLinkedIn = () => Linking.openURL('https://www.linkedin.com/in/your-profile');
```

## Android (Kotlin)
```kotlin
val email = Intent(Intent.ACTION_SENDTO, Uri.parse("mailto:you@example.com"))
try { startActivity(email) } catch (e: ActivityNotFoundException) { /* show a message */ }
startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://www.linkedin.com/in/your-profile")))
```
Use your own email and profile link; never commit passwords or keys.
