
#import "QYCLA_CharmSonRankCell.h"

@interface QYCLA_CharmSonRankCell ()
@property (nonatomic, strong) QYCLA_SonRankModel *qyParm_charmModel;
@end

static NSString * const reuseId = @"QYCLA_CharmSonRankCell";
@implementation QYCLA_CharmSonRankCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_CharmSonRankCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_CharmSonRankCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.qyParm_typeImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("rank_charm")];
    

}

- (void)qyFunc_setCellDataWithModel:(QYCLA_SonRankModel *)qyParm_rankModel {
    self.qyParm_charmModel = (QYCLA_SonRankModel *)qyParm_rankModel;
    [super qyFunc_setCellDataWithModel:qyParm_rankModel];
}

@end
