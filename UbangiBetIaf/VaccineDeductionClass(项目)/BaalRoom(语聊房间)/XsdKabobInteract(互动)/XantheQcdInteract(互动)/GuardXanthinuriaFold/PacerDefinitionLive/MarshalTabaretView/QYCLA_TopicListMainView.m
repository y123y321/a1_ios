
#import "QYCLA_TopicListMainView.h"
#import <JXCategoryView.h>
#import "WHC_AutoLayout.h"
#import "QYCLA_TopicListSubVC.h"
#import "QYCLA_TopicModel.h"

@interface QYCLA_TopicListMainView()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,UIGestureRecognizerDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_myCateView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_mylistContView;
@property(nonatomic, strong) NSArray *qyParm_myTitles;
@property(nonatomic, strong) NSArray *dataArray;

@property (nonatomic, weak) UIView *containerView;

@end

@implementation QYCLA_TopicListMainView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_addGesture];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}


- (void)qyFunc_setUpView {
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(450);
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = [UIColor whiteColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];

    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_topic_topxin"))];

    [containerView addSubview:img];
    UILabel *lab1 = [UILabel new];
    lab1.text = @"话题选择(多选)";
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelRegularFont(16);
    [containerView addSubview:lab1];
    lab1.whc_CenterX(20).whc_TopSpace(kMargin16);
    img.whc_RightSpaceToView(4, lab1).whc_CenterYToView(0, lab1);
    
    
        

    [containerView addSubview:self.qyParm_mylistContView];
    self.qyParm_myCateView.listContainer = self.qyParm_mylistContView;
    self.qyParm_myCateView.delegate = self;
    [containerView addSubview:self.qyParm_myCateView];
    self.qyParm_myCateView.whc_TopSpaceToView(kMargin16, lab1).whc_Height(kScaleWidth(25)).whc_LeftSpace(0).whc_RightSpace(0);
    self.qyParm_mylistContView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(kScaleWidth(90));
    
    [self getData];
}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getRoomTopicCategory") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [[responseObject valueForKey:@"d"]objectForKey:@"list"];



        if (arr.count > 0) {
            weakSelf.dataArray = [NSArray yy_modelArrayWithClass:[WQWTopicCategoryModel class] json:[arr yy_modelToJSONString]];
            NSMutableArray *arr2 = @[].mutableCopy;
            for (WQWTopicCategoryModel *model in weakSelf.dataArray) {
                [arr2 addObject:model.room_topic_category_title];
            }
            weakSelf.qyParm_myTitles = arr2;
            weakSelf.qyParm_myCateView.titles = arr2;
            [weakSelf.qyParm_myCateView reloadData];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}



- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    WQWTopicCategoryModel *modle = self.dataArray[index];
    QYCLA_TopicListSubVC *rank = [QYCLA_TopicListSubVC new];
    rank.roomId = self.roomId;
    rank.category_id = modle.room_topic_category_id;
    return rank;
}
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.qyParm_myTitles.count;
}

- (JXCategoryTitleView *)qyParm_myCateView{
    if (!_qyParm_myCateView) {
        JXCategoryTitleView *qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        qyParm_categoryView.titleFont = kGlobelRegularFont(12);
        qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(12);
        qyParm_categoryView.titles = self.qyParm_myTitles;
        qyParm_categoryView.cellSpacing = kMargin16;
        qyParm_categoryView.titleColor = kTitleColor999 ;
        qyParm_categoryView.titleSelectedColor = kTitleColor222;
        qyParm_categoryView.cellWidthIncrement = kMargin16;

        qyParm_categoryView.titleColorGradientEnabled = YES;
        qyParm_categoryView.titleLabelZoomEnabled = YES;

        JXCategoryIndicatorBackgroundView *backgroundView = [[JXCategoryIndicatorBackgroundView alloc] init];
        backgroundView.indicatorColor = kBackgroundColor;
        qyParm_categoryView.indicators = @[backgroundView];
        _qyParm_myCateView = qyParm_categoryView;
    }
    return _qyParm_myCateView;
}

- (JXCategoryListContainerView *)qyParm_mylistContView {
    if (_qyParm_mylistContView == nil) {
        _qyParm_mylistContView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_mylistContView;
}


- (NSArray *)qyParm_myTitles{
    if (!_qyParm_myTitles) {
        _qyParm_myTitles = @[];
    }
    return _qyParm_myTitles;
}


- (void)qyFunc_showView {
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
}

@end
