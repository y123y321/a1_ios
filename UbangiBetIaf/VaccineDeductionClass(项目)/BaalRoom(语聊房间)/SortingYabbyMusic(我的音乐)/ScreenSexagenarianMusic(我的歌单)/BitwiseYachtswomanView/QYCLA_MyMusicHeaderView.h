
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_MyMusicHeaderView;
@protocol YZEMyMusicHeaderViewDelegate <NSObject>

- (void)qyFunc_didTouchToPauseWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView;

- (void)qyFunc_didTouchToPlayWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView;

- (void)qyFunc_didTouchDownProgressWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView;

- (void)qyFunc_didTouchUpProgressWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView;

- (void)qyFunc_didTouchNextWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView;
@end

@interface QYCLA_MyMusicHeaderView : UIView

@property (nonatomic, weak) id<YZEMyMusicHeaderViewDelegate> delegate;

- (void)qyFunc_updateHeaderViewData;

- (void)qyFunc_updateCurrentTime;

- (void)qyFunc_updateMusicName:(NSString *)musicName;

@end

NS_ASSUME_NONNULL_END
