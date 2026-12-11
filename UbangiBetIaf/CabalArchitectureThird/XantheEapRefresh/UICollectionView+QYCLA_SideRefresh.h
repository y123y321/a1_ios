

#import <UIKit/UIKit.h>
#import "QYCLA_SideRefreshHeader.h"
#import "QYCLA_SideRefreshFooter.h"
#import "QYCLA_SideRefreshEmptyFooter.h"

@interface UICollectionView (QYCLA_SideRefresh)




@property (nonatomic, strong) QYCLA_SideRefreshFooter *qyParm_sideRefreshFooter;




@property (nonatomic, strong) QYCLA_SideRefreshHeader *qyParm_sideRefreshHeader;




@property (nonatomic, assign, readonly) BOOL qyParm_isShowEmptyFooter;




- (void)showEmptyFooter;




- (void)showEmptyFooterWithMessage:(NSString *)message;




- (void)hideEmptyFooter;

@end
