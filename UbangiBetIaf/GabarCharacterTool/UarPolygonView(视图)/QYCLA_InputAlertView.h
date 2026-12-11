
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@interface YZEInputAlertItem : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) UIFont *titleFont;
@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, strong) UIColor *backgroundColor;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, copy) void (^handler)(YZEInputAlertItem *item);




+ (instancetype)qyFunc_itemWithTitle:(NSString *)title handler:(void (^)(YZEInputAlertItem *item))handler;

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title titleColor:(UIColor *)titleColor handler:(void (^)(YZEInputAlertItem *item))handler;



+ (instancetype)qyFunc_itemWithTitle:(NSString *)title titleFont:(UIFont *)titleFont titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor handler:(void (^)(YZEInputAlertItem *item))handler;
@end

@interface QYCLA_InputAlertView : UIView
@property (nonatomic, copy) NSString *title;

@property (nonatomic, copy) NSString *message;
@property (nonatomic, copy) NSString *qyParm_placeHolder;
@property (nonatomic, strong) UIFont *titleFont;
@property (nonatomic, strong) UIFont *messageFont;
@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, strong) UIColor *messageColor;
@property (nonatomic, strong) UIColor *viewBackgroundColor;

+ (instancetype)qyFunc_alertViewWithTitle:(NSString *)title message:(NSString *)message qyParm_placeHolder:(NSString *)qyParm_placeHolder;

- (void)qyFunc_addAlertItem:(YZEInputAlertItem *)alertItem;




- (void)qyFunc_showView;



- (void)qyFunc_hideView;
@end

NS_ASSUME_NONNULL_END
