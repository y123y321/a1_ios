
#import "QYCLA_YZEWalletExchangeController.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_ExchangeBaseController.h"

@interface QYCLA_YZEWalletExchangeController ()
@property (strong, nonatomic) IBOutletCollection(QYCLA_PublicLabel) NSArray *qyParm_titleLabArr;
@property (strong, nonatomic) IBOutletCollection(UIImageView) NSArray *qyParm_iconArr;
@property (strong, nonatomic) IBOutletCollection(QYCLA_PublicLabel) NSArray *qyParm_detailLabArr;

@end

@implementation QYCLA_YZEWalletExchangeController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"选择兑换";
    self.gk_navBackgroundColor = [UIColor clearColor];
    
    QYCLA_ConfigModel *conf = [QYCLA_UserDefaults qyFunc_getConfigModel];
    NSArray *qyParm_titleArr = @[[NSString stringWithFormat:@"%@ - %@",conf.coin_name,conf.technician_coin_name],[NSString stringWithFormat:@"%@ - %@",conf.technician_coin_name,conf.coin_name],[NSString stringWithFormat:@"%@ - %@",conf.dot_name,conf.coin_name],[NSString stringWithFormat:@"%@ - %@",conf.dot_name,conf.technician_coin_name]];
    NSArray *detailArr = @[kstrForMat(conf.technician_coin_name, @"可用于陪玩下单"),kstrForMat(conf.coin_name, @"可用于礼物打赏"),kstrForMat(conf.coin_name, @"可用于礼物打赏"),kstrForMat(conf.technician_coin_name, @"可用于陪玩下单")];
    NSArray *iconNameArr = @[kHMD("technician_sweet_talk"),kHMD("coin_icon"),kHMD("coin_icon"),kHMD("technician_sweet_talk")];


    [self.qyParm_titleLabArr enumerateObjectsUsingBlock:^(UILabel * obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj setText:qyParm_titleArr[idx]];
    }];
    [self.qyParm_detailLabArr enumerateObjectsUsingBlock:^(UILabel * obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj setText:detailArr[idx]];
    }];
    [self.qyParm_iconArr enumerateObjectsUsingBlock:^(UIImageView *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj setImage:[QYCLA_Image qyFunc_imageNamed:iconNameArr[idx]]];
    }];
}
- (IBAction)exchangeClick:(UIButton *)sender {
    QYCLA_ExchangeBaseController *exchange = [[QYCLA_ExchangeBaseController alloc] init];
    switch (sender.tag) {
        case 0:
            exchange.qyParm_exchangeType = YZEExchangeCoinToTechnician;
            break;
        case 3:
            exchange.qyParm_exchangeType = YZEExchangeDotToTechnician;
            break;
        case 1:
            exchange.qyParm_exchangeType = YZEExchangeTechnician;
            break;
        case 2:
            exchange.qyParm_exchangeType = YZEExchangeGift;
            break;
        default:
            break;
    }
    [self.navigationController pushViewController:exchange animated:YES];
}


@end
