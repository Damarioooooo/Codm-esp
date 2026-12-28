#import "ESPRenderer.hpp"
#import "ESPGeometry.hpp"

@implementation ESPRenderer

static UIColor *ESPColorForTeam(int team, bool useTeamColors) {
    if (!useTeamColors) return [UIColor colorWithRed:0.20 green:0.85 blue:1.0 alpha:1.0];
    switch (team % 4) {
        case 0: return [UIColor colorWithRed:0.25 green:0.85 blue:1.0 alpha:1.0];
        case 1: return [UIColor colorWithRed:1.0 green:0.35 blue:0.32 alpha:1.0];
        case 2: return [UIColor colorWithRed:0.45 green:0.95 blue:0.48 alpha:1.0];
        default: return [UIColor colorWithRed:1.0 green:0.78 blue:0.25 alpha:1.0];
    }
}

- (void)drawPlayers:(const std::vector<ESPPlayer>&)players
             config:(const ESPConfig&)config
          inContext:(CGContextRef)context
               size:(CGSize)size {
    UIGraphicsPushContext(context);
    UIFont *nameFont = [UIFont systemFontOfSize:12.0 weight:UIFontWeightSemibold];
    UIFont *detailFont = [UIFont systemFontOfSize:10.0 weight:UIFontWeightMedium];

    for (const ESPPlayer& player : players) {
        if (player.distanceMeters > config.maxDistanceMeters) continue;
        ESPRect r = ESPMakePlayerRect(player.centerX, player.feetY,
                                      ESPClamp(player.height, 24.0f, (float)size.height),
                                      config.boxWidthToHeight);
        if (r.x > size.width || r.x + r.width < 0 || r.y > size.height || r.y + r.height < 0) continue;

        UIColor *teamColor = ESPColorForTeam(player.team, config.showTeamColors);
        CGContextSetLineWidth(context, config.lineWidth);
        CGContextSetStrokeColorWithColor(context, teamColor.CGColor);
        if (config.showBoxes) CGContextStrokeRect(context, CGRectMake(r.x, r.y, r.width, r.height));

        if (config.showHealthBars) {
            CGRect bg = CGRectMake(r.x - 7.0f, r.y, 4.0f, r.height);
            CGContextSetFillColorWithColor(context, [UIColor colorWithWhite:0.15 alpha:0.95].CGColor);
            CGContextFillRect(context, bg);
            CGFloat health = ESPClamp(player.health, 0.0f, 100.0f) / 100.0f;
            UIColor *hc = health > 0.60f ? UIColor.systemGreenColor :
                          (health > 0.30f ? UIColor.systemYellowColor : UIColor.systemRedColor);
            CGRect fill = CGRectMake(bg.origin.x, r.y + r.height * (1.0f - health), 4.0f, r.height * health);
            CGContextSetFillColorWithColor(context, hc.CGColor);
            CGContextFillRect(context, fill);
        }

        NSMutableArray<NSString *> *details = [NSMutableArray array];
        if (config.showDistance) [details addObject:[NSString stringWithFormat:@"%.0f m", MAX(0.0f, player.distanceMeters)]];
        if (config.showVisibilityState) [details addObject:(player.visible ? @"VISIBLE" : @"TEST")];
        NSString *name = config.showNames ? [NSString stringWithUTF8String:player.name.c_str()] : @"";
        NSString *detail = [details componentsJoinedByString:@" • "];
        NSDictionary *na = @{NSFontAttributeName:nameFont, NSForegroundColorAttributeName:UIColor.whiteColor};
        NSDictionary *da = @{NSFontAttributeName:detailFont, NSForegroundColorAttributeName:teamColor};
        if (name.length) {
            CGSize ts = [name sizeWithAttributes:na];
            [name drawAtPoint:CGPointMake(r.x + r.width * 0.5f - ts.width * 0.5f, MAX(2.0f, r.y - ts.height - 3.0f)) withAttributes:na];
        }
        if (detail.length) {
            CGSize ts = [detail sizeWithAttributes:da];
            [detail drawAtPoint:CGPointMake(r.x + r.width * 0.5f - ts.width * 0.5f, r.y + r.height + 3.0f) withAttributes:da];
        }
    }
    UIGraphicsPopContext();
}
@end
