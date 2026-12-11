
#import "QYCLA_WHPUserIconView.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_WHPUserIconView()<UIGestureRecognizerDelegate>


@end

@implementation QYCLA_WHPUserIconView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        self.userInteractionEnabled = true;

        UITapGestureRecognizer *get = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(touchClick)];
        get.delegate = self;
        [self addGestureRecognizer: get];
    }
    return self;
}


- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    if (!self.user_id.isNotBlank) {
        return NO;
    }
    return YES;
}

- (void)touchClick {
    if (self.user_id.isNotBlank) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.user_id];
    }
}



- (void)setupUI {
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;

    UIImageView *qyParm_avatarImageView2 = [[UIImageView alloc] init];
    [self addSubview:qyParm_avatarImageView2];
    self.qyParm_decorationImageView = qyParm_avatarImageView2;
    
    
    UILabel *coundLab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelDINABoldFont(11)];
    self.qyParm_levelLab = coundLab2;
    [self addSubview:coundLab2];
    

    
    [qyParm_avatarImageView2 whc_AutoSize:0 top:0 right:0 bottom:0];
    qyParm_avatarImageView.whc_Center(0, 0).whc_WidthEqualViewRatio(qyParm_avatarImageView2, 0.8).whc_HeightEqualViewRatio(qyParm_avatarImageView2, 0.8);
    coundLab2.whc_CenterX(0).whc_BottomSpace(kScaleWidth(2));
    

    
    self.qyParm_avatarImageView.layer.masksToBounds = true;
}

- (void)layoutSubviews {
    [super layoutSubviews];

    self.qyParm_avatarImageView.layer.cornerRadius = self.qyParm_avatarImageView.height/2;
}



- (void)qyFunc_setUrl:(NSString *)url withTitle:(NSString *)title{
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:url];
    self.qyParm_levelLab.text = title;
    self.qyParm_levelLab.font = kGlobelDINABoldFont(11);
}

- (void)qyFunc_setUrl:(NSString *)url withSTitle:(NSString *)title{
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:url];
    self.qyParm_levelLab.text = title;
    self.qyParm_levelLab.font = kGlobelDINABoldFont(9);
}


@end
