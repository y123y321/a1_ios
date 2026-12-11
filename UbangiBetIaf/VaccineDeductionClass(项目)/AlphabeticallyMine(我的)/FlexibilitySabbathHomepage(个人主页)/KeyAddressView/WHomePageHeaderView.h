
#import <UIKit/UIKit.h>
#import "QYCLA_HomePageBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface WHomePageHeaderView : UIView


- (instancetype)initwithImg:(UIImage *)img;

@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;

- (void)qyFunc_pauseVoice;
- (void)updateHeaderImageViewFrameWithOffsetY:(CGFloat)offsetY;


@property(nonatomic, strong) NSArray *qyParm_roomArray;
@property(nonatomic, strong) NSArray *qyParm_skillArray;

@property(nonatomic, copy) void (^qyParm_changeHeight)(CGFloat);


- (void)fanstSetArray:(NSArray *)arr withCount:(NSInteger)count;

- (void)btwSetArray:(NSArray *)arr;
@end

NS_ASSUME_NONNULL_END
