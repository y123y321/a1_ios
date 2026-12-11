
#import "QYCLA_XZSkillHeaderView.h"
#import "SDCycleScrollView.h"
#import "QYCLA_SkillModel.h"


@interface XZHeaderCofigView : UIView

@property (nonatomic, assign) XZSkillHeaderViewType viewType;

@property (nonatomic, strong) UILabel *qyParm_tipLabel;

@property (nonatomic, strong) UILabel *qyParm_contenLabel;

@property (nonatomic, strong) UILabel *qyParm_jbLabel;

@end

@implementation XZHeaderCofigView

- (instancetype)init {
    if (self == [super init]) {
        
        self.backgroundColor = [UIColor whiteColor];
        
        self.qyParm_tipLabel = [[UILabel alloc] init];
        self.qyParm_tipLabel.font = kGlobelRegularFont(12);
        self.qyParm_tipLabel.textColor = kTitleColor999;
        [self addSubview:self.qyParm_tipLabel];
        
        self.qyParm_contenLabel = [[UILabel alloc] init];
        self.qyParm_contenLabel.text = @"0";




        self.qyParm_contenLabel.font = kGlobelMediumFont(14);
        self.qyParm_contenLabel.textColor = kColor(0x2b273a);
        [self addSubview:self.qyParm_contenLabel];
        
        
        self.qyParm_jbLabel = [[UILabel alloc] init];
        [self addSubview:self.qyParm_jbLabel];
        
        [self.qyParm_tipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(11));
            make.left.offset(kScaleWidth(7.5));
            make.right.offset(kScaleWidth(-7.5));
        }];
        
        [self.qyParm_contenLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.qyParm_tipLabel.mas_bottom).offset(kScaleWidth(5));
            make.left.right.equalTo(self.qyParm_tipLabel);
        }];
        
        NSInteger wh = kScaleWidth(13);
        [self.qyParm_jbLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.bottom.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(wh, wh));
        }];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.qyParm_jbLabel qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft) cornerRadius:wh/2];
        });
    }
    return self;
}

- (void)setViewType:(XZSkillHeaderViewType)viewType {
    _viewType = viewType;
    
    NSString *title = @"";




    UIColor *defaultColor;
    switch (viewType) {
        case XZSkillHeaderViewTypeJd:
            title = @"累计接单 (人)";
            defaultColor = kColor(0x3EC6FF);
            break;
        case XZSkillHeaderViewTypeCount:
            title = @"累计接单笔数";
            defaultColor = kColor(0x08D5B2);
            break;
        case XZSkillHeaderViewTypeSource:
            title = @"技能收入";
            defaultColor = kColor(0xFFB440);
            break;
        default:
            break;
    }
    
    self.qyParm_tipLabel.text = title;
    self.qyParm_jbLabel.backgroundColor = defaultColor;
}


@end

@interface QYCLA_XZSkillHeaderView ()<SDCycleScrollViewDelegate>

@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;

@property (nonatomic, assign) XZSkillHeaderViewType viewType;

@property (strong, nonatomic) NSMutableArray<XZHeaderCofigView *> *qyParm_cofigViews;

@end

@implementation QYCLA_XZSkillHeaderView

- (instancetype)initWithHeaderType:(XZSkillHeaderViewType)type {
    if (self == [super init]) {
        self.viewType = type;
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    self.backgroundColor = kColor(0xf4f5fa);
    
    [self.qyParm_adView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(12));
        make.left.offset(floor(kScaleWidth(17)));
        make.right.offset(-floor(kScaleWidth(17)));
        make.height.mas_equalTo(kScaleWidth(80));
    }];
    
  
    __block NSInteger h = kScaleWidth(100);
    
    if (self.viewType == XZSkillHeaderViewTypeSkill) {
        
        NSInteger index = 3;
        for (int i = 0; i < index; i++) {
            XZHeaderCofigView *view = [[XZHeaderCofigView alloc] init];
            view.viewType = i + 2;
            [self addSubview:view];
            [self.qyParm_cofigViews addObject:view];
        }
        
        [self.qyParm_cofigViews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(6) leadSpacing:kScaleWidth(16) tailSpacing:kScaleWidth(16)];
        
        [self.qyParm_cofigViews mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.qyParm_adView.mas_bottom).offset(kScaleWidth(12));
            make.height.offset(kScaleWidth(61));
        }];
        
        [self layoutIfNeeded];
        
        UIView *view = self.qyParm_cofigViews.firstObject;
        h = view.height + view.mj_y + kScaleWidth(10);
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            [self.qyParm_cofigViews enumerateObjectsUsingBlock:^(UIView *obj, NSUInteger idx, BOOL * _Nonnull stop) {
                [obj qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
            }];
        });
    }
    
    self.frame = CGRectMake(0, 0, kWidth, h);
}

- (void)setModel:(XZSkillMyInfoModel *)model{
    _model = model;
    if (self.viewType == XZSkillHeaderViewTypeSkill) {
        XZHeaderCofigView *view = self.qyParm_cofigViews[0];
        [view.qyParm_contenLabel setText:model.total_user_number.isNotBlank?model.total_user_number:@(0).stringValue];
        XZHeaderCofigView *view1 = self.qyParm_cofigViews[1];
        [view1.qyParm_contenLabel setText:model.total_order_number];
        XZHeaderCofigView *view2 = self.qyParm_cofigViews[2];
        [view2.qyParm_contenLabel setText:@(model.user_technician_total_dot).stringValue];
    }
}

- (void)setQyParm_bannerArr:(NSArray<YZEBasicBannerModel *> *)qyParm_bannerArr{
    _qyParm_bannerArr = qyParm_bannerArr;
    
    NSMutableArray *urlArr = [NSMutableArray array];
    for (YZEBasicBannerModel *model in qyParm_bannerArr) {
        [urlArr addObject:model.carousel_url];
    }
    [self.qyParm_adView setImageURLStringsGroup:urlArr];
}


- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    YZEBasicBannerModel *model = self.qyParm_bannerArr[index];
    
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:model.carousel_href];

}

- (SDCycleScrollView *)qyParm_adView {
    if (!_qyParm_adView) {
        SDCycleScrollView *qyParm_cycleView = [[SDCycleScrollView alloc] init];
        qyParm_cycleView.backgroundColor = [UIColor clearColor];
        qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];

        qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];

        qyParm_cycleView.layer.masksToBounds = true;
        qyParm_cycleView.layer.cornerRadius = kScaleWidth(5);
        qyParm_cycleView.delegate = self;
        _qyParm_adView = qyParm_cycleView;
        [self addSubview:_qyParm_adView];
    }
    return _qyParm_adView;
}

- (NSMutableArray *)qyParm_cofigViews {
    if (!_qyParm_cofigViews) {
        _qyParm_cofigViews = [@[] mutableCopy];
    }
    return _qyParm_cofigViews;
}

@end
