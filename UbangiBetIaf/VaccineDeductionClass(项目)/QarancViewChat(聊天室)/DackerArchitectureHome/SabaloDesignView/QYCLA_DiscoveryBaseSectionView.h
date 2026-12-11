
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_DiscoveryBaseSectionView : UIView
@property (nonatomic, copy) void (^qyParm_moreHandler)(void);

@property (nonatomic, copy) void (^qyParm_New_moreHandler)(void);

- (void)qyFunc_setIcon:(NSString *)icon;

- (void)qyFunc_setTitle:(NSString *)title;

- (void)qyFunc_dSetimg:(NSString *)icon;

@end

NS_ASSUME_NONNULL_END
