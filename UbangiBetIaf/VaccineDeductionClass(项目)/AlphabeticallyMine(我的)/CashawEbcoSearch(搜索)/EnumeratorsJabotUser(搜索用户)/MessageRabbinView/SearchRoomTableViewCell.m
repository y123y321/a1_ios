//
//  SearchRoomTableViewCell.m
//  QYPUCT
//
//  Created by panda on 5/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "SearchRoomTableViewCell.h"
#import "RequestManager.h"

@interface SearchRoomTableViewCell ()

@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_headImg;
@property (nonatomic, strong) UILabel *qyParm_nameLab;

@property (strong, nonatomic) UIImageView *qyParm_category;

@property (nonatomic, strong) UILabel *qyParm_roomTypeLabel;
@property (nonatomic, strong) UIImageView *qyParm_roomTypeView;


@property (nonatomic, strong) UILabel *qyParm_idLabel;
@property (nonatomic, strong) QYCLA_GradientButton *collectionBtn;

@end


@implementation SearchRoomTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
        
    }
    return self;
}

-(void)initUI{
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
        make.width.height.offset(kScaleWidth(60));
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

   
    self.qyParm_category = [[UIImageView alloc] init];
    [contentView addSubview:self.qyParm_category];
    [self.qyParm_category mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(43));
        make.height.offset(kScaleWidth(14));
        make.left.equalTo(self.qyParm_nameLab);
        make.top.equalTo(self.qyParm_nameLab.mas_bottom).offset(kScaleWidth(5));
    }];
    
    
    self.qyParm_roomTypeView = [UIImageView new];
    [contentView addSubview:self.qyParm_roomTypeView];
    [self.qyParm_roomTypeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(15));
        make.left.equalTo(self.qyParm_category.mas_right).offset(kScaleWidth(5));
        make.centerY.equalTo(self.qyParm_category);
    }];
    
    SDAnimatedImage *image = [SDAnimatedImage imageNamed:[kHMD("discovery_white_proess")qyFunc_AppendGif]];
    SDAnimatedImageView *qyParm_amplitudeView = [[SDAnimatedImageView alloc] initWithImage:image];
    [self.qyParm_roomTypeView addSubview:qyParm_amplitudeView];
    [qyParm_amplitudeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(8));
        make.left.offset(kScaleWidth(4));
        make.centerY.offset(0);
    }];
    
    self.qyParm_roomTypeLabel = [UILabel new];
    self.qyParm_roomTypeLabel.textColor = [UIColor whiteColor];
    self.qyParm_roomTypeLabel.font = kGlobelRegularFont(10);
    [self.qyParm_roomTypeView addSubview:self.qyParm_roomTypeLabel];
    [self.qyParm_roomTypeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.left.equalTo(qyParm_amplitudeView.mas_right).offset(kScaleWidth(2));
        make.right.offset(kScaleWidth(4));
    }];

    
    self.qyParm_idLabel = [[UILabel alloc] init];
    self.qyParm_idLabel.textColor = kColor(0x9294AB);
    self.qyParm_idLabel.font = kGlobelRegularFont(12);
    [contentView  addSubview:self.qyParm_idLabel];
    [self.qyParm_idLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nameLab);
        make.top.equalTo(self.qyParm_category.mas_bottom).offset(kScaleWidth(5));
    }];
    
    [contentView addSubview:self.collectionBtn];
    [self.collectionBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(64));
        make.height.offset(kScaleWidth(24));
        make.right.offset(-kScaleWidth(16));
        make.centerY.offset(0);
    }];
    
    kCornerViewBorderRadius(self.qyParm_headImg, kScaleWidth(8), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(self.collectionBtn, kScaleWidth(12), 0, [UIColor clearColor]);
    
    
}
-(void)setModel:(QYCLA_HomeCategoryModel *)model{
    _model = model;
    
    [self.qyParm_headImg qyFunc_setImagePlaceWithUrl:model.room_cover];
    
    self.qyParm_nameLab.text = model.room_name;
    
    [self.qyParm_category qyFunc_setImagePlaceWithUrl:model.category_bg];

    if ([model.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        self.qyParm_roomTypeLabel.text = @"直播间";
        [self.qyParm_roomTypeView setImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
               graColor.fromColor = kColor(0x9F7FFF);
               graColor.toColor = kColor(0xB53EFF);
               graColor.type = QQGradualChangeTypeLeftToRight;
        } size:CGSizeMake(kScaleWidth(48), kScaleWidth(15)) cornerRadius:QQRadiusMakeSame(kScaleWidth(3))]];
       }else{
        self.qyParm_roomTypeLabel.text = @"派对房间";
        [self.qyParm_roomTypeView setImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
               graColor.fromColor = kColor(0xFF7FC1);
               graColor.toColor = kColor(0xF43EFF);
               graColor.type = QQGradualChangeTypeLeftToRight;
        } size:CGSizeMake(kScaleWidth(58), kScaleWidth(15)) cornerRadius:QQRadiusMakeSame(kScaleWidth(3))]];
    }
    
    self.qyParm_idLabel.text = [NSString stringWithFormat:@"ID:%@",model.room_number];
       
    if ([model.collectFlg isEqualToString:@"Y"]) {
        self.collectionBtn.selected = YES;
        self.collectionBtn.qyParm_gradientColorArrays = @[kColor(0xCAF7FF),kColor(0xC9D8FF)];
    }else{
        self.collectionBtn.selected = false;
        self.collectionBtn.qyParm_gradientColorArrays = @[kColor(0x68E8FF),kColor(0x658EFF)];
    }
    
}




- (QYCLA_GradientButton *)collectionBtn{
    if (!_collectionBtn) {
        _collectionBtn = [[QYCLA_GradientButton alloc] init];
        _collectionBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
        [_collectionBtn setTitle:@"收藏" forState:UIControlStateNormal];
        [_collectionBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
        [_collectionBtn setTitle:@"已收藏" forState:UIControlStateSelected];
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

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
