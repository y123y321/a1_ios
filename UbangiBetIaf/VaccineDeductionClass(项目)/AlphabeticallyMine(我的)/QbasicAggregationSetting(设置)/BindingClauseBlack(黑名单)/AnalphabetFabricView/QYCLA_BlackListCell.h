
#import "QYCLA_UserRelationBaseCell.h"
#import "QYCLA_BlackListLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BlackListCell : QYCLA_UserRelationBaseCell

@property (nonatomic, copy) void (^qyParm_removeHandler)(void);

@end

NS_ASSUME_NONNULL_END
