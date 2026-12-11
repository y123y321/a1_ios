
#import "QYCLA_NewOrderRefundView.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_XZTimeCountdown.h"

@interface QYCLA_NewOrderRefundView ()

@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) UILabel *qyParm_infoLabel;

@property (strong, nonatomic) NSMutableArray <UILabel*> *leftLabs;
@property (strong, nonatomic) NSMutableArray <UILabel*> *rightLabs;

@property (strong, nonatomic) NSMutableArray <UIButton*> *bottomBtns;

@property (strong, nonatomic) UIView *bottomView;
@property (strong, nonatomic) UIView *headerView;

@property (strong, nonatomic) UIView *bgCtView;


@end

@implementation QYCLA_NewOrderRefundView



- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    _leftLabs = @[].mutableCopy;
    _rightLabs = @[].mutableCopy;
    _bottomBtns = @[].mutableCopy;
    
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kColor(0xffffff);
    [self addSubview:bgCtView];
    self.bgCtView = bgCtView;
    
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self);
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
    }];
    
    UIView *headerView = [[UIView alloc] init];
    self.headerView = headerView;
    [bgCtView addSubview:headerView];
    [headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(bgCtView);
    }];
    
    
    UIView *bottomView = [[UIView alloc] init];
    [self addSubview:bottomView];
    [bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(bgCtView.mas_bottom).offset(kMargin16*2);
        make.left.right.equalTo(bgCtView);
        make.height.offset(kScaleWidth(45));
        make.bottom.offset(-kMargin16);
    }];
    
    
    UILabel *orderLab = [UILabel new];
    self.titleLabel = orderLab;
    orderLab.textColor = kTitleColor222;
    orderLab.font = kGlobelMediumFont(14);
    [headerView addSubview:orderLab];
    
    [orderLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
        make.right.offset(-kMargin16);
    }];
    
    UILabel *infoLab = [UILabel new];
    infoLab.textColor = kTitleColor999;
    infoLab.font = kGlobelMediumFont(12);
    [headerView addSubview:infoLab];
    self.qyParm_infoLabel = infoLab;
    
    [infoLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(orderLab.mas_bottom).offset(kMargin16/2);
        make.left.right.equalTo(orderLab);
        make.bottom.offset(-kMargin16);
    }];
    
    
    UIView *lineView = [[UIView alloc] init];
    lineView.backgroundColor = kLineColor;
    [headerView addSubview:lineView];
    
    [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.bottom.equalTo(headerView);
        make.height.offset(1);
    }];
    
    UILabel *firstLab = nil;
    MJWeakSelf;
    for (int i = 0; i < 7; i++) {
        UILabel *leftLab = [UILabel new];
        leftLab.textColor = kTitleColor999;
        leftLab.font = kGlobelRegularFont(14);
        [bgCtView addSubview:leftLab];
        
        
        UILabel *rightLab = [UILabel new];
        rightLab.textColor = kTitleColor222;
        rightLab.font = kGlobelRegularFont(14);
        rightLab.textAlignment = NSTextAlignmentRight;
        rightLab.numberOfLines = 0;
        [bgCtView addSubview:rightLab];
        
        [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(orderLab);
            if (i > 0) {
                make.top.equalTo(firstLab.mas_bottom).offset(kMargin16);
            }   else {
                make.top.equalTo(headerView.mas_bottom).offset(kMargin16);
            }
        }];
        
        [rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(orderLab);
            make.top.equalTo(leftLab);
            make.width.equalTo(bgCtView).multipliedBy(0.6);
            if (i == 6) {
                make.bottom.offset(-kMargin16);
            }
        }];
        
        
        [self.rightLabs addObject:rightLab];
        [self.leftLabs addObject:leftLab];
        
        if (i == 3) {
            firstLab = rightLab;
        } else {
            firstLab = leftLab;
        }
        
        
        
        if (i < 3) {
            UIButton *button = [[UIButton alloc] init];
            [button setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
            button.backgroundColor = kThemeColor;
            button.titleLabel.font = kGlobelMediumFont(14);
            [button addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *sender) {
                if (weakSelf.qyParm_CilkCallBack) {
                    weakSelf.qyParm_CilkCallBack(sender.currentTitle);
                }
            }];
            [bottomView addSubview:button];
            kCornerViewBorderRadius(button, kScaleWidth(20), 0, [UIColor clearColor]);
            [self.bottomBtns addObject:button];
        }
    }
    
    [self.bottomBtns mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedItemLength:kScaleWidth(98) leadSpacing:0 tailSpacing:0];
    [self.bottomBtns mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@(kScaleWidth(40)));
    }];
    
    kCornerViewBorderRadius(bgCtView, kScaleWidth(12), 0, [UIColor clearColor]);
    
}

