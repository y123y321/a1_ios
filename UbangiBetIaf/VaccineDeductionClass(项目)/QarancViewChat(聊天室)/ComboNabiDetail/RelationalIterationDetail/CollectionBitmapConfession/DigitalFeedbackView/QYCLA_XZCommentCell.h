
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneDetailCommentCell.h"


typedef enum : NSUInteger {
    XZCommentCellTypeDefault,
    XZCommentCellTypeDetail,
} XZCommentCellType;

@class QYCLA_XZConDetailCommentLayout;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZCommentCell : QYCLA_HNZoneDetailCommentCell

@property (strong, nonatomic) UIView *qyParm_lineView;

@property (nonatomic, assign) XZCommentCellType cellType;

@property (nonatomic, strong) QYCLA_XZConDetailCommentLayout *qyParm_NewLayout;

- (void)qyFunc_setCellWithLayout:(QYCLA_XZConDetailCommentLayout *)layout;

@property (nonatomic, copy) void (^qyParm_new_avatarHandler)(QYCLA_XZConDetailCommentLayout *layout);

@end

NS_ASSUME_NONNULL_END
