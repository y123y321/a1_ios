
#import "QYCLA_TaskBaseCell.h"
#import "QYCLA_GradientProgressView.h"
#import "QYCLA_SkillModel.h"

@interface QYCLA_TaskBaseCell ()

@property (strong, nonatomic) UILabel *nameLab;
@property (strong, nonatomic) UILabel *tiplab;
@property (strong, nonatomic) UILabel *orderTypeLab;
@property (strong, nonatomic) QYCLA_GradientProgressView *progressView;
@property (strong, nonatomic) UIButton *lqBtn;


@end

@implementation QYCLA_TaskBaseCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    self.backgroundColor = [UIColor whiteColor];
    
    _nameLab = [UILabel new];
    _nameLab.textColor = kTitleColor222;
    _nameLab.font = kGlobelRegularFont(14);
    [self.contentView addSubview:_nameLab];
    
    [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.top.offset(kScaleWidth(18));
    }];
    
    _tiplab = [UILabel new];
    _tiplab.textColor = kTitleColor999;
    _tiplab.font = kGlobelRegularFont(10);
    
    
    _progressView = [[QYCLA_GradientProgressView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(180), kScaleWidth(8))];
    [self.contentView addSubview:_progressView];
    
    [_progressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(_nameLab);
        make.top.equalTo(_nameLab.mas_bottom).offset(kScaleWidth(12));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(180), kScaleWidth(8)));
    }];
    
    
    _orderTypeLab = [UILabel new];
    _orderTypeLab.textColor = kRedColor;
    _orderTypeLab.font = kGlobelMediumFont(14);
    [self.contentView addSubview:_orderTypeLab];
    
    
    
    UIButton *btn = [[UIButton alloc] init];
    [btn setTitle:@"领取" forState:(UIControlStateNormal)];
    [btn setTitleColor:kWhiteColor forState:(UIControlStateNormal)];
    btn.titleLabel.font = kGlobelMediumFont(11);
    btn.backgroundColor = kThemeColor;
    [btn addTarget:self action:@selector(qyParm_cilkAction) forControlEvents:(UIControlEventTouchUpInside)];
    kCornerViewBorderRadius(btn, kScaleWidth(14), 0, [UIColor whiteColor]);
    [self.contentView addSubview:btn];
    self.lqBtn = btn;
    
    [btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kMargin16);
        make.top.equalTo(_orderTypeLab.mas_bottom).offset(kScaleWidth(4));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(65), kScaleWidth(28)));
    }];
    
    
    [_orderTypeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(btn);
        make.top.equalTo(_nameLab).offset(-kScaleWidth(6));
    }];
    
}

- (void)qyParm_cilkAction {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/receiveTaskReward") pamameters:@{kHMD("task_id"):_infoModel.itemId} qySucHandler:^(id  _Nonnull responseObject) {


        
        self.lqBtn.userInteractionEnabled = false;
        self.infoModel.technician_task_status = @"2";



        [Toast showTipsViewWithString:@"领取成功"];
        [self.lqBtn setTitle:@"已领取" forState:(UIControlStateNormal)];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}

- (void)setIsTitle:(BOOL)isTitle {
    _isTitle = isTitle;
    
    if (_isTitle) {
        _nameLab.font = kGlobelRegularFont(14);
        _tiplab.hidden = false;
        _orderTypeLab.hidden = false;
        _lqBtn.hidden = false;
        _progressView.hidden = false;
        [_nameLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kScaleWidth(16));
            make.top.offset(kScaleWidth(6));
        }];
    } else {
        NSMutableAttributedString *attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"每日任务" color:kTitleColor222 font:kGlobelMediumFont(14)];
        [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"（奖励以雪糕形式发放到钱包）" color:kTitleColor999 font:kGlobelRegularFont(10)]];
        _nameLab.attributedText = attr1;
        
        _tiplab.hidden = true;
        _orderTypeLab.hidden = true;
        _lqBtn.hidden = true;
        _progressView.hidden = true;
        
        [_nameLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kScaleWidth(16));
            make.centerY.equalTo(self.contentView);
        }];
        
    }
}

- (void)setInfoModel:(XZSkillMyInfoModel *)infoModel {
    _infoModel = infoModel;
    
    _nameLab.text = [NSString stringWithFormat:@"%@（%@/%@）",infoModel.technician_task_name,infoModel.technician_task_complete_number,infoModel.technician_task_number];
    _orderTypeLab.text = infoModel.technician_task_reward;
    _tiplab.text = infoModel.technician_task_desc;
    
    float fix  = (infoModel.technician_task_complete_number.floatValue/infoModel.technician_task_number.floatValue);
    
    if(isnan(fix)) fix = 0;
    
    if (infoModel.technician_task_complete_number.isNotBlank) {
        _progressView.progress = MIN(fix, 1);
    }
    [self.lqBtn setTitle:@"领取" forState:(UIControlStateNormal)];
    if (infoModel.technician_task_status.intValue == 1) {
        self.lqBtn.userInteractionEnabled = true;
        self.lqBtn.backgroundColor = kThemeColor;
    } else {
        if (infoModel.technician_task_status.intValue == 2) {
            [self.lqBtn setTitle:@"已领取" forState:(UIControlStateNormal)];
        }
        
        self.lqBtn.userInteractionEnabled = false;
        self.lqBtn.backgroundColor = kThemeAlphaColor(0.5);
    }
}

- (void)setFrame:(CGRect)frame{
    
    [super setFrame:frame];
}

@end