- (void)addLab {
    
    [self.rightLabs enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [obj removeFromSuperview];
        [self.leftLabs[idx] removeFromSuperview];
    }];
    
    [self.rightLabs removeAllObjects];
    [self.leftLabs removeAllObjects];
    
    UILabel *firstLab = nil;
    MJWeakSelf;
    for (int i = 0; i < 7; i++) {
        UILabel *leftLab = [UILabel new];
        leftLab.text = @(1).stringValue;
        leftLab.textColor = kTitleColor999;
        leftLab.font = kGlobelRegularFont(14);
        [self.bgCtView addSubview:leftLab];
        
        
        UILabel *rightLab = [UILabel new];
        rightLab.textColor = kTitleColor222;
        rightLab.font = kGlobelRegularFont(14);
        rightLab.textAlignment = NSTextAlignmentRight;
        rightLab.numberOfLines = 0;
        [self.bgCtView addSubview:rightLab];
        
        [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kMargin16);
            if (i > 0) {
                make.top.equalTo(firstLab.mas_bottom).offset(kMargin16);
            }   else {
                make.top.equalTo(self.headerView.mas_bottom).offset(kMargin16);
            }
        }];
        
        [rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.offset(-kMargin16);
            make.top.equalTo(leftLab);
            make.width.equalTo(self.bgCtView).multipliedBy(0.6);
            if (i == 6) {
                make.bottom.offset(-kMargin16);
            }
        }];
        
        
        [self.rightLabs addObject:rightLab];
        [self.leftLabs addObject:leftLab];
        
        if (i == 3) {
            firstLab = rightLab;
        } else {
            firstLab = leftLab;
        }
        
    }
    
    
}


