# R8 rules for release builds. AGP's default rules (proguard-android-optimize.txt) already keep what
# saved settings need (enum values/valueOf), and every library brings its own rules, so add one here
# only for something R8 can't see, and say what.

# Shared logs and crash traces are read without a mapping file, so names stay as they are.
-dontobfuscate

# Names alone aren't enough: R8 also merges classes and inlines methods, which moves our code into
# other classes (a ProtoException was logged as zxing's WriterException). Unused code still goes and
# libraries are still optimized. Line numbers in a trace are R8's own: only the build's mapping.txt
# turns them back into source lines.
-keep,allowshrinking class club.touchtech.openmemeband.** { *; }
