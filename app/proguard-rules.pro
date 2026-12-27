# R8 rules for release builds. AGP's default rules (proguard-android-optimize.txt) already keep what
# saved settings need (enum values/valueOf), and every library brings its own rules, so add one here
# only for something R8 can't see, and say what.

# Keep class and method names: shared logs and crash traces are read as they are. The app is open
# source, so shorter names would only save a little space.
-dontobfuscate