- (void)setQyParm_orderModel:(QYCLA_OrderModel *)qyParm_orderModel {
    _qyParm_orderModel = qyParm_orderModel;

    [self addLab];
    
    _titleLabel.text = [qyParm_orderModel getTkStatus:qyParm_orderModel.order_status ispay:qyParm_orderModel.isPay];
    
    
    if (_qyParm_orderModel.order_status == OrderStatusRefundCompleted || _qyParm_orderModel.order_status == OrderStatusAppeal) {
        [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
        _qyParm_infoLabel.text = [_qyParm_orderModel getInfo];
        _qyParm_infoLabel.textAlignment = NSTextAlignmentLeft;
    }
    
    if (_qyParm_orderModel.order_status == OrderStatusCancel || _qyParm_orderModel.order_status == OrderStatusRefuse) {
        _qyParm_infoLabel.text = _qyParm_orderModel.order_status == OrderStatusCancel ? kstrForMat(@"原因：", @"订单已超时"):_qyParm_orderModel.isPay ? @"金额已退还用户，如有疑问请联系在线客服" : @"金额已原路返回，如有疑问请联系在线客服";
    }
    
    if (_qyParm_orderModel.order_status == OrderStatusRefunding || _qyParm_orderModel.order_status == OrderStatusPlayCancel) {
        kWeakObj(self);
        [[QYCLA_XZTimeCountdown qyFunc_sharedTime] StarTime:_qyParm_orderModel.order_count_down_duration.integerValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
            kStrongObj(self);
            self.qyParm_infoLabel.attributedText = [self getInfoWithTime:time];
        } type:(XZTimeCountdownTimeTypeHHMM)];
    } else {
        [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
    }
    
    self.headerView.hidden = false;
    [self.headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.bgCtView);
    }];
    
    NSArray *leftTitle = @[@"退款类型",@"退款金额",@"退款原因",@"退款说明",@"提交时间"];
    
    NSArray *rightTitle = @[_qyParm_orderModel.refund_category,kstrForMat(qyParm_orderModel.order_coin, kCoinNameTechnician),_qyParm_orderModel.refund_reason,_qyParm_orderModel.refund_remark.isNotBlank?_qyParm_orderModel.refund_remark:@"--",[qyParm_orderModel.refund_update_time qyFunc_returnDateFromTimeStamp]];


    
    
    if (_qyParm_orderModel.order_status == OrderStatusPlayCancel) {
        leftTitle = @[@"退款类型",@"退款金额",@"退款原因",@"退款说明",@"提交时间",@"拒绝原因",@"拒绝说明"];
        
        NSMutableArray *rightS = [NSMutableArray arrayWithArray:rightTitle];
        [rightS addObject:qyParm_orderModel.refund_refuse_reason];
        [rightS addObject:qyParm_orderModel.refund_refuse_remark];
        rightTitle = rightS;
    } else if (_qyParm_orderModel.order_status == OrderStatusAppeal) {
        self.headerView.hidden = true;
        leftTitle = @[@"退款类型",@"退款金额",@"退款原因",@"退款说明",@"提交时间",@"申诉退款"];
        NSMutableArray *rightS = [NSMutableArray arrayWithArray:rightTitle];
        [rightS addObject:[_qyParm_orderModel getInfo]];
        rightTitle = rightS;
        [self.headerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.offset(0.1);
        }];
    } else if (_qyParm_orderModel.order_status == OrderStatusRefuse) {
        leftTitle = @[@"退款类型",@"退款金额",@"拒绝原因"];
        NSMutableArray *rightS = [NSMutableArray arrayWithArray:rightTitle];
        [rightS removeObjectsInRange:NSMakeRange(3, 2)];
        rightTitle = rightS;
    }
    
    
    
    [self.leftLabs enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (idx < leftTitle.count) {
            obj.text = leftTitle[idx];
            if (idx == leftTitle.count-1) {
                [obj mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.bottom.offset(-kMargin16);
                }];
            }
            self.rightLabs[idx].text = rightTitle[idx];
            obj.hidden = false;
        }else {
            obj.hidden = true;
            [obj mas_remakeConstraints:^(MASConstraintMaker *make) {
                
            }];
        }
        self.rightLabs[idx].hidden = obj.hidden;
    }];
    
    
    
    NSArray *titles = @[];
    if (_qyParm_orderModel.order_status == OrderStatusRefunding) {
        if (_qyParm_orderModel.isPay) {
            titles = @[@"取消退款"];
        } else {
            titles = @[@"拒绝退款",@"同意退款"];
        }
    } else if (_qyParm_orderModel.order_status == OrderStatusPlayCancel) {
        if (_qyParm_orderModel.isPay) {
            titles = @[@"申诉",@"修改申请",@"取消退款"];
        }
    }
    
    [self.bottomBtns enumerateObjectsUsingBlock:^(UIButton * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (titles.count == 2) {
            obj.hidden = idx == 0;
            if (idx > 0) {
                [obj setTitle:titles[idx-1] forState:(UIControlStateNormal)];
            }
        } else if (titles.count == 1) {
            if (idx > 1) {
                [obj setTitle:titles.firstObject forState:(UIControlStateNormal)];
            } else {
                obj.hidden = true;
            }
        } else if (idx < titles.count) {
            [obj setTitle:titles[idx] forState:(UIControlStateNormal)];
        } else {
            obj.hidden = true;
        }
    }];
}


- (NSMutableAttributedString *)getInfoWithTime:(NSString *)time {
    
    NSString *info = @"";


    
    
    if (_qyParm_orderModel.order_status == OrderStatusRefunding) {
        info = [NSString stringWithFormat:@"还剩%@，若超时未处理欠款将%@",time,_qyParm_orderModel.isPay ? @"原路返还" : @"退还给用户"];
    } else {
        info = [NSString stringWithFormat:@"还剩%@，若超时未处理欠款将%@",time,_qyParm_orderModel.isPay ? @"打给大神" : @"原路返还"];
    }
    
    NSMutableAttributedString *attribut = [[NSMutableAttributedString alloc]initWithString:info];
    NSRange pointRange = NSMakeRange(2, time.length);
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[NSForegroundColorAttributeName] = kRed2Color;
    [attribut addAttributes:dic range:pointRange];
    return attribut;
    
}

@end
