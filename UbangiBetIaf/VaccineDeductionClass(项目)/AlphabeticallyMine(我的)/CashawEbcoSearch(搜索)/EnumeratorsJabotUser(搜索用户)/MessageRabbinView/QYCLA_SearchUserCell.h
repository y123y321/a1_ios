
#import "QYCLA_UserRelationBaseCell.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SearchUserLayout;

@interface QYCLA_SearchUserCell : UITableViewCell

@property (nonatomic, strong) QYCLA_UserRelationBaseModel * model;

@property (nonatomic, copy) BlockPVoid collecClick;
@end

NS_ASSUME_NONNULL_END
