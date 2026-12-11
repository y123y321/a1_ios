
#import "QYCLA_PKRoomBaseCell.h"
#import "QYCLA_PKListModel.h"
#import "WHC_AutoLayout.h"



@interface QYCLA_PKRoomBaseCell ()

@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UIImageView *qyParm_iconImgView;
@property (strong, nonatomic) UILabel *qyParm_coinLabel;

@property (strong, nonatomic) UIButton *qyParm_canleBtn;
@property (strong, nonatomic) UIButton *qyParm_completeBtn;

@property(nonatomic, strong) UIView *onlienView;
@end


@implementation QYCLA_PKRoomBaseCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        [self initUI];
    }
    
    return self;
}


- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    
    self.qyParm_iconImgView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_iconImgView];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.titleLabel];
    
    
    self.qyParm_coinLabel = [[UILabel alloc] init];
    self.qyParm_coinLabel.textColor = kRGBColor(0xffffff,0.45);
    self.qyParm_coinLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_coinLabel];
    
    UIView *onlinv = [UIView new];
    onlinv.backgroundColor = kGreenColor;
    [self.contentView addSubview:onlinv];
    self.onlienView = onlinv;
    onlinv.layer.cornerRadius = kScaleWidth(4);
    
    [self qyParm_completeBtn];
    
    [self qyParm_canleBtn];
    
    float icon1H = kScaleWidth(44);

    [self.qyParm_iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(icon1H, icon1H));
        make.centerY.equalTo(self.contentView);
        make.left.equalTo(self.contentView).offset(kScaleWidth(kMargin16));
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_iconImgView);
        make.left.equalTo(self.qyParm_iconImgView.mas_right).offset(kScaleWidth(8));
        make.right.equalTo(self.qyParm_completeBtn.mas_left).offset(-kScaleWidth(8));
    }];
    
    onlinv.whc_SizeWH(kScaleWidth(8)).whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_iconImgView).whc_CenterYToView(0, self.qyParm_coinLabel);
    onlinv.hidden = true;
    self.qyParm_coinLabel.whc_TopSpaceToView(kScaleWidth(6), self.titleLabel).whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_iconImgView);
    

//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
        [self.qyParm_completeBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.5)];
//    });
}

- (void)setListModel:(QYCLA_PKListModel *)listModel {
    _listModel = listModel;
    
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:listModel.room_cover completion:nil];
    self.titleLabel.text = listModel.room_name;
    self.onlienView.hidden = true;
    self.qyParm_coinLabel.whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_iconImgView);
    
    [_qyParm_completeBtn setTitleColor:kColor(0x333333) forState:(UIControlStateNormal)];
    self.qyParm_coinLabel.textColor = kRGBColor(0xffffff,0.45);
    if (self.type == 0) {
        self.qyParm_coinLabel.text = listModel.mark;
        if ([listModel.mark isEqualToString:@"PK中"]) {
            self.qyParm_coinLabel.textColor = [UIColor colorWithPatternImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
                graColor.fromColor = kColor(0xC130CD);
                graColor.toColor = kColor(0x4257DA);
                graColor.type = QQGradualChangeTypeLeftToRight;
            } size:CGSizeMake(kScaleWidth(28), kScaleWidth(17)) cornerRadius:QQRadiusZero]];
        }else if ([listModel.mark isEqualToString:@"空闲"]){
            self.onlienView.hidden = false;
            self.qyParm_coinLabel.whc_LeftSpaceToView(kScaleWidth(8+8+3), self.qyParm_iconImgView);
        }
        
        
        if ([listModel.in_invite_flg isEqualToString:@"N"]) {

//            [_qyParm_completeBtn setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//                graColor.fromColor = kColor(0xC130CD);
//                graColor.toColor = kColor(0x4257DA);
//                graColor.type = QQGradualChangeTypeLeftToRight;
//            } size:_qyParm_completeBtn.size cornerRadius:QQRadiusMakeSame(kScaleWidth(12.5))] forState:UIControlStateNormal];
//            [_qyParm_completeBtn setBackgroundColor:[UIColor clearColor]];

            [_qyParm_completeBtn setBackgroundColor:kRGBColor(0xFAE04F,1)];
            [_qyParm_completeBtn setTitle:@"邀请PK" forState:(UIControlStateNormal)];
        } else {
            [_qyParm_completeBtn setBackgroundColor:kRGBColor(0x97893F,1)];
            [_qyParm_completeBtn setTitle:@"已邀请" forState:(UIControlStateNormal)];
//            [_qyParm_completeBtn setBackgroundImage:[UIImage new] forState:UIControlStateNormal];
            [_qyParm_completeBtn setTitleColor:kRGBColor(0x333333, 1) forState:(UIControlStateNormal)];

        }
    } else {
        [_qyParm_completeBtn setTitle:@"开始" forState:(UIControlStateNormal)];
        [_qyParm_completeBtn setBackgroundColor:kRGBColor(0xFAE04F,1)];
//        [_qyParm_completeBtn setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//            graColor.fromColor = kColor(0xC130CD);
//            graColor.toColor = kColor(0x4257DA);
//            graColor.type = QQGradualChangeTypeLeftToRight;
//        } size:_qyParm_completeBtn.size cornerRadius:QQRadiusMakeSame(kScaleWidth(12.5))] forState:UIControlStateNormal];

        self.qyParm_coinLabel.text = [listModel.room_pk_invite_create_time qyFunc_returnChatDateFromTimeStamp];
        _qyParm_canleBtn.hidden = false;
        
        
        [self.titleLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.qyParm_iconImgView);
            make.left.equalTo(self.qyParm_iconImgView.mas_right).offset(kScaleWidth(8));
            make.right.equalTo(self.qyParm_canleBtn.mas_left).offset(-kScaleWidth(8));
        }];
        
        
    }
    
}

