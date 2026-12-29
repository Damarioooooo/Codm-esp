#include <stddef.h>

/*
 * Minimal standalone iOS dynamic library.
 * This library exposes a small API for an app that the developer owns.
 * It does not inspect or modify another process.
 */

__attribute__((visibility("default")))
const char *SamplePluginVersion(void) {
    return "1.0.0";
}

__attribute__((visibility("default")))
int SamplePluginAdd(int left, int right) {
    return left + right;
}


