#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN

struct YZERectCornerRadius {
    CGFloat topLeft;
    CGFloat topRight;
    CGFloat bottomLeft;
    CGFloat bottomRight;
};

typedef struct YZERectCornerRadius YZERectCornerRadius;

NS_INLINE YZERectCornerRadius YZERectCornerRadiusMake(CGFloat upLeft, CGFloat upRight, CGFloat downLeft, CGFloat downRight) {
    YZERectCornerRadius radius;
    radius.topLeft = upLeft;
    radius.topRight = upRight;
    radius.bottomLeft = downLeft;
    radius.bottomRight = downRight;
    return radius;
}

NS_INLINE YZERectCornerRadius YZERectSameCornerRadiusMake(CGFloat sameRadius) {
    YZERectCornerRadius radius;
    radius.topLeft = sameRadius;
    radius.topRight = sameRadius;
    radius.bottomLeft = sameRadius;
    radius.bottomRight = sameRadius;
    return radius;
}

@interface YZEShadowRelation : NSObject

@property (nonatomic, strong) UIColor *shadowColor;

@property (nonatomic, assign) CGFloat shadowOpacity;

@property (nonatomic, assign) CGFloat shadowRadius;

@property (nonatomic, assign) CGFloat cornerRadius;

@property (nonatomic, assign) CGSize shadowOffset;
@end


@interface YZERectCorner : NSObject



@property (nonatomic, assign) YZERectCornerRadius radius;

@property (nonatomic, strong) UIColor *fillColor;



@property (nonatomic, strong) UIColor *borderColor;



@property (nonatomic, assign) CGFloat borderWidth;

@end





@interface UIView (RectCorner)

- (instancetype)wqw_cornerAllCornersWithCornerRadius:(CGFloat)cornerRadius;


- (instancetype)qyFunc_cornerByRoundingCorners:(UIRectCorner)corners cornerRadius:(CGFloat)cornerRadius;



- (instancetype)qyFunc_cornerAllCornersWithCornerRadius:(CGFloat)cornerRadius;
- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner *rectCorner))rectCorner;

- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner * ))rectCorner needUpdate:(BOOL)needUpdate;
- (instancetype)qyFunc_cornerWithShadow:(void (^)(YZEShadowRelation * shadowRelation))shadow;

- (instancetype)qyFunc_cornerWithShadow:(void (^)(YZEShadowRelation * shadowRelation))shadow needUpdate:(BOOL)needUpdate;
- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner *rectCorner))rectCorner shadow:(void (^)(YZEShadowRelation *shadowRelation))shadow;

- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner *rectCorner))rectCorner shadow:(void (^)(YZEShadowRelation *shadowRelation))shadow needUpdate:(BOOL)needUpdate;



-(void)qyFunc_shadowWithColor: (UIColor *)color
                offset: (CGSize)offset
               opacity: (CGFloat)opacity
                   radius: (CGFloat)radius;
@end

NS_ASSUME_NONNULL_END
