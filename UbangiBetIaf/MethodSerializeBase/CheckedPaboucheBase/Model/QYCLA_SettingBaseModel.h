



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SettingBaseModel : NSObject
@property (nonatomic, assign) BOOL canClick;
@property (nonatomic, assign) BOOL showArrow;
@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic, strong) UIColor *detailColor;
@property (nonatomic, assign) NSTextAlignment detailTextAlignment;
@property (nonatomic, assign) Class descVc;
@property (nonatomic, copy) void(^operationBlock)(QYCLA_SettingBaseModel *item, NSIndexPath *indexPath);

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title;

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title showArrow:(BOOL)showArrow;

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title canClick:(BOOL)canClick;

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title canClick:(BOOL)canClick showArrow:(BOOL)showArrow;

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title;

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title showArrow:(BOOL)showArrow;

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title canClick:(BOOL)canClick;

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title canClick:(BOOL)canClick showArrow:(BOOL)showArrow;

@end

NS_ASSUME_NONNULL_END
