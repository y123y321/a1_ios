
#import "QYCLA_XZConfessionHeaderView.h"
#import "SDCycleScrollView.h"
#import "QYCLA_MindModel.h"

@interface XZConfessionHeaderTopView : UIView

@property (strong, nonatomic) UIImageView *qyParm_leftImgView;
@property (strong, nonatomic) UIImageView *qyParm_rigthImgView;

@property (strong, nonatomic) QYCLA_MindModel *model;

@end

@implementation XZConfessionHeaderTopView

- (instancetype)initWithFrame:(CGRect)frame withTag:(NSInteger)tag{
    if (self == [super initWithFrame:frame]) {
        self.tag = tag;
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    float qyParm_imgWH = kScaleWidth(28);

    for (int i = 0; i < 2; i++) {
        UIImageView *qyParm_img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"img"]];

        [self addSubview:qyParm_img];
        
        [qyParm_img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            if (i == 0) {
                make.centerX.equalTo(self).multipliedBy(0.5);
                self.qyParm_leftImgView = qyParm_img;
            } else {
                make.centerX.equalTo(self).multipliedBy(1.5);
                self.qyParm_rigthImgView = qyParm_img;
            }
            make.size.mas_equalTo(CGSizeMake(qyParm_imgWH, qyParm_imgWH));
        }];
    }
    
    NSString *imgName = [NSString stringWithFormat:kHMD("icon_top%ld"),self.tag];

    
    UIImageView *loveImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:imgName]];
    [self addSubview:loveImgView];
    
    [loveImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self.qyParm_leftImgView);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_leftImgView qyFunc_cornerAllCornersWithCornerRadius:qyParm_imgWH/2];
        [self.qyParm_rigthImgView qyFunc_cornerAllCornersWithCornerRadius:qyParm_imgWH/2];
    });

}

- (void)setModel:(QYCLA_MindModel *)model {
    _model = model;
    
    [_qyParm_leftImgView qyFunc_setImageWithUrl:model.user_avatar];
    [_qyParm_rigthImgView qyFunc_setImageWithUrl:model.gu_user_avatar];
}

@end

@interface QYCLA_XZConfessionHeaderView ()<SDCycleScrollViewDelegate,UIScrollViewDelegate>

@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;

@property (strong, nonatomic) UIScrollView *scrollView;

@property (strong ,nonatomic) NSMutableArray<XZConfessionHeaderTopView *> *qyParm_noViews;


 
@property (strong, nonatomic) XZConfessionHeaderTopView *qyParm_defaultView;

@end

@implementation QYCLA_XZConfessionHeaderView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    
    [self.qyParm_adView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(12));
        make.left.offset(kScaleWidth(17));
        make.height.mas_equalTo(kScaleWidth(80));
    }];
    
    UIView *rigthView = [[UIView alloc] init];
    [self addSubview:rigthView];
    
    [rigthView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_adView.mas_right).offset(kScaleWidth(8));
        make.top.bottom.equalTo(self.qyParm_adView);
        make.right.offset(kScaleWidth(-17));
        make.width.mas_equalTo(kScaleWidth(80));
    }];
    
    
    UIImageView *qyParm_rigthImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_list")]];

    qyParm_rigthImgView.userInteractionEnabled = YES;
    [qyParm_rigthImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction)]];
    [rigthView addSubview:qyParm_rigthImgView];
    
    [qyParm_rigthImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(rigthView);
    }];
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.delegate = self;
    scrollView.pagingEnabled = YES;
    scrollView.showsHorizontalScrollIndicator = NO;
    [qyParm_rigthImgView addSubview:scrollView];
    self.scrollView = scrollView;
    
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(qyParm_rigthImgView);
        make.width.equalTo(qyParm_rigthImgView);
        make.height.offset(kScaleWidth(35));
        make.centerY.equalTo(qyParm_rigthImgView).multipliedBy(1.2);
    }];
    
    NSInteger no = 3;
    for (int i = 0; i < no; i++) {
        XZConfessionHeaderTopView *noView = [[XZConfessionHeaderTopView alloc] initWithFrame:CGRectZero withTag:i+1];
        [scrollView addSubview:noView];
        [self.qyParm_noViews addObject:noView];
    }
    
    [scrollView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [scrollView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.equalTo(scrollView);
    }];
    
    [self timer];
    
    XZConfessionHeaderTopView *noView = [[XZConfessionHeaderTopView alloc] initWithFrame:CGRectZero withTag:1];
    noView.hidden = YES;
    [self addSubview:noView];
    self.qyParm_defaultView = noView;
    
    [noView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
    }];
}

- (void)scrollG {
    CGPoint offset = self.scrollView.contentOffset;
    
    NSInteger index = offset.x/self.scrollView.width;
    
    index = index == 2 ? 0 : index == 0 ? 1 : 2;
    
    CGPoint newOffset = CGPointMake(index * self.scrollView.width, 0);
    
    [self.scrollView setContentOffset:newOffset animated:YES];
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    if (_qyParm_tapListAction) {
        _qyParm_tapListAction(0);
    }
}

- (void)setDatas:(NSArray *)datas {
    
    _datas = datas;
    [self.datas enumerateObjectsUsingBlock:^(QYCLA_MindModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (self.qyParm_noViews.count > idx) {
            self.qyParm_noViews[idx].model = obj;
        }
    }];
    
    if (datas.count > 0) {
        self.qyParm_defaultView.model = datas.firstObject;
    }
}

- (SDCycleScrollView *)qyParm_adView {
    if (!_qyParm_adView) {
        SDCycleScrollView *qyParm_cycleView = [[SDCycleScrollView alloc] init];
        qyParm_cycleView.backgroundColor = [UIColor clearColor];
        qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];

        qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];

        qyParm_cycleView.localizationImageNamesGroup = @[[UIImage imageNamed:kHMD("img_banner-1")]];

        qyParm_cycleView.layer.masksToBounds = true;
        qyParm_cycleView.layer.cornerRadius = kScaleWidth(5);
        qyParm_cycleView.delegate = self;
        _qyParm_adView = qyParm_cycleView;
        [self addSubview:_qyParm_adView];
    }
    return _qyParm_adView;
}

- (void)qyParm_tapAction {
    if (_qyParm_tapListAction) {
        _qyParm_tapListAction(1);
    }
}

- (NSMutableArray *)qyParm_noViews {
    if (!_qyParm_noViews) {
        _qyParm_noViews = [@[] mutableCopy];
    }
    return _qyParm_noViews;
}

- (YYTimer *)timer {
    if (!_timer) {
        _timer = [YYTimer timerWithTimeInterval:1.5 target:self selector:@selector(scrollG) repeats:YES];
    }
    return _timer;;
}

@end
