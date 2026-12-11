
#import "QYCLA_WHPBtwEditView.h"
#import "WHC_AutoLayout.h"
#import <LEEAlert.h>
#import "QYCLA_PlaceholderTextView.h"
#import "QYCLA_WHPBtwMgrModel.h"


@interface QYCLA_WHPBtwEditView ()


@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_headImageView1;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_headImageView2;

@property (nonatomic, strong) QYCLA_PlaceholderTextView *qyParm_signatureTV;
@property (nonatomic, weak) UILabel *titleLab2;

@end


@implementation QYCLA_WHPBtwEditView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        self.size = CGSizeMake(kScaleWidth(295), kScaleWidth(240));
    }
    return self;
}


- (void)setupUI {
    self.backgroundColor = [UIColor whiteColor];

    UIButton *but1 = [UIButton new];
    [but1 setImage:kIMAGEMake([UIImage backNavBlackStr]) forState:UIControlStateNormal];
    [self addSubview:but1];
    [but1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab1.text = @"修改关系宣言";
    [self addSubview:lab1];
    
    
    QYCLA_BUserImageView *ani1 = [QYCLA_BUserImageView new];
    ani1.contentMode = UIViewContentModeScaleAspectFill;

    self.qyParm_headImageView1 = ani1;
    
    QYCLA_BUserImageView *ani12 = [QYCLA_BUserImageView new];
    ani12.contentMode = UIViewContentModeScaleAspectFill;

    self.qyParm_headImageView2 = ani12;
    [self addSubview:ani12];
    [self addSubview:ani1];

    UILabel *lab2 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    [self addSubview:lab2];
    self.titleLab2 = lab2;
    
    
    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(20, 20, 20, 20);
    qyParm_signatureTV.layer.cornerRadius = 6;
    qyParm_signatureTV.backgroundColor = kThemeAlphaColor(0.1);
    qyParm_signatureTV.maxNumberOfWords = 12;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.textAlignment = NSTextAlignmentCenter;
    qyParm_signatureTV.font = kGlobelRegularFont(12);
    qyParm_signatureTV.textColor = kThemeColor;
    self.qyParm_signatureTV = qyParm_signatureTV;
    
    [self addSubview:qyParm_signatureTV];

    
    UIButton *botmBnt = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"确定"];
    [self addSubview:botmBnt];
    botmBnt.backgroundColor = kThemeColor;
    botmBnt.layer.cornerRadius = 20;
    [botmBnt addTarget:self action:@selector(touchSuc) forControlEvents:UIControlEventTouchUpInside];
    
    
    but1.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    lab1.whc_CenterX(0).whc_CenterYToView(0, but1);
    
    ani1.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kScaleWidth(39)).whc_TopSpace(kScaleWidth(48));
    ani12.whc_SizeEqualView(ani1).whc_CenterYToView(0, ani1).whc_LeftSpaceToView(-3, ani1);
    lab2.whc_CenterYToView(0, ani1).whc_LeftSpaceToView(4, ani12).whc_RightSpace(3);
    
    
    qyParm_signatureTV.whc_Size(kScaleWidth(223), kScaleWidth(84)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(45), lab1);
    
    botmBnt.whc_Size(kScaleWidth(130), 40).whc_CenterX(0).whc_BottomSpace(kMargin16);
    
    
    self.qyParm_headImageView1.layer.cornerRadius = self.qyParm_headImageView2.layer.cornerRadius = kScaleWidth(12);
    self.qyParm_headImageView1.layer.masksToBounds = self.qyParm_headImageView2.layer.masksToBounds = true;
}

- (void)setInfoModel:(QYCLA_WHPBtwInfoModel *)infoModel{
    _infoModel = infoModel;
    
    self.qyParm_signatureTV.text = infoModel.user_intimacy_declaration;
    [self.qyParm_headImageView1 qyFunc_setImageUserWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    [self.qyParm_headImageView2 qyFunc_setImageUserWithUrl:infoModel.user_avatar];
    self.titleLab2.text = [NSString stringWithFormat:@"修改与%@的关系宣言",infoModel.user_nickname];
}

- (void)touchSuc {
    NSString *st1 = self.qyParm_signatureTV.text;
    if (!st1.isNotBlank) {
        [self.qyParm_signatureTV becomeFirstResponder];
        return;
    }
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_btwUpdateRelationDecWithParameters:@{kHMD("user_intimacy_id"):self.infoModel.user_intimacy_id,kHMD("declaration"):st1} qySucHandler:^(id  _Nonnull responseObject) {

        [QYCLA_MGJRouter openURL:kHMD("qyFunc_jcgxReload")];

        [Toast showTipsViewWithString:@"修改成功"];
        if (weakSelf.editBlock) {
            weakSelf.editBlock(st1);
        }
    }];
}

@end
