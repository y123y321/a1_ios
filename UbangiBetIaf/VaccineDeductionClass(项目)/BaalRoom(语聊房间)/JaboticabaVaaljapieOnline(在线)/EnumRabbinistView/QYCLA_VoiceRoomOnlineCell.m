
#import "QYCLA_VoiceRoomOnlineCell.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_VoiceRoomOnlineCell ()
@property (nonatomic, weak) UIButton *qyParm_followButton;

@property (nonatomic, weak) UIButton *qyParm_moreButton;
@property (nonatomic, strong) QYCLA_VoiceRoomOnlineLayout *layout;
@property (nonatomic, weak) UIImageView *qyParm_onlySexImageView;

//@property (nonatomic, weak) UIImageView *qyParm_cpImageView;

@end

static NSString *const reuseId = @"QYCLA_VoiceRoomOnlineCell";
@implementation QYCLA_VoiceRoomOnlineCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomOnlineCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomOnlineCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}




- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.qyParm_avatarImageView.userInteractionEnabled = YES;
    [self.qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];
    
    UIImageView *qyParm_onlySexImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_onlySexImageView];
    self.qyParm_onlySexImageView = qyParm_onlySexImageView;

    UIButton *qyParm_moreButton = [[UIButton alloc] init];
    [qyParm_moreButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_type_edit2")] forState:UIControlStateNormal];


    [qyParm_moreButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    
    UIButton *but = [UIButton new];
    [but setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kThemeAlphaColor(0.5);
        corner.radius = QQRadiusMakeSame(12.5);
    } size:CGSizeMake(kScaleWidth(64), 25)] forState:UIControlStateSelected];
    [but setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kThemeColor;
        corner.radius = QQRadiusMakeSame(12.5);
    } size:CGSizeMake(kScaleWidth(64), 25)] forState:UIControlStateNormal];
    [self.contentView addSubview:but];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitle:@"关注" forState:UIControlStateNormal];
    [but setTitle:@"已关注" forState:UIControlStateSelected];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.qyParm_followButton = but;
    but.whc_RightSpace(kMargin16).whc_CenterYToView(0, self.qyParm_nicknameLabel);
    [but addTarget:self action:@selector(touchFollow:) forControlEvents:UIControlEventTouchUpInside];

    qyParm_moreButton.whc_TopSpaceToView(15, but).whc_RightSpaceEqualView(but);
    
//    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("cp_seat_bottom"))];
//
//    [self.contentView addSubview:qyParm_img];
//    qyParm_img.hidden = true;
//    self.qyParm_cpImageView = qyParm_img;
}



- (void)touchFollow:(UIButton *)btn {
    if (btn.selected) {
        return;
    }
    [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:self.layout.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
        btn.selected = true;
        [Toast showTipsViewWithString:@"关注成功"];
    }];
}


- (void)qyFunc_tap {
    
    
    QYCLA_VoiceRoomOnlineModel *model = (QYCLA_VoiceRoomOnlineModel *)self.layout.qyParm_baseModel;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    
}

- (void)buttonClick {
    
    if (self.qyParm_moreHandler) {
        self.qyParm_moreHandler();
    }

}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout {
    [super qyFunc_setCellDataWithLayout:layout];
    self.layout = (QYCLA_VoiceRoomOnlineLayout *)layout;
    
    QYCLA_VoiceRoomOnlineModel *model = (QYCLA_VoiceRoomOnlineModel *)self.layout.qyParm_baseModel;
    
    if ([model.follow_flg isEqualToString:@"-1"]) {



        self.qyParm_followButton.hidden = YES;
    }else{
        self.qyParm_followButton.hidden = NO;
        if ([model.follow_flg isEqualToString:@"0"]) {



            self.qyParm_followButton.selected = NO;
        }else{
            self.qyParm_followButton.selected = true;
        }
    }

    if (self.qyParm_selfRoleType > model.roleType) {
        self.qyParm_moreButton.hidden = NO;
    } else {
        self.qyParm_moreButton.hidden = YES;
    }
//    if ([model.cp_flg isEqualToString:@"Y"]) {
//
//        self.qyParm_cpImageView.hidden = false;
//    }else{
//        self.qyParm_cpImageView.hidden = true;
//    }
    
    
    if (model.is_last_month_super_user.isNotBlank && [model.is_last_month_super_user isEqualToString:@"Y"]) {

        self.qyParm_nicknameLabel.textColor = kColor(0xFFFF47);
    }else{
        self.qyParm_nicknameLabel.textColor = kColor(0xffffff);
    }


    [self setNeedsLayout];
    [self layoutIfNeeded];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    

    
    
//    self.qyParm_cpImageView.frame = CGRectMake(0, self.layout.qyParm_avatarLayout.origin.y+kScaleWidth(36), kScaleWidth(45), kScaleWidth(19));
//    self.qyParm_cpImageView.centerX = self.qyParm_avatarImageView.centerX;

}

@end
