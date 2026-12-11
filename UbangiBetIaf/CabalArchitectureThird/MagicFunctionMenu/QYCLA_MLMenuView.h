
#import <UIKit/UIKit.h>

@class QYCLA_MLMenuView;

@protocol MLMenuViewDelegate <NSObject>
- (void)didselectItemIndex:(NSInteger)index;
@end

typedef NS_ENUM(NSInteger,MLEnterAnimationStyle) {
    MLEnterAnimationStyleNone,
    MLEnterAnimationStyleRight,
    MLEnterAnimationStyleTop,
};

typedef void(^MLDidSelectBlock)(NSInteger index);

@interface QYCLA_MLMenuView : UIView





- (instancetype)initWithFrame:(CGRect)frame WithTitles:(NSArray *)titles WithImageNames:(NSArray *)imageNames WithMenuViewOffsetTop:(CGFloat)top WithTriangleOffsetLeft:(CGFloat)left;





- (instancetype)initWithFrame:(CGRect)frame WithTitles:(NSArray *)titles WithImageNames:(NSArray *)imageNames WithMenuViewOffsetTop:(CGFloat)top;




- (void)setMenuViewBackgroundColor:(UIColor *)backgroundColor;




- (void)setCoverViewBackgroundColor:(UIColor *)backgroundColor;


@property (nonatomic, weak) id <MLMenuViewDelegate>delegate;





@property (nonatomic, copy) MLDidSelectBlock qyParm_didSelectBlock;




@property (nonatomic, strong) UIColor *titleColor;





@property (nonatomic, strong) UIFont *font;





@property (nonatomic, strong) UIColor *separatorColor;




@property (nonatomic, strong) NSArray *titles;





@property (nonatomic, strong) NSArray *imageNames;




- (void)showMenuEnterAnimation:(MLEnterAnimationStyle)qyParm_animationStyle;




- (void)hidMenuExitAnimation:(MLEnterAnimationStyle)qyParm_animationStyle;

@end
