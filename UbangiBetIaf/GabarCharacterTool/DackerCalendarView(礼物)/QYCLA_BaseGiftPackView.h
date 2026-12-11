
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_BaseGiftPackView;
@protocol YZEBaseGiftPackViewDelegate <NSObject>

- (void)qyFunc_packViewScrollToMenuIndex:(NSInteger)index;

- (void)qyFunc_packViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_BaseGiftPackView : UIView


@property (nonatomic, weak) id<YZEBaseGiftPackViewDelegate> delegate;


- (void)qyFunc_setGiftPackViewStatus:(BOOL)needHidden;

- (void)qyFunc_setViewDataWithArray:(NSArray *)array;

- (void)qyFunc_hidePrompt :(void (^)(void))block;

- (void)qyFunc_setNetworkError;

@end

NS_ASSUME_NONNULL_END
