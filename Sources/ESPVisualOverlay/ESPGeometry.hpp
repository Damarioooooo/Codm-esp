#pragma once

struct ESPRect { float x; float y; float width; float height; };

ESPRect ESPMakePlayerRect(float centerX, float feetY, float height, float widthToHeight);
float ESPClamp(float value, float minimum, float maximum);
