//

#import "DDTradeSubInfo.h"
#import "QYCLA_GuildNewMainVC.h"

@interface DDTradeSubInfo()

@property (weak, nonatomic) IBOutlet UIImageView *imageBg;


@property (weak, nonatomic) IBOutlet UIImageView *imageIcon;

@property (weak, nonatomic) IBOutlet UILabel *labelName;

@property (weak, nonatomic) IBOutlet UIImageView *imageLevel;

@property (weak, nonatomic) IBOutlet UILabel *labelLevelName;

@property (weak, nonatomic) IBOutlet UILabel *labelTradeDes;


@end

@implementation DDTradeSubInfo

- (void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;
    
    [self.imageIcon sd_setImageWithURL:[NSURL URLWithString:qyParm_baseModel.organization_cover] placeholderImage:kPlaceUserImage];
    self.labelName.text = qyParm_baseModel.organization_name;
    [self.imageLevel sd_setImageWithURL:[NSURL URLWithString:qyParm_baseModel.organization_level_icon]];
    self.labelLevelName.text = qyParm_baseModel.organization_level_name;
    self.labelTradeDes.text = qyParm_baseModel.organization_manifesto;
    
    self.imageBg.image = [kHMD("userInfo_gonghui_bg") qyFunc_defaultCapInsetsResizableImage];

}


- (IBAction)btnTradeAction:(id)sender {
    QYCLA_GuildNewMainVC *vc = [[QYCLA_GuildNewMainVC alloc] init];
    [self.viewController.navigationController pushViewController:vc animated:YES];
}

@end
