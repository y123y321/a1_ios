
#import "QYCLA_XZCerReviewTypeView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_SkillModel.h"
#import <WebKit/WebKit.h>
#import "QYCLA_GradientButton.h"


@interface QYCLA_XZCerReviewTypeView ()

@property (weak, nonatomic) IBOutlet UIImageView *qyParm_typeImgView;

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_typeLabel;

@property (weak, nonatomic) IBOutlet WKWebView *webView;

@property (strong, nonatomic) QYCLA_GradientButton *button;

@end

@implementation QYCLA_XZCerReviewTypeView

lgf_XibViewForM(QYCLA_XZCerReviewTypeView, kHMD("NewTT_XZCerReviewTypeView"));


-(void)awakeFromNib {
    [super awakeFromNib];
    
    _webView.scrollView.scrollEnabled = NO;

}

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kWhiteColor;
    [self addSubview:bgCtView];
        
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self);
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(352));
    }];
    
    UIImageView *tipimgView = [[UIImageView alloc] initWithImage:kListImage];

    [bgCtView addSubview:tipimgView];
    
    [tipimgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(bgCtView);
        make.centerY.equalTo(bgCtView).multipliedBy(0.8);
    }];
    
    UILabel *tipLab = [UILabel new];
    tipLab.textColor = kTitleColor999;
    tipLab.font = kGlobelMediumFont(12);
    tipLab.numberOfLines = 0;
    tipLab.text = @"您的资料已提交审核，预计5个工作日内审核完成";
    [bgCtView addSubview:tipLab];
    
    [tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(tipimgView);
        make.top.equalTo(tipimgView.mas_bottom).offset(kScaleWidth(19));
    }];
    
    kCornerViewBorderRadius(bgCtView, kScaleWidth(12), 0, [UIColor clearColor]);
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"审核中" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self addSubview:qyParm_exchangeButton];
    
    [qyParm_exchangeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(bgCtView.mas_bottom).offset(kScaleWidth(44));
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
    }];
    
    [qyParm_exchangeButton addTarget:self action:@selector(popVC) forControlEvents:UIControlEventTouchUpInside];

}
-(void)popVC{
    
    if (_qyParm_callBack) {
        _qyParm_callBack();
    }
}

- (void)setQyParm_skillModel:(XZSkillDetailModel *)qyParm_skillModel {
    _qyParm_skillModel = qyParm_skillModel;
    
    NSString *imgName = [qyParm_skillModel.certification_flg isEqualToString:@"N"] ? kHMD("user_certification_refuse") : kHMD("user_certification_reviewing");
    _qyParm_typeImgView.image = [QYCLA_Image qyFunc_imageNamed:imgName];
    _qyParm_typeLabel.text = !qyParm_skillModel.certification_info.isNotBlank ? @"大神技能审核中…\n3个工作日内会有审核结果，请耐心等待" : qyParm_skillModel.certification_info;
    
    [_webView loadRequest:[NSURLRequest requestWithURL:[NSURL URLWithString:[qyParm_YZCerPtotocol qyFunc_returnWebUrl]]]];
}
- (IBAction)qyParm_cilkAction:(id)sender {
    
    if (_qyParm_callBack) {
        _qyParm_callBack();
    }
}

@end
