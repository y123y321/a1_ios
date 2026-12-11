
#import <UIKit/UIKit.h>
#import "QYCLA_AddMusicModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AddMusicCell : UITableViewCell

@property (nonatomic, copy) void (^qyParm_addMusicHandler)(void);

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_AddMusicModel *)model;

@end

NS_ASSUME_NONNULL_END
