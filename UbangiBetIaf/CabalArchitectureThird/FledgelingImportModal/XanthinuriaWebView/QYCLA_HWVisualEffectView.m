
#import "QYCLA_HWVisualEffectView.h"

NSString * const kInternalCustomBlurEffect = @"_UICustomBlurEffect";
NSString * const kHWBlurEffectColorTintKey = @"colorTint";
NSString * const kHWBlurEffectColorTintAlphaKey = @"colorTintAlpha";
NSString * const kHWBlurEffectBlurRadiusKey = @"blurRadius";
NSString * const kHWBlurEffectScaleKey = @"scale";

@interface QYCLA_HWVisualEffectView ()

@property (nonatomic, strong) UIBlurEffect *qyParm_blurEffect;

@end

@implementation QYCLA_HWVisualEffectView

@synthesize qyParm_colorTint = _qyParm_colorTint;
@synthesize qyParm_colorTintAlpha = _qyParm_colorTintAlpha;
@synthesize qyParm_blurRadius = _qyParm_blurRadius;
@synthesize scale = _scale;


- (instancetype)initWithEffect:(UIVisualEffect *)qyParm_effect {
    self = [super initWithEffect:qyParm_effect];
    if (self) {
        self.scale = 1;
    }
    return self;
}


- (nullable id)__valueForKey:(NSString *)key {
    if (![NSStringFromClass(self.qyParm_blurEffect.class) isEqualToString:kInternalCustomBlurEffect]) {
        return @(0);
    }
    return [self.qyParm_blurEffect valueForKey:key];
}

- (void)__setValue:(id)value forKey:(NSString *)key {
    if (![NSStringFromClass(self.qyParm_blurEffect.class) isEqualToString:kInternalCustomBlurEffect]) {
        self.effect = self.qyParm_blurEffect;
        return;
    }
    [self.qyParm_blurEffect setValue:value forKey:key];
    self.effect = self.qyParm_blurEffect;
}


- (UIBlurEffect *)qyParm_blurEffect {
    if (!_qyParm_blurEffect) {
        if (NSClassFromString(kInternalCustomBlurEffect)) {
            _qyParm_blurEffect = (UIBlurEffect *)[NSClassFromString(kHMD("_UICustomBlurEffect")) new];

        } else {
            _qyParm_blurEffect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleLight];
        }
    }
    
    return _qyParm_blurEffect;
}

- (UIColor *)qyParm_colorTint {
    return [self __valueForKey:kHWBlurEffectColorTintKey];
}

- (void)setQyParm_colorTint:(UIColor *)qyParm_colorTint {
    [self __setValue:qyParm_colorTint forKey:kHWBlurEffectColorTintKey];
}

- (CGFloat)qyParm_colorTintAlpha {
    return ((NSNumber *)[self __valueForKey:kHWBlurEffectColorTintAlphaKey]).floatValue;
}

- (void)setQyParm_colorTintAlpha:(CGFloat)qyParm_colorTintAlpha {
    [self __setValue:@(qyParm_colorTintAlpha) forKey:kHWBlurEffectColorTintAlphaKey];
}

- (CGFloat)qyParm_blurRadius {
    return ((NSNumber *)[self __valueForKey:kHWBlurEffectBlurRadiusKey]).floatValue;
}

- (void)setQyParm_blurRadius:(CGFloat)qyParm_blurRadius {
    [self __setValue:@(qyParm_blurRadius) forKey:kHWBlurEffectBlurRadiusKey];
}

- (CGFloat)scale {
    return ((NSNumber *)[self __valueForKey:kHWBlurEffectScaleKey]).floatValue;
}

- (void)setScale:(CGFloat)scale {
     [self __setValue:@(scale) forKey:kHWBlurEffectScaleKey];
}


@end
