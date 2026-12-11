
#import "QYCLA_NewOrderBaseCell.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_PublicLabel.h"

@interface QYCLA_NewOrderBaseCell ()

@property (strong, nonatomic) UIImageView *iconImgV;
@property (strong, nonatomic) UILabel *nameLab;
@property (strong, nonatomic) UILabel *tiplab;
@property (strong, nonatomic) UILabel *orderTypeLab;

@property (strong, nonatomic) UILabel *orderTime;
@property (strong, nonatomic) UILabel *orderInfo;
@property (strong, nonatomic) UILabel *orderSkTime;

@property (strong, nonatomic) PublicButton *leftBtn;
@property (strong, nonatomic) PublicButton *rightBtn;

@end

@implementation QYCLA_NewOrderBaseCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    self.backgroundColor = [UIColor clearColor];
    
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:bgCtView];
    
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(15));
        make.right.offset(-kScaleWidth(15));
        make.bottom.equalTo(self.contentView);
    }];
    
    kCornerViewBorderRadius(bgCtView, kScaleWidth(12), 0, [UIColor clearColor]);
    
    CGFloat wh = kScaleWidth(48);
    _iconImgV = [[UIImageView alloc] init];
    _iconImgV.userInteractionEnabled = true;
    
    [_iconImgV addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        
        if (_qyParm_cilkAction) {
            _qyParm_cilkAction(_qyParm_orderModel.user_id);
        }
        
    }]];
    [bgCtView addSubview:_iconImgV];
    
    [_iconImgV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(15));
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    
    [_iconImgV qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    
    _nameLab = [UILabel new];
    _nameLab.textColor = kTitleColor222;
    _nameLab.font = kGlobelRegularFont(14);
    [bgCtView addSubview:_nameLab];
    
    [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_iconImgV.mas_right).offset(kScaleWidth(8));
        make.top.equalTo(_iconImgV).offset(1);
    }];
    
    _tiplab = [UILabel new];
    _tiplab.textColor = kTitleColor999;
    _tiplab.font = kGlobelRegularFont(12);
    [bgCtView addSubview:_tiplab];
    
    [_tiplab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_nameLab);
        make.top.equalTo(_nameLab.mas_bottom).offset(kScaleWidth(9));
    }];
    
    
    _orderTypeLab = [UILabel new];
    _orderTypeLab.textColor = kTitleColor222;
    _orderTypeLab.font = kGlobelMediumFont(14);
    [bgCtView addSubview:_orderTypeLab];
    
    [_orderTypeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_nameLab);
        make.right.offset(-kMargin16);
    }];
    
    UIView *lineView = [[UIView alloc] init];
    lineView.backgroundColor = kLineColor;
    [bgCtView addSubview:lineView];
    
    [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_iconImgV);
        make.right.equalTo(_orderTypeLab);
        make.top.equalTo(_tiplab.mas_bottom).offset(kMargin16);
        make.height.offset(1);
    }];
    
    
    __block UILabel *fristLab;
    
    NSArray *arr = @[@"下单时间：",@"陪伴方式：",@"陪伴时长："];
    
    [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UILabel *orderLab = [UILabel new];
        orderLab.textColor = kTitleColor222;
        orderLab.font = kGlobelMediumFont(14);
        [bgCtView addSubview:orderLab];
        
        [orderLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(_iconImgV);
            make.right.equalTo(_orderTypeLab);
            if (fristLab) {
                make.top.equalTo(fristLab.mas_bottom).offset(kScaleWidth(12));
            } else {
                make.top.equalTo(lineView.mas_bottom).offset(kMargin16);
            }
        }];
        fristLab = orderLab;
        
        if (idx == 0) {
            self.orderTime = orderLab;
        } else if (idx ==1) {
            self.orderInfo = orderLab;
        } else {
            self.orderSkTime = orderLab;
        }
    }];
    
    MJWeakSelf;
    PublicButton *defaultBtn = nil;
    for (int i = 0; i < 2; i++) {
        PublicButton *btn = [[PublicButton alloc] init];
        [btn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(PublicButton *sender) {
            if (weakSelf.orderCilkAction) {
                weakSelf.orderCilkAction(sender.currentTitle, weakSelf.qyParm_orderModel);
            }
        }];
        btn.titleLabel.font = kGlobelMediumFont(11);
        btn.hidden = true;
        btn.type = 0;
        [bgCtView addSubview:btn];
        [btn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(76), kScaleWidth(28)));
            if (i == 0) {
                make.right.offset(-kMargin16);
                self.rightBtn = btn;
            } else {
                make.right.equalTo(defaultBtn.mas_left).offset(-kMargin16);
                self.leftBtn = btn;
            }
            make.bottom.offset(-kMargin16);
        }];
        defaultBtn = btn;
    }

    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.leftBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14)];
        [self.rightBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14)];
    });
}


- (void)setQyParm_orderModel:(QYCLA_OrderModel *)qyParm_orderModel {
    _qyParm_orderModel = qyParm_orderModel;
    



    
    _nameLab.text = qyParm_orderModel.user_nickname;
    
    _tiplab.text = qyParm_orderModel.skill_name;
    _orderTypeLab.text = [_qyParm_orderModel getStatusText:_qyParm_orderModel.order_status isPay:_qyParm_isPay];
    
    _orderTime.attributedText = [self getFristString:@"下单时间：" senderString:[_qyParm_orderModel.order_start_time qyFunc_returnDateFromTimeStamp]];
    _orderInfo.attributedText = [self getFristString:@"陪伴方式：" senderString:qyParm_orderModel.order_accompany_type];
    _orderSkTime.attributedText = [self getFristString:@"陪伴时长：" senderString:qyParm_orderModel.order_skill_unit];
    [_iconImgV qyFunc_setImageWithUrl:qyParm_orderModel.user_avatar];
    
    NSArray *arr = [[NSMutableArray arrayWithArray:[qyParm_orderModel getListTitleWithType:!self.qyParm_isPay]] reverseObjectEnumerator].allObjects;

    if (arr.count <= 0) {
        self.leftBtn.hidden = true;
        self.rightBtn.hidden = true;
    } else {
        self.leftBtn.hidden = true;
        self.rightBtn.hidden = true;
        [arr enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (idx == 0) {
                self.rightBtn.hidden = false;
                [self.rightBtn setTitle:obj[kHMD("title")] forState:(UIControlStateNormal)];

            } else {
                self.leftBtn.hidden = false;
                [self.leftBtn setTitle:obj[kHMD("title")] forState:(UIControlStateNormal)];

            }
        }];
    }
    
    
    
}


- (NSMutableAttributedString *)getFristString:(NSString *)string senderString:(NSString *)senderString {
    
    NSMutableAttributedString *string1 = [[NSMutableAttributedString alloc] initWithString:string];
    string1.yy_color = kTitleColor222;
    string1.yy_font = kGlobelMediumFont(14);
    
    NSMutableAttributedString *string2 = [[NSMutableAttributedString alloc] initWithString:senderString];
    string2.yy_color = kTitleColor999;
    string2.yy_font = kGlobelRegularFont(14);
    
    [string1 appendAttributedString:string2];
    
    return string1;
}


@end
