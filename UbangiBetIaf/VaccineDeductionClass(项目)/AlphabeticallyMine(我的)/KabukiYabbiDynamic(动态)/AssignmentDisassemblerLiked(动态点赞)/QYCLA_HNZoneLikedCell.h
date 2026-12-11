
#import <UIKit/UIKit.h>
#import "HNZoneLikedModel.h"
NS_ASSUME_NONNULL_BEGIN




@interface QYCLA_HNZoneLikedCell : UITableViewCell

@property (nonatomic, copy) void (^qyParm_avatarHandler)(HNZoneLikedModel *qyParm_likedModel);

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellWithData:(HNZoneLikedModel *)qyParm_likedModel;

@end

NS_ASSUME_NONNULL_END
