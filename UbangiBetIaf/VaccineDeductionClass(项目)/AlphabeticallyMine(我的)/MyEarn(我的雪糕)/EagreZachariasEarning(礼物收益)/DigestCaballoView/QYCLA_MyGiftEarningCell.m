
#import "QYCLA_MyGiftEarningCell.h"
#import "QYCLA_MyGiftEarningModel.h"



static NSString * const reuseId = @"QYCLA_MyGiftEarningCell";
@implementation QYCLA_MyGiftEarningCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyGiftEarningCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyGiftEarningCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}



- (void)qyFunc_setCellDataWithModel:(QYCLA_MyGiftEarningModel *)model {
    
    NSString *imageName;
    if (model.category_id == YZEMyGiftEarningDynamic) {
        imageName = kHMD("my_gift_earning_dynamic");

    } else if (model.category_id == YZEMyGiftEarningRoom) {
        imageName = kHMD("my_gift_earning_room");

    } else if (model.category_id == YZEMyGiftEarningWithdraw) {
        imageName = kHMD("my_earning_withdraw");

    } else if (model.category_id == YZEMyGiftEarningReturn) {
        imageName = kHMD("my_earning_return");

    } else if (model.category_id == YZEMyGiftEarningExchange) {
        imageName = kHMD("my_share_earning_exchange");

    }  else {
        imageName = kHMD("my_gift_earning_private");

    }
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:imageName];
    
    self.qyParm_nameLabel.text = model.category_name;
    
    self.detailLabel.text = model.dot;
    
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnDateFromTimeStamp];
    
}



@end
