
#import <UIKit/UIKit.h>
#import "QYCLA_AmplitudeView.h"

NS_ASSUME_NONNULL_BEGIN

@protocol MusicCellDelegate <NSObject>

- (void)qyFunc_musicClickLeft:(NSInteger )index;
- (void)qyFunc_musicClickRight:(NSInteger )index;

@end

@interface QYCLA_WQWMusicListCell : UITableViewCell

@property (nonatomic, weak) UIButton *qyParm_musicReportButton;

@property (nonatomic, weak) id<MusicCellDelegate> delegate;
@property(nonatomic, assign) NSInteger index;
@property (nonatomic, weak) QYCLA_AmplitudeView *qyParm_playView;
@property(nonatomic, assign) BOOL isMy;

- (void)qyFunc_setModelData:(QYCLA_ServerMusicModel *)model;
- (void)qyFunc_setMyModelData:(QYCLA_AddMusicModel *)model;

@end

NS_ASSUME_NONNULL_END
