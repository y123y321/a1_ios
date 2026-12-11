
#import "QYCLA_NewIncomeCell.h"
#import "QYCLA_OrderModel.h"

@interface QYCLA_NewIncomeCell ()

@property (strong, nonatomic) UIImageView *iconImgV;
@property (strong, nonatomic) UILabel *nameLab;
@property (strong, nonatomic) UILabel *tiplab;
@property (strong, nonatomic) UILabel *orderTypeLab;

@property (strong, nonatomic) UILabel *orderTime;
@property (strong, nonatomic) UILabel *orderInfo;

@end

@implementation QYCLA_NewIncomeCell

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
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [bgCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });
    
    CGFloat wh = kScaleWidth(48);
    _iconImgV = [[UIImageView alloc] init];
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
        make.left.equalTo(_iconImgV.mas_right).offset(kScaleWidth(5));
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
    _orderTypeLab.textColor = kThemeColor;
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
    
    NSArray *arr = @[@"",@""];



    
    [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UILabel *orderLab = [UILabel new];
        orderLab.textColor = kTitleColor999;
        orderLab.font = kGlobelMediumFont(12);
        [bgCtView addSubview:orderLab];
        
        [orderLab mas_makeConstraints:^(MASConstraintMaker *make) {
        
            make.top.equalTo(lineView.mas_bottom).offset(kMargin16);
            if (idx == 0) {
                make.left.equalTo(_iconImgV);
            } else {
                make.right.equalTo(_orderTypeLab);
            }
        }];
        fristLab = orderLab;
        
        if (idx == 0) {
            self.orderInfo = orderLab;
        } else if (idx ==1) {
            self.orderTime = orderLab;
        }
    }];
    
}

- (void)setQyParm_orderModel:(QYCLA_OrderModel *)qyParm_orderModel {
    _qyParm_orderModel = qyParm_orderModel;
    
    _nameLab.text = qyParm_orderModel.user_nickname;
    
    _tiplab.text = qyParm_orderModel.skill_name;
    _orderTypeLab.text = [NSString stringWithFormat:@"+%.2f%@",qyParm_orderModel.order_get_dot.floatValue,kDotName];;
    
    _orderTime.text = [qyParm_orderModel.order_finish_time qyFunc_returnMDHMSFromTimeStamp];;
    _orderInfo.text = [NSString stringWithFormat:@"%@%@",qyParm_orderModel.skill_name,qyParm_orderModel.skill_single_unit];
    
    [_iconImgV qyFunc_setImageWithUrl:qyParm_orderModel.user_avatar];
    
}


@end