- (UIButton *)qyParm_completeBtn {
    if (!_qyParm_completeBtn) {
        _qyParm_completeBtn = [[UIButton alloc] init];
//        [_qyParm_completeBtn setBackgroundColor:kColor(0x54A0FF)];
        [_qyParm_completeBtn titleLabel].font = kGlobelRegularFont(12);
        [_qyParm_completeBtn setTitleColor:kColor(0x333333) forState:(UIControlStateNormal)];
        [self.contentView addSubview:_qyParm_completeBtn];
        
        [_qyParm_completeBtn addTarget:self action:@selector(cilkAction:) forControlEvents:(UIControlEventTouchUpInside)];
        
        [_qyParm_completeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.right.offset(-kMargin16);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(64), kScaleWidth(25)));
        }];
    }
    return _qyParm_completeBtn;
}

- (UIButton *)qyParm_canleBtn {
    if (!_qyParm_canleBtn) {
        _qyParm_canleBtn = [[UIButton alloc] init];
        _qyParm_canleBtn.tag = XZPKTypeRefuse;
        _qyParm_canleBtn.hidden = true;
        [_qyParm_canleBtn setTitle:@"拒绝" forState:(UIControlStateNormal)];
        [_qyParm_canleBtn setBackgroundColor:[UIColor clearColor]];
        [_qyParm_canleBtn titleLabel].font = kGlobelRegularFont(12);
        [_qyParm_canleBtn setTitleColor:kColor(0x676A9B) forState:(UIControlStateNormal)];
        [self.contentView addSubview:_qyParm_canleBtn];
        
        [_qyParm_canleBtn addTarget:self action:@selector(cilkAction:) forControlEvents:(UIControlEventTouchUpInside)];
        [_qyParm_canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.right.equalTo(_qyParm_completeBtn.mas_left).offset(-kMargin16);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(64), kScaleWidth(25)));
        }];
        
        kCornerViewBorderRadius(_qyParm_canleBtn, kScaleWidth(12.5), 1, kColor(0x676A9B));
    }
    return _qyParm_canleBtn;
}

- (void)cilkAction:(UIButton *)action {
    
    XZPKType type = action.tag;
    
    if ([action.currentTitle isEqualToString:@"开始"]) {
        type = XZPKTypeAgree;
    } else {
        type = [action.currentTitle isEqualToString:@"拒绝"] ? XZPKTypeRefuse : XZPKTypeInvite;
    }
    if (self.qyParm_pkCilkAction) {
        self.qyParm_pkCilkAction(type, self.listModel);
    }
    
}




@end
