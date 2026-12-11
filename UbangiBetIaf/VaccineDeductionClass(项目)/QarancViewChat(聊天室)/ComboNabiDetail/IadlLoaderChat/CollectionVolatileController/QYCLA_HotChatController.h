
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)

@class QYCLA_HotChatInputController;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HotChatController : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) BOOL qyParm_isRoom;

@property (nonatomic, weak) UITableView *tableView;

@property (nonatomic, weak) QYCLA_HotChatInputController *inputView;


- (void)qyFunc_scrollToBottomWithAnimated:(BOOL)animated;
@end

NS_ASSUME_NONNULL_END
