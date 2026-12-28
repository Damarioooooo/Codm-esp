#pragma once

struct ESPConfig {
    bool showBoxes = true;
    bool showNames = true;
    bool showDistance = true;
    bool showHealthBars = true;
    bool showTeamColors = true;
    bool showVisibilityState = true;
    float boxWidthToHeight = 0.42f;
    float lineWidth = 2.0f;
    float maxDistanceMeters = 250.0f;
};
