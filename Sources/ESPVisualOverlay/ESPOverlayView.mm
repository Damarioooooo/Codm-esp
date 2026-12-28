#import "ESPOverlayView.hpp"
#import "ESPRenderer.hpp"
#include <vector>

@interface ESPOverlayView ()
@property(nonatomic, strong) ESPRenderer *renderer;
@property(nonatomic, assign) NSUInteger sceneIndex;
- (std::vector<ESPPlayer>)demoPlayersForSize:(CGSize)size;
@end

@implementation ESPOverlayView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.opaque = YES;
        self.backgroundColor = [UIColor colorWithRed:0.035 green:0.045 blue:0.065 alpha:1.0];
        self.renderer = [ESPRenderer new];
        self.sceneIndex = 0;
        self.userInteractionEnabled = YES;
    }
    return self;
}

- (void)cycleDemoScene {
    self.sceneIndex = (self.sceneIndex + 1) % 3;
    [self setNeedsDisplay];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self cycleDemoScene];
}

- (std::vector<ESPPlayer>)demoPlayersForSize:(CGSize)size {
    const float w = (float)size.width, h = (float)size.height;
    if (self.sceneIndex == 0) return {
        {"Alpha",w*.28f,h*.66f,150,34,92,0,true},
        {"Bravo",w*.57f,h*.72f,126,58,61,1,false},
        {"Charlie",w*.78f,h*.58f,174,81,28,2,true}
    };
    if (self.sceneIndex == 1) return {
        {"Delta",w*.20f,h*.70f,112,17,100,1,true},
        {"Echo",w*.48f,h*.62f,190,73,47,2,false},
        {"Foxtrot",w*.76f,h*.75f,138,119,76,0,true}
    };
    return {
        {"Golf",w*.35f,h*.74f,160,26,18,2,true},
        {"Hotel",w*.66f,h*.68f,145,44,84,1,false}
    };
}

- (void)drawRect:(CGRect)rect {
    [super drawRect:rect];
    CGContextRef context = UIGraphicsGetCurrentContext();
    if (!context) return;
    CGSize size = self.bounds.size;
    CGContextSetFillColorWithColor(context, self.backgroundColor.CGColor);
    CGContextFillRect(context, self.bounds);
    CGContextSetStrokeColorWithColor(context, [UIColor colorWithWhite:1.0 alpha:0.07].CGColor);
    CGContextSetLineWidth(context, 1.0);
    for (CGFloat x=0; x<size.width; x+=40.0) { CGContextMoveToPoint(context,x,0); CGContextAddLineToPoint(context,x,size.height); }
    for (CGFloat y=0; y<size.height; y+=40.0) { CGContextMoveToPoint(context,0,y); CGContextAddLineToPoint(context,size.width,y); }
    CGContextStrokePath(context);
    ESPConfig config;
    auto players = [self demoPlayersForSize:size];
    [self.renderer drawPlayers:players config:config inContext:context size:size];
    NSString *header = [NSString stringWithFormat:@"VISUAL TEST  •  SCENE %lu/3",(unsigned long)self.sceneIndex+1];
    NSDictionary *attrs = @{NSFontAttributeName:[UIFont monospacedSystemFontOfSize:11 weight:UIFontWeightBold],
                            NSForegroundColorAttributeName:[UIColor colorWithWhite:1 alpha:.75]};
    [header drawAtPoint:CGPointMake(14,18) withAttributes:attrs];
    NSString *hint = @"Tap anywhere to change test data";
    NSDictionary *ha = @{NSFontAttributeName:[UIFont systemFontOfSize:11],
                          NSForegroundColorAttributeName:[UIColor colorWithWhite:1 alpha:.45]};
    [hint drawAtPoint:CGPointMake(14,size.height-30) withAttributes:ha];
}
@end
