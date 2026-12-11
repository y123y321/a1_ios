
#import "QYCLA_XZHeatHeaderView.h"
#import "QYCLA_PublicLabel.h"
#import "UIColor+NewTT_CLHex.h"

#import "QYCLA_SPButton.h"
#import "QYCLA_WebBaseView.h"
#import "LEEAlert.h"
#import "QYCLA_VoiceRoomTool.h"


@interface QYCLA_XZHeatHeaderView ()

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *time;
@property (weak, nonatomic) IBOutlet UIView *centerView;


@property (weak, nonatomic) IBOutlet UILabel *qyParm_onLine;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_heatLabel;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_roomImg;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *roomName;
@property (weak, nonatomic) IBOutlet QYCLA_SPButton *qyParm_rightBtn;
@property (weak, nonatomic) IBOutlet QYCLA_SPButton *qyParm_rihtLabel;

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_hourNoIconImg;


@property (strong, nonatomic) NSArray *titles;

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *titleLabel;

@property (weak, nonatomic) IBOutlet UIView *qyParm_hourView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_hourName;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_hourHotLabel;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_hourImgView;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_hourUserImgView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_hourUserName;


@end

@implementation QYCLA_XZHeatHeaderView

lgf_XibViewForM(QYCLA_XZHeatHeaderView, kHMD("NewTT_XZHeatHeaderView"));


- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.centerView.backgroundColor = [UIColor bm_colorGradientChangeWithSize:CGSizeMake(self.centerView.width, self.centerView.height) direction:(IHGradientChangeDirectionLevel) startColor:kThemeColor3 endColor:kThemeColor];
    self.qyParm_hourView.backgroundColor = self.centerView.backgroundColor;
    self.qyParm_onLine.text = @"999\n当前在线";
    self.qyParm_heatLabel.text = @"999\n当前热度";
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.centerView qyFunc_cornerAllCornersWithCornerRadius:6];
        [self.qyParm_rihtLabel qyFunc_cornerByRoundingCorners:(UIRectCornerBottomLeft) cornerRadius:6];
        
    });
    
    
    
}

- (void)setModel:(QYCLA_HeatRankModel *)model {
    _model = model;
    self.time.text = model.rank_time;
    
    self.titleLabel.text = model.index == 0 ? @"实时热度排名" : @"上1小时热度排名";
    self.qyParm_hourView.hidden = model.index == 0 ? true : false;
    
    if (!self.qyParm_hourView.hidden) {
        if (model.list.count > 0) {
            [self.qyParm_hourImgView qyFunc_setImageWithUrl:model.list.firstObject.room_cover];
            self.qyParm_hourName.text = model.list.firstObject.room_name;
            self.qyParm_hourHotLabel.text = kstrForMat(@"热度: ",model.list.firstObject.room_hot_rank_total_value);
            self.qyParm_hourUserName.text = model.list.firstObject.user_nickname;
            [self.qyParm_hourUserImgView qyFunc_setImageWithUrl:model.list.firstObject.user_avatar];
            self.qyParm_hourNoIconImg.hidden = false;
        } else {
            self.qyParm_hourHotLabel.text = @"暂无排名";
            self.qyParm_hourNoIconImg.hidden = true;
        }
    } else {
        if (model.list.count > 0) {
            self.qyParm_onLine.text = kstrForMat(model.list.firstObject.room_online_count, @"\n在线人数");
            self.qyParm_heatLabel.text = kstrForMat(model.list.firstObject.room_hot_rank_total_value, @"\n当前热度");
            [self.qyParm_roomImg qyFunc_setImageWithUrl:model.list.firstObject.room_cover];
            self.roomName.text = model.list.firstObject.room_name;
            [self.qyParm_rihtLabel setImagePosition:(SPButtonImagePositionRight)];
            [self.qyParm_rihtLabel setImage:[UIImage imageNamed:model.list.firstObject.imgName] forState:(UIControlStateNormal)];
            [self.qyParm_rihtLabel setTitleColor:model.list.firstObject.textColor forState:(UIControlStateNormal)];
        }
    }
}

