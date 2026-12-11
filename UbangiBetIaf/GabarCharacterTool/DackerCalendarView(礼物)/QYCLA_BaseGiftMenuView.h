
#import <UIKit/UIKit.h>
#import "QYCLA_BaseGiftModel.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_BaseGiftMenuView;
@protocol YZEBaseGiftMenuViewDelegate <NSObject>

- (void)qyFunc_meneView:(QYCLA_BaseGiftMenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index;


- (void)qyFunc_didTouchPackWithMeneView:(QYCLA_BaseGiftMenuView *)qyParm_menuView;

@end


@interface QYCLA_BaseGiftMenuView : UIView
@property (nonatomic, assign) BOOL qyParm_onlyShowPack;
@property (nonatomic, weak) id<YZEBaseGiftMenuViewDelegate> delegate;
@property (nonatomic, weak) UIButton *qyParm_packButton;

- (void)qyFunc_setViewDataWithArray:(NSArray *)array needSelectDefault:(BOOL)needSelectDefault;

- (void)scrollToMenuIndex:(NSInteger)index;

- (void)qyFunc_setPackStatus:(BOOL)isSelect;

- (void)qyFunc_touchPack;

@end

NS_ASSUME_NONNULL_END
