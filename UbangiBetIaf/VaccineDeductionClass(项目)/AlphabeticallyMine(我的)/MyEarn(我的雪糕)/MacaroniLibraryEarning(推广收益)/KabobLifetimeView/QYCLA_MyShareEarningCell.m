
#import "QYCLA_MyShareEarningCell.h"
#import "QYCLA_MyShareEarningModel.h"


static NSString * const reuseId = @"QYCLA_MyShareEarningCell";
@implementation QYCLA_MyShareEarningCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyShareEarningCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyShareEarningCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}



- (void)qyFunc_setCellDataWithModel:(QYCLA_MyShareEarningModel *)model {
    
    NSString *imageName;
    if (model.category_id == YZEMyShareEarningRegist) {
        imageName = kHMD("my_share_earning_regist");

    } else if (model.category_id == YZEMyShareEarningRecharge) {
        imageName = kHMD("my_share_earning_recharge");

    } else if (model.category_id == YZEMyShareEarningWithdraw) {
        imageName = kHMD("my_earning_withdraw");

    } else if (model.category_id == YZEMyShareEarningReturn) {
        imageName = kHMD("my_earning_return");

    } else if (model.category_id == YZEMyShareEarningExchange) {
        imageName = kHMD("my_share_earning_exchange");

    } else {
        imageName = kHMD("my_share_earning_other");

    }
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:imageName];
    
    self.qyParm_nameLabel.text = model.category_name;
    
    self.detailLabel.text = model.cash;
    
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnDateFromTimeStamp];
    
}

@end
