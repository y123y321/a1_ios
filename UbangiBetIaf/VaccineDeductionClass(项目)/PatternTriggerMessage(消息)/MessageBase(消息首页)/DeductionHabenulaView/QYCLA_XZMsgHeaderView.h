
#import <UIKit/UIKit.h>

#define HEADER_VIEW_HEIGHT kScaleWidth(200)

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZMsgHeaderView : UIView

- (void)viewHide;
- (void)viewShow;

@property(nonatomic, strong) NSArray *qyParm_roomDataArr;

-(void)qyFunc_reloadData;
- (void)qyFunc_updateUnread;
@end

NS_ASSUME_NONNULL_END
