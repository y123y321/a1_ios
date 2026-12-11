
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_BaseGiftDetailView,QYCLA_BaseGiftDetailModel;
@protocol YZEBaseGiftDetailViewDelegate <NSObject>


- (void)qyFunc_detailViewScrollToMenuIndex:(NSInteger)index;

- (void)qyFunc_detailViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_BaseGiftDetailView : UIView

@property (nonatomic, weak) id<YZEBaseGiftDetailViewDelegate> delegate;


@property(nonatomic, copy) NSString *fans_group_user_level;

- (void)qyFunc_setViewDataWithArray:(NSArray *)array;

- (void)scrollToFaceGroupIndex:(NSInteger)index;

- (void)qyFunc_resestView;

- (void)qyFunc_hidePrompt :(void (^)(void))block;

- (void)showRuleUrl:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel;

@end

NS_ASSUME_NONNULL_END
