



#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CZHPopItem : NSObject
@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, copy) void (^qyParm_clickHandler)(CZHPopItem *item);

+ (instancetype)czh_itemWithImageName:(NSString *)imageName title:(NSString *)title titleColor:(UIColor *)titleColor qyParm_clickHandler:(void (^)(CZHPopItem *item))qyParm_clickHandler;
@end

@interface QYCLA_CZHPopView : UIView



@property (nonatomic, strong) UIColor *qyParm_containerBackgroundColor;

+ (instancetype)czh_popUpWithPoint:(CGPoint)point;

+ (instancetype)czh_popUpWithPoint:(CGPoint)point qyParm_containerBackgroundColor:(UIColor *)qyParm_containerBackgroundColor;

- (void)czh_addItemWithImageName:(NSString *)imageName title:(NSString *)title qyParm_clickHandler:(void (^)(CZHPopItem *item))qyParm_clickHandler;

- (void)czh_addItemWithImageName:(NSString *)imageName title:(NSString *)title titleColor:(UIColor *)titleColor qyParm_clickHandler:(void (^)(CZHPopItem *item))qyParm_clickHandler;

- (void)qyFunc_showView;

@end

NS_ASSUME_NONNULL_END
