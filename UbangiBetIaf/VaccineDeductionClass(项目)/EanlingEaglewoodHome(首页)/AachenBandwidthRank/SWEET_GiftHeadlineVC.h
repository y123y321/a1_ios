
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface SWEET_GiftHeadlineVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) BOOL qyParm_isMax;

@property(nonatomic, assign) BOOL qyParm_isRoom;


@property (nonatomic, strong) NSArray *rulesArray;


@property (nonatomic, strong) UIButton *wenhaoBtn;

@end

NS_ASSUME_NONNULL_END
