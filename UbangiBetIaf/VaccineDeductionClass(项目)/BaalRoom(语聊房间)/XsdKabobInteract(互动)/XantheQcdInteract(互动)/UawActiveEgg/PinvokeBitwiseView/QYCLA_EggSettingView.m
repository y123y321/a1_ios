
#import "QYCLA_EggSettingView.h"

@interface QYCLA_EggSettingView ()

@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UILabel *qyParm_desLabel;
@property (nonatomic, weak) UISwitch *qyParm_notiSwitch;
@end

@implementation QYCLA_EggSettingView



- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(120) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    [self qyFunc_setTitle:@"中奖信息提示"];
    
   
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textColor = kTitleColor222;
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.text = @"中奖全频道公告";
    [self.containerView insertSubview:detailLabel belowSubview:self.shadowView];
    self.detailLabel = detailLabel;
    
    UILabel *qyParm_desLabel = [[UILabel alloc] init];
    qyParm_desLabel.textColor = kTitleColor999;
    qyParm_desLabel.font = kGlobelRegularFont(12);
    qyParm_desLabel.text = @"关闭后，中奖信息仅自己可见";
    [self.containerView insertSubview:qyParm_desLabel belowSubview:self.shadowView];
    self.qyParm_desLabel = qyParm_desLabel;
    
    UISwitch *qyParm_notiSwitch = [[UISwitch alloc] init];
    qyParm_notiSwitch.onTintColor = kThemeColor;
    qyParm_notiSwitch.tintColor = kColor(0xf0f0f0);
    [qyParm_notiSwitch addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
    [self.containerView insertSubview:qyParm_notiSwitch belowSubview:self.shadowView];
    self.qyParm_notiSwitch = qyParm_notiSwitch;
    
    
}



- (void)qyFunc_setNoticeStatus:(NSString *)status {
    
    
    self.qyParm_notiSwitch.on = [status isEqualToString:@"Y"];


}

- (void)switchAction:(UISwitch *)sender {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    if (self.settingType == 2) {
        if (sender.isOn == YES) {
            parameters[kHMD("status")] = @"Y";

        } else {
            parameters[kHMD("status")] = @"N";

        }
    }else{
        if (sender.isOn == YES) {
            parameters[kHMD("notice_gift_flg")] = @"Y";

        } else {
            parameters[kHMD("notice_gift_flg")] = @"N";

        }
    }
    NSString *url = kHMD("live/turntable/settingNotify");

    if (self.settingType == 0) {
        url = kHMD("live/egg/updateSetting");
    }else if (self.settingType == 1){
        url = kHMD("live/mining/updateSetting");

    }
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSString *notice_gift_flg = [data valueForKey:kHMD("notice_gift_flg")];
        if (weakSelf.settingType == 2) {
            notice_gift_flg = [data valueForKey:kHMD("status")];
        }
        if ([notice_gift_flg isEqualToString:@"Y"]) {

            sender.on = YES;
        } else {
            sender.on = NO;
        }
        if (weakSelf.qyParm_noticeSuccessHandler) {
            weakSelf.qyParm_noticeSuccessHandler(notice_gift_flg);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        sender.on = !sender.on;
    }];
}







- (void)layoutSubviews {
    [super layoutSubviews];
   
    
    CGFloat desLabelH = kScaleWidth(14);
    
    CGFloat detailLabelH = kScaleWidth(16);
    
    CGFloat margin = kScaleWidth(8);
    
    CGFloat detailLabelX = kMargin16;
    CGFloat detailLabelY = TITLE_HEIGHT + (self.containerView.height - TITLE_HEIGHT - kSafeAreaBottomHeight - desLabelH - detailLabelH - margin) * 0.5;
    CGFloat detailLabelW = kScaleWidth(200);
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
    
    CGFloat desLabelX = detailLabelX;
    CGFloat desLabelY = self.detailLabel.bottom + margin;
    CGFloat desLabelW = detailLabelW;
    self.qyParm_desLabel.frame = CGRectMake(desLabelX, desLabelY, desLabelW, desLabelH);
    
    
    CGFloat switchW = 51;
    CGFloat switchH = 31;
    CGFloat switchX = self.width - kMargin16 - switchW;
    CGFloat switchY = TITLE_HEIGHT + (self.containerView.height - TITLE_HEIGHT - kSafeAreaBottomHeight - switchH) * 0.5;
    self.qyParm_notiSwitch.frame = CGRectMake(switchX, switchY, switchW, switchH);
}

@end
