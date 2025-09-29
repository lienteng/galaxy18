# galaxy18

galaxy18

## Getting Started

keytool -list -v -keystore /Users/ananapha.it.dev/ananapha_doc/galaxy18/galaxy18_android_keystore/saranpol_galaxy18.jks -alias Galaxy18

## check SHA-1 of debug/release key

keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

## generate SHA-1 and SHA-256 using this command:

keytool -list -v \
 -keystore /Users/ananapha.it.dev/ananapha_doc/galaxy18/galaxy18_android_keystore/anannapha_galaxy18.jks \
 -alias anannapha_galaxy18 \
 -storepass galaxy18 \
 -keypass galaxy18
