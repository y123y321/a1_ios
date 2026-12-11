
#import "QYCLA_RecommendRoomView.h"
#import "WHC_AutoLayout.h"
#import "LEEAlert.h"
#import "QYCLA_VoiceRoomTool.h"


@implementation WQWRecommendModel
@end

@interface WQWRecommendDetailView : UIView
@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;
@property(nonatomic, weak) UILabel *roomNameLab;
@property(nonatomic, weak) UILabel *qyParm_userNameLab;
@property(nonatomic, weak) UIImageView *qyParm_userSexImg;
@property(nonatomic, weak) UIButton *qyParm_enterBtn;


@property(nonatomic, strong) NSString *roomId;
@end

@implementation WQWRecommendDetailView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
    }
    return self;
}
- (void)setupView {
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    self.roomCoverImg = img;
    [self addSubview:img];
    img.whc_Size(kScaleWidth(100), kScaleWidth(100)).whc_CenterX(0).whc_TopSpace(5);
    
    UILabel *lab1 = [UILabel new];
    lab1.textAlignment = NSTextAlignmentCenter;
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelRegularFont(14);
    [self addSubview:lab1];
    self.roomNameLab = lab1;
    UILabel *lab2 = [UILabel new];
    lab2.textColor = kTitleColor999;
    lab2.font = kGlobelRegularFont(14);
    [self addSubview:lab2];
    self.qyParm_userNameLab = lab2;
    
    UIImageView *img2 = [UIImageView new];
    self.qyParm_userSexImg = img2;
    [self addSubview:img2];
    
    UIButton *but = [UIButton new];
    [but.titleLabel setFont:kGlobelRegularFont(14)];
    [but setBackgroundColor:kThemeColor];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [but setTitle:@"邀请你进入房间" forState:UIControlStateNormal];
    [self addSubview:but];
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomPopupWindow];
        [LEEAlert closeWithCompletionBlock:^{
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:self.roomId room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
            }];
        }];
    }];
    
    lab1.whc_TopSpaceToView(8, self.roomCoverImg).whc_CenterX(0).whc_LeftSpace(10).whc_RightSpace(10);
    lab2.whc_TopSpaceToView(8, lab1).whc_CenterX(-15);
    img2.whc_LeftSpaceToView(3, lab2).whc_CenterYToView(0, lab2);
    but.whc_CenterX(0).whc_Size(kScaleWidth(150), kScaleWidth(32)).whc_TopSpaceToView(24, lab2);

    kCornerViewBorderRadius(but, kScaleWidth(16), 0, [UIColor clearColor]);
}
- (void)layoutSubviews{
    [super layoutSubviews];
    [self.roomCoverImg qyFunc_cornerAllCornersWithCornerRadius:10];
}
@end


@interface QYCLA_RecommendRoomView ()<UIScrollViewDelegate>

@property(nonatomic, weak) UIScrollView *scrollView;
@property(nonatomic, weak) UIPageControl *pageControl;
@end

@implementation QYCLA_RecommendRoomView

- (instancetype)init
{
    self = [super init];
    if (self) {
        UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("home_recommend_top_bg"))];

        [self addSubview:img];
        img.whc_TopSpace(0).whc_Size(kScaleWidth(270), kScaleWidth(84)).whc_CenterX(0);
        kCornerViewBorderRadius(img, 18, 0, [UIColor clearColor]);
        [self setupView];
    }
    return self;
}


- (void)setupView {
    UIScrollView *scrollView = [UIScrollView new];
    scrollView.delegate = self;
    [self addSubview:scrollView];
    self.scrollView = scrollView;
    self.scrollView.pagingEnabled = YES;
    self.scrollView.showsHorizontalScrollIndicator = NO;
    [scrollView whc_AutoSize:0 top:kScaleWidth(80) right:0 bottom:0];
    
    
    UIPageControl *page = [UIPageControl new];
    page.currentPageIndicatorTintColor = kThemeColor;
    page.pageIndicatorTintColor = kThemeAlphaColor(0.2);
    page.userInteractionEnabled = false;
    self.pageControl = page;
    [self addSubview:page];
    page.whc_BottomSpace(12).whc_CenterX(0);
}

- (void)setDataArray:(NSArray *)dataArray{
    _dataArray = dataArray;
    CGFloat w  = kScaleWidth(270);
    CGFloat h  = kScaleWidth(250);
    [self.scrollView setContentSize:CGSizeMake(w*dataArray.count, h)];
    self.pageControl.numberOfPages = dataArray.count;

    
    CGFloat left = 0;
    for (WQWRecommendModel *model in dataArray) {
        WQWRecommendDetailView *view = [WQWRecommendDetailView new];
        [view.roomCoverImg qyFunc_setImageWithUrl:model.room_cover];
        [view.roomNameLab setText:model.room_name];
        [view.qyParm_userNameLab setText:model.user_nickname];
        view.roomId = model.room_id;
        if ([model.user_gender isEqualToString:kFemale]) {


            view.qyParm_userSexImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("gender_female")];
        } else {
            view.qyParm_userSexImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("gender_male")];
        }
        [self.scrollView addSubview:view];
        view.frame = CGRectMake(left, 0, w, h);
        left += w;
    }
    
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
    self.pageControl.currentPage = (self.scrollView.contentOffset.x + 270 * 0.5) / 270;
    
}

@end
