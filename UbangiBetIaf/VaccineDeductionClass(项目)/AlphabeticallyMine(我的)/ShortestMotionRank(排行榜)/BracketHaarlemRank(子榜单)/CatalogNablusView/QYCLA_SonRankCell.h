
#import <UIKit/UIKit.h>
#import "QYCLA_SonRankModel.h"
#import "QYCLA_XZLevelLabelView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SonRankCell : UITableViewCell
@property (nonatomic, weak) UILabel *qyParm_indexLabel;
@property (nonatomic, weak) UIImageView *qyParm_bgImageView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nickNameLabel;
@property (nonatomic, weak) UIImageView *qyParm_typeImageView;
@property (nonatomic, weak) UILabel *qyParm_rankLabel;
@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_leveLabelView;



+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setUpCell;

- (void)qyFunc_setCellDataWithModel:(QYCLA_SonRankModel *)qyParm_rankModel;

@end

NS_ASSUME_NONNULL_END
