
#import "QYCLA_XZContributionCell.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZLevelLabelView.h"

@interface QYCLA_XZContributionCell ()
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_iconImgView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_nameLabel;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_mlImg;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_levelImg;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_sexImg;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_moenyLabel;
@property (weak, nonatomic) IBOutlet UIView *view;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_countNum;

@property (strong, nonatomic) QYCLA_XZLevelLabelView *qyParm_levelView;

@end

@implementation QYCLA_XZContributionCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    self.qyParm_levelImg.size = CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT);
    self.qyParm_mlImg.size = CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT);
    self.qyParm_sexImg.size = CGSizeMake(kSEXICONWIDTH, kSEXICONHEIGHT);
    
    self.qyParm_levelView = [[QYCLA_XZLevelLabelView alloc] init];
    self.qyParm_levelView.frame = CGRectMake(0, 0, 0, 0);
    [self.view addSubview:self.qyParm_levelView];
}

- (void)setQyParm_orderModel:(QYCLA_OrderModel *)qyParm_orderModel {
    _qyParm_orderModel = qyParm_orderModel;
    
    [_qyParm_iconImgView sd_setImageWithURL:[NSURL URLWithString:_qyParm_orderModel.user_avatar]];
    self.qyParm_nameLabel.text = qyParm_orderModel.user_nickname;
    self.qyParm_sexImg.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_orderModel.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    self.qyParm_moenyLabel.text = [NSString stringWithFormat:@"%.2f%@",qyParm_orderModel.item_total_dot.floatValue,kDotName];
    
    [self.qyParm_levelView setLevle:qyParm_orderModel.user_rich_level qyParm_user_charm_level:qyParm_orderModel.user_charm_level KnighthoodUrl:qyParm_orderModel.user_nobility_source];
    
    self.qyParm_countNum.text = kstrForMat(@"下单数：", qyParm_orderModel.finish_order_number);
    
}

@end
