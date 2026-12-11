//
//  TFBtwRelationTableViewCell.m
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwRelationTableViewCell.h"
#import "LEEAlert.h"

@interface TFBtwRelationTableViewCell ()
@property (nonatomic,weak)  UIImageView *imgBg;
@property(nonatomic, weak) QYCLA_BUserImageView *lefticonView;
@property(nonatomic, weak) QYCLA_BUserImageView *righticonView;
@property(nonatomic, weak) YYLabel *nickLab;
@property(nonatomic, weak) UILabel *relationTimeLab;
@property(nonatomic, weak) UILabel *relationValueLab;
@property(nonatomic, weak) UILabel *userLevel;
@property(nonatomic, weak) YYLabel *levelContet;
@property (nonatomic,strong)  UIImageView *iconImg;
@property (nonatomic,strong) ListByCategoryIdModel * model;
@property (nonatomic,strong) UIButton * deleteBtn;

@end

@implementation TFBtwRelationTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initView];
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        self.contentView.backgroundColor = [UIColor clearColor];
    }
    return self;
}

-(void)initView{
    
    UIImageView *imgBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"btw_relation_my_bg"]];
    [self.contentView addSubview:imgBg];
    self.imgBg = imgBg;
    
    
    QYCLA_BUserImageView *rightImg = [QYCLA_BUserImageView new];
    [self.contentView addSubview:rightImg];
    QYCLA_BUserImageView *leftImg = [QYCLA_BUserImageView new];
    [self.contentView addSubview:leftImg];

    kWeakSelf
    [rightImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:weakSelf.model.user_id];
    }]];
    
    leftImg.layer.cornerRadius = kScaleWidth(28);
    leftImg.layer.masksToBounds = true;
    leftImg.layer.borderColor = kColor(0xffffff).CGColor;
    leftImg.layer.borderWidth = 1;
    
    rightImg.layer.cornerRadius = kScaleWidth(28);
    rightImg.layer.masksToBounds = true;
    rightImg.layer.borderColor = kColor(0xffffff).CGColor;
    rightImg.layer.borderWidth = 1;

    self.lefticonView = leftImg;
    self.righticonView = rightImg;
    
    YYLabel *nickLab = [[YYLabel alloc] init];
    nickLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:nickLab];
    self.nickLab = nickLab;
    
    
    
    UILabel *relationTitle = [UILabel newLabByColor:kColor(0x8B5510) font:kGlobelMediumFont(11)];
    relationTitle.text = @"关系剩余：";
    [self.contentView addSubview:relationTitle];
    
    UILabel *relationTime = [UILabel newLabByColor:kColor(0x664216) font:kGlobelMediumFont(12)];
    [self.contentView addSubview:relationTime];
    self.relationTimeLab = relationTime;
    
    UILabel *relationLab = [UILabel newLabByColor:kColor(0x664216) font:kGlobelMediumFont(12)];
    relationLab.text = @"亲密度：";
    [self.contentView addSubview:relationLab];
    self.relationValueLab = relationLab;
    
    UILabel *userLevel = [UILabel newLabByColor:kColor(0xE9D19D) font:kGlobelSemiboldFont(15)];
    [self.contentView addSubview:userLevel];
    self.userLevel = userLevel;
    
    YYLabel *levelContet = [[YYLabel alloc] init];
    levelContet.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:levelContet];
    self.levelContet = levelContet;
    
    [imgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.top.offset(kScaleWidth(5));
        make.bottom.offset(-kScaleWidth(5));
    }];
    [leftImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(56));
        make.width.offset(kScaleWidth(56));
        make.left.equalTo(imgBg).offset(kScaleWidth(14));
        make.top.equalTo(imgBg).offset(kScaleWidth(24));
    }];
    
    [rightImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(56));
        make.width.offset(kScaleWidth(56));
        make.left.equalTo(imgBg).offset(kScaleWidth(54));
        make.top.equalTo(imgBg).offset(kScaleWidth(24));
    }];
    [nickLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(rightImg);
        make.left.equalTo(rightImg.mas_right).offset(kScaleWidth(20));
    }];
 
    
    [relationTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(20));
        make.top.equalTo(nickLab.mas_bottom).offset(kScaleWidth(8));
        make.left.equalTo(nickLab);
    }];
    [relationTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(relationTitle);
        make.left.equalTo(relationTitle.mas_right);
    }];
    
    [relationLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(relationTitle.mas_bottom);
        make.height.offset(kScaleWidth(20));
        make.left.equalTo(relationTitle);
    }];

    [userLevel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(imgBg).offset(-kScaleWidth(20));
        make.top.equalTo(imgBg);
        make.height.offset(kScaleWidth(18));
    }];

    [levelContet mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(imgBg.mas_left).offset(kScaleWidth(12));
        make.bottom.equalTo(imgBg.mas_bottom).offset(-kScaleWidth(10));
    }];
    
    [self.deleteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(imgBg).offset(-kScaleWidth(12));
        make.bottom.equalTo(imgBg).offset(-kScaleWidth(5));
        make.height.offset(kScaleWidth(24));
        make.width.offset(kScaleWidth(64));
    }];
}

