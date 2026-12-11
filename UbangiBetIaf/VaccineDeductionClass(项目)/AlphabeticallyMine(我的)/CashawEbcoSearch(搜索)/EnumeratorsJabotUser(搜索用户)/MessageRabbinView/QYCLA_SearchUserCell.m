
#import "QYCLA_SearchUserCell.h"

@interface QYCLA_SearchUserCell ()

@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_headImg;
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (strong, nonatomic) UIImageView *qyParm_sexImg;

@property (strong, nonatomic) UILabel *qyParm_onlineLab;
@property (strong, nonatomic) UIView *onlineImg;

@property (nonatomic, strong) UILabel *qyParm_idLabel;
@property (nonatomic, strong) QYCLA_GradientButton *collectionBtn;

@end
@implementation QYCLA_SearchUserCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;
    
    UIView *contentView = [UIView new];
    contentView.layer.cornerRadius = kScaleWidth(8);
    contentView.layer.backgroundColor = kWhiteColor.CGColor;
    contentView.layer.masksToBounds = true;
    [self.contentView addSubview:contentView];
    
    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(6));
        make.left.offset(kScaleWidth(12));
        make.right.offset(-kScaleWidth(12));
        make.bottom.offset(kScaleWidth(6));
    }];
    
    self.qyParm_headImg = [[QYCLA_BUserImageView alloc]init];
    self.qyParm_headImg.contentMode = UIViewContentModeScaleAspectFill;
    [contentView addSubview:self.qyParm_headImg];
    [self.qyParm_headImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(52));
        make.left.offset(kScaleWidth(12));
        make.centerY.offset(0);
    }];
    
    self.qyParm_nameLab = [[UILabel alloc]init];
    [self.qyParm_nameLab setFont:kGlobelMediumFont(15)];
    [self.qyParm_nameLab setTextColor:kColor(0x181818)];
    [contentView addSubview:self.qyParm_nameLab];
    [self.qyParm_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_headImg.mas_right).offset(kScaleWidth(8));
        make.top.equalTo(self.qyParm_headImg);
    }];

    self.qyParm_sexImg = [UIImageView new];
    [contentView addSubview:self.qyParm_sexImg];
    [self.qyParm_sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
           make.width.height.offset(kScaleWidth(14));
           make.centerY.equalTo(self.qyParm_nameLab);
           make.left.equalTo(self.qyParm_nameLab.mas_right).offset(kScaleWidth(3));
    }];
    
    self.qyParm_onlineLab  = [UILabel newLabByColor:kColor(0x0CE469) font:kGlobelRegularFont(11)];
    self.qyParm_onlineLab.text = @"     在线  ";
    [contentView addSubview:self.qyParm_onlineLab];
    [self.qyParm_onlineLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nameLab);
        make.top.equalTo(self.qyParm_nameLab.mas_bottom).offset(kScaleWidth(6));
    }];
    
    self.onlineImg = [[UIView alloc] init];
    self.onlineImg.backgroundColor = kColor(0x0CE469);
    [self.qyParm_onlineLab addSubview:self.onlineImg];
    [self.onlineImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.width.height.offset(kScaleWidth(4));
        make.left.offset(kScaleWidth(4));
    }];
 

    self.qyParm_idLabel = [[UILabel alloc] init];
    self.qyParm_idLabel.textColor = kColor(0x9294AB);
    self.qyParm_idLabel.font = kGlobelRegularFont(12);
    [contentView  addSubview:self.qyParm_idLabel];
    [self.qyParm_idLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_onlineLab.mas_right);
        make.centerY.equalTo(self.qyParm_onlineLab);
    }];
    
    [contentView addSubview:self.collectionBtn];
    [self.collectionBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(64));
        make.height.offset(kScaleWidth(24));
        make.right.offset(-kScaleWidth(16));
        make.centerY.offset(0);
    }];
    
    kCornerViewBorderRadius(self.qyParm_headImg, kScaleWidth(36), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(self.onlineImg, kScaleWidth(2), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(self.collectionBtn, kScaleWidth(12), 0, [UIColor clearColor]);

}

-(void)setModel:(QYCLA_UserRelationBaseModel *)model{
    _model = model;
    
    
    [self.qyParm_headImg qyFunc_setImagePlaceWithUrl:model.user_avatar];
    
    self.qyParm_nameLab.text = model.user_nickname;
    
    self.qyParm_sexImg.image = [UIImage imageNamed:[model.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    
    if ([model.user_online_flg isEqualToString:@"Y"]) {
       self.onlineImg.backgroundColor = kColor(0x0CE469);
       self.qyParm_onlineLab.text = @"   在线  ";
       self.qyParm_onlineLab.textColor = kColor(0x0CE469);
   }else{
       self.onlineImg.backgroundColor = kColor(0x8498C7);
       self.qyParm_onlineLab.text = @"   离线  ";
       self.qyParm_onlineLab.textColor = kColor(0x8498C7);
   }

    self.qyParm_idLabel.text = [NSString stringWithFormat:@"ID:%@",model.user_number];
       
    if ([model.user_follow_flg isEqualToString:@"Y"]) {
        self.collectionBtn.selected = YES;
        self.collectionBtn.qyParm_gradientColorArrays = @[kColor(0xF9E6C7),kColor(0xF8D5CF)];
    }else{
        self.collectionBtn.selected = false;
        self.collectionBtn.qyParm_gradientColorArrays = @[kColor(0xFFC568),kColor(0xFD9380)];
    }
}




- (void)qyFunc_serarchStr:(NSString *)searchStr {
//    if (!searchStr.isNotBlank) {
//          return;
//      }
//    self.qyParm_nicknameLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_nicknameLabel.text substring:searchStr];
}

    
- (QYCLA_GradientButton *)collectionBtn{
    if (!_collectionBtn) {
        _collectionBtn = [[QYCLA_GradientButton alloc] init];
        _collectionBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
        [_collectionBtn setTitle:@"关注" forState:UIControlStateNormal];
        [_collectionBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
        [_collectionBtn setTitle:@"已关注" forState:UIControlStateSelected];
        [_collectionBtn setTitleColor:kWhiteColor forState:UIControlStateSelected];
        _collectionBtn.titleLabel.font = kGlobelMediumFont(11);
        
        _collectionBtn.layer.cornerRadius = kScaleWidth(12);
        _collectionBtn.layer.masksToBounds = true;
        [_collectionBtn addTarget: self action:@selector(collectionClick) forControlEvents:UIControlEventTouchUpInside];
        
      
    }
    return _collectionBtn;
}
- (void)collectionClick{
    if (self.collecClick) {
        self.collecClick();
    }
    
}

@end
