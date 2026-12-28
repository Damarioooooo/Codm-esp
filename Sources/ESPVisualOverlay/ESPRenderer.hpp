#import <UIKit/UIKit.h>
#include <vector>
#include "ESPPlayer.hpp"
#include "ESPConfig.hpp"

@interface ESPRenderer : NSObject
- (void)drawPlayers:(const std::vector<ESPPlayer>&)players
             config:(const ESPConfig&)config
          inContext:(CGContextRef)context
               size:(CGSize)size;
@end