-(void)initData:(ListByCategoryIdModel *)model cateModel:(IntimacyCategoryModel *)cateModel user:(QYCLA_UserModel *)user{
    
    self.model = model;
    NSMutableAttributedString *leftNick = [[NSMutableAttributedString alloc] initWithString:[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname];
    leftNick.yy_font = kGlobelMediumFont(12);
    leftNick.yy_color = kColor(0x201B13);
    
    [self.iconImg qyFunc_setImageWithUrl:cateModel.intimacy_category_icon_3];
    self.iconImg.size = CGSizeMake(kScaleWidth(28), kScaleWidth(18));
    
    NSMutableAttributedString *imgNick = [NSMutableAttributedString yy_attachmentStringWithContent:self.iconImg contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(28), kScaleWidth(18)) alignToFont:kGlobelRegularFont(11) alignment:YYTextVerticalAlignmentCenter];
    
    
    NSMutableAttributedString *rightNick = [[NSMutableAttributedString alloc] initWithString:model.user_nickname];
    rightNick.yy_font = kGlobelMediumFont(12);
    rightNick.yy_color = kColor(0x201B13);
    
    [leftNick appendAttributedString:imgNick];
    [leftNick appendAttributedString:rightNick];
    self.nickLab.attributedText = leftNick;

    [self.lefticonView qyFunc_setImageWithUrl:user.user_avatar];
    [self.righticonView qyFunc_setImageWithUrl:model.user_avatar];
    
    
    NSString *timeText = @"";
    if ([model.build_hour_duration isEqualToString:@"-1"] ) {
        timeText = @"永久";
    }else{
        timeText = [NSString stringWithFormat:@"%@天%@时%@分",model.build_day_duration,model.build_hour_duration,model.build_minute_duration];
    }
    self.relationTimeLab.text = timeText;
    
    self.relationValueLab.text = [NSString stringWithFormat:@"亲密度：%@",model.user_exp];
    
    self.userLevel.text = [NSString stringWithFormat:@"LV.%@",model.user_level];
    
    if (model.user_exp.floatValue > model.level_exp_end.floatValue) {
       
        NSMutableAttributedString *str = [[NSMutableAttributedString alloc] initWithString:@"恭喜你已经达到满级了"];
        str.yy_font = kGlobelMediumFont(11);
        str.yy_color = kColor(0x664216);
        self.levelContet.attributedText = str;
        
    }else{
        
        NSMutableAttributedString *str = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"距离升级至%@ Lv.%d 还需",model.intimacy_category_name,(model.user_level.intValue +1)]];
        str.yy_font = kGlobelMediumFont(11);
        str.yy_color = kColor(0x664216);
        
        CGFloat valueSpace = model.level_exp_end.floatValue - model.user_exp.floatValue;
        NSMutableAttributedString *value = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%.0f",valueSpace]];
        value.yy_font = kGlobelMediumFont(11);
        value.yy_color = kColor(0xFF4E25);
        
        NSMutableAttributedString *str01 = [[NSMutableAttributedString alloc] initWithString:@"亲密值"];
        str01.yy_font = kGlobelMediumFont(11);
        str01.yy_color = kColor(0x664216);
        
        [str appendAttributedString:value];
        [str appendAttributedString:str01];

        self.levelContet.attributedText = str;
    }
    
    
 
    
    if (model.selete) {
        self.deleteBtn.hidden = false;
    }else{
        self.deleteBtn.hidden = true;
    }
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}
-(UIImageView *)iconImg{
    if (!_iconImg) {
        _iconImg = [[UIImageView alloc] init];
        _iconImg.contentMode =UIViewContentModeScaleToFill;
    }
    return _iconImg;
}
-(UIButton *)deleteBtn{
    if (!_deleteBtn) {
        _deleteBtn = [[UIButton alloc] init];
        [_deleteBtn setTitle:@"解除关系" forState:UIControlStateNormal];
        _deleteBtn.titleLabel.font = kGlobelMediumFont(11);
        [_deleteBtn setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
        _deleteBtn.backgroundColor = kColor(0xFF4E25);
        _deleteBtn.layer.cornerRadius = kScaleWidth(5);
        _deleteBtn.layer.masksToBounds = true;
        [_deleteBtn addTarget:self action:@selector(deleteClick) forControlEvents:UIControlEventTouchUpInside];
        [self.contentView addSubview:_deleteBtn];
    }
    return _deleteBtn;
}
-(void)deleteClick{
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/coinToUnbindRelation") pamameters:@{kHMD("user_intimacy_id"):self.model.user_intimacy_id} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSString *coint = [NSString stringWithFormat:@"%@",responseObject[@"d"]];
        [self alert:coint];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
    
}

-(void)alert:(NSString *)coint{
    
    kWeakObj(self)
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = @"解除关系";
        label.font = kGlobelMediumFont(13);
        label.textColor = kWhiteColor;
    })
    .LeeAddContent(^(UILabel * _Nonnull label) {
        
        NSString * text = [NSString stringWithFormat:@"是否确认花费%@钻石与用户昵称解除 %@LV.%@关系，关系解除后，亲密值将立即清零！\n（PS：解除关系后，会立即从双方的关系列表内移除，确定后，无法恢复）",coint,self.model.intimacy_category_name,self.model.user_level];
        label.text = text;
        label.font = kGlobelRegularFont(11);
        label.textColor = kColor(0xB48670);
        
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kColor(0xFFCD9D);
        action.title = @"我再想想";
        action.titleColor = kWhiteColor;
        action.backgroundHighlightColor = kColor(0x513323);
        action.font = kGlobelMediumFont(13);
        action.borderPosition = LEEActionBorderPositionTop | LEEActionBorderPositionBottom | LEEActionBorderPositionLeft | LEEActionBorderPositionRight;
        action.backgroundColor = kColor(0x513323);
        action.clickBlock = ^{
           
        };
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 10, 20, 20);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kColor(0xFFCD9D);
        action.title = @"立即解除";
        action.titleColor = kWhiteColor;
        action.backgroundHighlightColor = kColor(0x513323);
        action.font = kGlobelMediumFont(13);
        action.borderPosition = LEEActionBorderPositionTop | LEEActionBorderPositionBottom | LEEActionBorderPositionLeft | LEEActionBorderPositionRight;
        action.backgroundColor = kColor(0x513323);
        action.clickBlock = ^{
            kWeakObj(self)
            [QYCLA_CommonRequestManager qyFunc_btwsplitIntWithParameters:@{kHMD("user_intimacy_id"):self.model.user_intimacy_id} qySucHandler:^(id  _Nonnull responseObject) {
                
                kStrongObj(self)
                [QYCLA_MGJRouter openURL:kHMD("qyFunc_jcgxReload")];

                [Toast showTipsViewWithString:@"关系已解除"];
                [[NSNotificationCenter defaultCenter] postNotificationName:@"kNotificationDeleteRealtionPreson" object:nil];
                [LEEAlert closeWithCompletionBlock:^{
                    if (self.deleteRelation){
                        self.deleteRelation();
                    }
                }];
            }];
        };
    })
    .LeeQueue(true)
    .LeeHeaderColor(kColor(0x513323))
    .LeePriority(100)
    .LeeShow();
}
@end
