#include "ESPGeometry.hpp"

float ESPClamp(float value, float minimum, float maximum) {
    if (value < minimum) return minimum;
    if (value > maximum) return maximum;
    return value;
}

ESPRect ESPMakePlayerRect(float centerX, float feetY, float height, float widthToHeight) {
    const float safeHeight = height > 1.0f ? height : 1.0f;
    const float safeRatio = widthToHeight > 0.05f ? widthToHeight : 0.42f;
    const float width = safeHeight * safeRatio;
    return { centerX - width * 0.5f, feetY - safeHeight, width, safeHeight };
}
