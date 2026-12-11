
#import <Foundation/Foundation.h>

struct QQRadius {
    CGFloat upLeft;     
    CGFloat upRight;    
    CGFloat downLeft;   
    CGFloat downRight;  
};
typedef struct QQRadius QQRadius;

static QQRadius const QQRadiusZero = (QQRadius){0, 0, 0, 0};

NS_INLINE bool QQRadiusIsEqual(QQRadius radius1, QQRadius radius2) {
    return radius1.upLeft == radius2.upLeft && radius1.upRight == radius2.upRight && radius1.downLeft == radius2.downLeft && radius1.downRight == radius2.downRight;
}

NS_INLINE QQRadius QQRadiusMake(CGFloat upLeft, CGFloat upRight, CGFloat downLeft, CGFloat downRight) {
    QQRadius radius;
    radius.upLeft = upLeft;
    radius.upRight = upRight;
    radius.downLeft = downLeft;
    radius.downRight = downRight;
    return radius;
}

NS_INLINE QQRadius QQRadiusMakeSame(CGFloat radius) {
    QQRadius result;
    result.upLeft = radius;
    result.upRight = radius;
    result.downLeft = radius;
    result.downRight = radius;
    return result;
}


typedef NS_ENUM(NSUInteger, QQGradualChangeType) {
    QQGradualChangeTypeUpLeftToDownRight = 0,
    QQGradualChangeTypeUpToDown,
    QQGradualChangeTypeLeftToRight,
    QQGradualChangeTypeUpRightToDownLeft
};


@interface QQGradualChangingColor : NSObject

@property (nonatomic, strong) UIColor *fromColor;
@property (nonatomic, strong) UIColor *toColor;
@property (nonatomic, assign) QQGradualChangeType type;

@end


@interface QQCorner : NSObject

- (instancetype)initWithRadius:(QQRadius)radius fillColor:(UIColor *)fillColor borderColor:(UIColor *)borderColor borderWidth:(CGFloat)borderWidth ;



@property (nonatomic, assign) QQRadius radius;

@property (nonatomic, strong) UIColor *fillColor;



@property (nonatomic, strong) UIColor *borderColor;



@property (nonatomic, assign) CGFloat borderWidth;

@end