- (void)setModel2:(QYCLA_HeatRankModel *)model {
    _model = model;
    self.time.text = model.range;
    self.titles = @[@"实时排名",@"上期排名"];
    self.qyParm_rihtLabel.hidden = true;
    self.titleLabel.text = model.index == 0 ? @"实时热度排名" : @"上期热度排名";
    self.qyParm_hourView.hidden = model.index == 0 ? true : false;
    
    if (!self.qyParm_hourView.hidden) {
        if (model.list.count > 0) {
            [self.qyParm_hourImgView qyFunc_setImageWithUrl:model.list.firstObject.room_user_avatar];
            self.qyParm_hourName.text = model.list.firstObject.room_user_nickname;
            self.qyParm_hourHotLabel.text = kstrForMat(@"热度: ",model.list.firstObject.room_hot_value);
            self.qyParm_hourUserName.text = model.list.firstObject.user_nickname;
            [self.qyParm_hourUserImgView qyFunc_setImageWithUrl:model.list.firstObject.user_avatar];
            self.qyParm_hourNoIconImg.hidden = false;
        } else {
            self.qyParm_hourHotLabel.text = @"暂无排名";
            self.qyParm_hourNoIconImg.hidden = true;
        }
    } else {
        if (model.list.count > 0) {
            self.qyParm_onLine.text = kstrForMat(model.list.firstObject.room_online_count, @"\n在线人数");
            self.qyParm_heatLabel.text = kstrForMat(model.list.firstObject.room_hot_value, @"\n当前热度");
            [self.qyParm_roomImg qyFunc_setImageWithUrl:model.list.firstObject.room_user_avatar];
            self.roomName.text = model.list.firstObject.room_user_nickname;
            [self.qyParm_rihtLabel setImagePosition:(SPButtonImagePositionRight)];
            [self.qyParm_rihtLabel setImage:[UIImage imageNamed:model.list.firstObject.imgName] forState:(UIControlStateNormal)];
            [self.qyParm_rihtLabel setTitleColor:model.list.firstObject.textColor forState:(UIControlStateNormal)];
        }else{
            self.qyParm_onLine.text =@"0\n在线人数";
            self.qyParm_heatLabel.text = @"0\n当前热度";
        }
    }
}


- (IBAction)gzAction:(id)sender {
    
    QYCLA_WebBaseView *qyParm_web = [[QYCLA_WebBaseView alloc] init];
    [qyParm_web setUrl:self.model.rule_href];
    qyParm_web.size = CGSizeMake(kWidth, 500);
    
    LEEAlert.actionsheet.config
    .LeeTitle(@"规则")
    .
         LeeHeaderColor([UIColor clearColor]).
     LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
     LeeActionSheetBottomMargin(0).
     LeeCustomView(qyParm_web).
     LeeActionSheetBackgroundColor([UIColor whiteColor]).
     LeeMaxWidth(kWidth).
     LeeShow();
}

- (IBAction)pmAction:(UIButton *)sender {
    sender.selected = !sender.selected;
    
    if (!sender.selected) {
        [self.qyParm_menuView dismiss];
        return;
    }
    
    MJWeakSelf;
    YCMenuAction *action1 = [YCMenuAction actionWithTitle:self.titles.firstObject image:nil handler:^(YCMenuAction *action) {
        [weakSelf.qyParm_rightBtn setTitle:self.titles.firstObject forState:(UIControlStateNormal)];
        if (weakSelf.qyParm_timeSeleted) {
            weakSelf.qyParm_timeSeleted(0);
        }
        
        
    }];
    
    YCMenuAction *action2 = [YCMenuAction actionWithTitle:self.titles.lastObject image:nil handler:^(YCMenuAction *action) {
        [weakSelf.qyParm_rightBtn setTitle:self.titles.lastObject forState:(UIControlStateNormal)];
        if (self.qyParm_timeSeleted) {
            self.qyParm_timeSeleted(1);
        }
    }];
    CGFloat width = kScaleWidth(158);
    self.qyParm_menuView = [QYCLA_YCMenuView menuWithActions:@[action1,action2] width:width relyonView:sender];
    self.qyParm_menuView.qyParm_menuColor = [UIColor whiteColor];
    self.qyParm_menuView.qyParm_menuCellHeight = kScaleWidth(36);
    self.qyParm_menuView.qyParm_textFont = kGlobelRegularFont(14);
    self.qyParm_menuView.textColor = kColor(0x2b273a);
    [self.qyParm_menuView show];
}

- (NSArray *)titles {
    if (!_titles) {
        _titles =@[@"实时排名",@"上1小时排名"];
    }
    return _titles;
}
- (IBAction)roomAction:(id)sender {
    
    if (self.model.list.count <= 0) {
        return;
    }
    XZHeatRoomInfo *model = self.model.list.firstObject;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) { 




    }];
    
    if (_qyParm_disAction) {
        _qyParm_disAction();
    }
    
}

- (IBAction)nextRoom:(id)sender {
    
    
    if (self.model.list.count <= 0) {
        return;
    }
    XZHeatRoomInfo *model = self.model.list.firstObject;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
    }];
    
    if (_qyParm_disAction) {
        _qyParm_disAction();
    }
}

- (IBAction)userAction:(id)sender {
    
    if (self.model.list.count <= 0) {
        return;
    }
    XZHeatRoomInfo *model = self.model.list.firstObject;
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = model.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[data copy] completion:nil];
    
    if (_qyParm_disAction) {
        _qyParm_disAction();
    }
}

- (IBAction)qyParm_cilkAction:(id)sender {
    
    if (self.scrollSelf) {
        self.scrollSelf();
    }
    
}

@end
