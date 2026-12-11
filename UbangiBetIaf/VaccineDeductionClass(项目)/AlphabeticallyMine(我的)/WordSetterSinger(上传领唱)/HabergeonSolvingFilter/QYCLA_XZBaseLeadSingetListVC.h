
#import <UIKit/UIKit.h>
#import "JXPagerView.h"

typedef enum : NSUInteger {
    LeadSingerTypeWait, 
    LeadSingerTypeGetOn,
    LeadSingerTypeMusic,
    LeadSingerTypeSinger
} LeadSingerType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZBaseLeadSingetListVC : UIViewController<JXPagerViewListViewDelegate>

@property (assign, nonatomic) LeadSingerType type;

@property (assign, nonatomic) NSInteger qyParm_musicId;

@property (nonatomic,copy) NSString *titleName;

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;

@end

NS_ASSUME_NONNULL_END
