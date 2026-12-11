
#import <UIKit/UIKit.h>
@class QYCLA_PKListModel;


typedef enum : NSUInteger {
    XZPKTypeInvite,
    XZPKTypeAgree,
    XZPKTypeRefuse
} XZPKType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PKRoomBaseCell : UITableViewCell


@property (assign, nonatomic) NSInteger type;

@property (strong, nonatomic) QYCLA_PKListModel *listModel;


@property (copy, nonatomic) void(^qyParm_pkCilkAction)(XZPKType pkType, QYCLA_PKListModel *listModel);

@end

NS_ASSUME_NONNULL_END
