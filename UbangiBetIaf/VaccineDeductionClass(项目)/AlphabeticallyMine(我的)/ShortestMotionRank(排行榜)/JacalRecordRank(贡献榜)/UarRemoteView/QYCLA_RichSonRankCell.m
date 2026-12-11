
#import "QYCLA_RichSonRankCell.h"

@interface QYCLA_RichSonRankCell ()
@property (nonatomic, strong) QYCLA_SonRankModel *qyParm_richModel;

//@property (nonatomic, weak) UIImageView *qyParm_cpDownImg;

@end
static NSString * const reuseId = @"QYCLA_RichSonRankCell";
@implementation QYCLA_RichSonRankCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_RichSonRankCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_RichSonRankCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.qyParm_typeImageView.image = kLitCoinImage;
    self.qyParm_bgImageView.image = [UIImage imageNamed:@"list_rich_bg"];

    UIImageView *img2 = [[UIImageView alloc]init];
    [self addSubview:img2];
    self.qyParm_leftRankImg = img2;
    img2.hidden = true;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_SonRankModel *)qyParm_rankModel {
    self.qyParm_richModel = (QYCLA_SonRankModel *)qyParm_rankModel;
    
    
    
    [super qyFunc_setCellDataWithModel:qyParm_rankModel];
//    self.qyParm_cpDownImg.hidden = ![self.qyParm_richModel.cp_flg isEqualToString:@"Y"];




    
    if (qyParm_rankModel.rankIndex>3) {
        self.qyParm_indexLabel.hidden = false;
        self.qyParm_leftRankImg.hidden = true;
    }else{
        self.qyParm_indexLabel.hidden = true;
        self.qyParm_leftRankImg.hidden = false;
        NSString *qyParm_str = kHMD("live_left_one");

        switch (qyParm_rankModel.rankIndex) {
            case 2:
                qyParm_str = kHMD("live_left_two");

                break;
            case 3:
                qyParm_str = kHMD("live_left_three");

                break;
            default:
                break;
        }
        self.qyParm_leftRankImg.image = kIMAGEMake(qyParm_str);
    }
}

- (void)layoutSubviews{
    [super layoutSubviews];
    

//    self.qyParm_cpDownImg.frame = CGRectMake(0, self.qyParm_avatarImageView.top + kScaleWidth(28), kScaleWidth(45), kScaleWidth(19));
//    self.qyParm_cpDownImg.centerX = self.qyParm_avatarImageView.centerX;
    self.qyParm_leftRankImg.size = CGSizeMake(kScaleWidth(20), kScaleWidth(20));
    self.qyParm_leftRankImg.center = self.qyParm_indexLabel.center;
}

@end
