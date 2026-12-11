
#import <UIKit/UIKit.h>
#import "QYCLA_HomePageBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface WHomePageHeaderNewView : UIView

@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;


@property(nonatomic, copy) void (^qyParm_changeHeight)(CGFloat);
- (void)qyFunc_pauseVoice;
- (void)updateHeaderImageViewFrameWithOffsetY:(CGFloat)offsetY;


- (void)fanstSetArray:(NSArray *)arr withCount:(NSInteger)count;


@end

NS_ASSUME_NONNULL_END
