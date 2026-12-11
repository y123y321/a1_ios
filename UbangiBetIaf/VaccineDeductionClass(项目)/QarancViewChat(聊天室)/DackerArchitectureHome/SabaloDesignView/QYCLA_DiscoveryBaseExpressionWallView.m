
#import "QYCLA_DiscoveryBaseExpressionWallView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_XZConfessionDetailVC.h"

@interface WallDetailView:UIView
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (nonatomic, strong) UIImageView *qyParm_userImg;

- (void)setModel:(LoveWallListModel *)model;
@end

@implementation WallDetailView
- (instancetype)init {
    if (self = [super init]) {
        [self setupView];
    }
    return self;
}
- (void)setupView {
    UIImageView *qyParm_img = [UIImageView new];
    qyParm_img.layer.masksToBounds = true;
    qyParm_img.layer.cornerRadius = kScaleWidth(10);
    [self addSubview:qyParm_img];
    qyParm_img.whc_LeftSpace(7).whc_Size(kScaleWidth(20), kScaleWidth(20)).whc_CenterY(0);
    self.qyParm_userImg = qyParm_img;

    UILabel *qyParm_nameLab = [UILabel new];
    [self addSubview:qyParm_nameLab];
    qyParm_nameLab.whc_LeftSpaceToView(7, qyParm_img).whc_CenterY(0).whc_RightSpace(15);
    self.qyParm_nameLab = qyParm_nameLab;
    
    qyParm_nameLab.font = kGlobelRegularFont(12);
    
}
- (void)setModel:(LoveWallListModel *)model{
    if (model == nil) {
        [self.qyParm_userImg setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_decoration_other_default_new")]];

        [self.qyParm_nameLab setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:@"喜欢的人想说的话这里告诉他" color:kTitleColor666 font:kGlobelRegularFont(12)]];
        return;;
    }
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:[model.user_nickname qyFunc_returnMaxLengthStr:6] color:kColor(0xFFB440) font:kGlobelRegularFont(12)];
    [attr appendAttributedString:[[NSAttributedString alloc]initWithString:@" "]];




    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:model.love_wall_content color:kTitleColor666 font:kGlobelRegularFont(12)]];
    [self.qyParm_nameLab setAttributedText:attr];
}
@end

@interface QYCLA_DiscoveryBaseExpressionWallView()

@property (nonatomic, strong) NSArray <WallDetailView *> *qyParm_detailViewArr;

@property (nonatomic, strong) NSArray <LoveWallListModel *> *qyParm_modelDataArr;

@property (nonatomic, strong) YYTimer *qyParm_yyTimer;
@property (nonatomic, assign) NSInteger showIndex;


@property (copy,nonatomic)void(^qyParm_topBlock)(void);

@end

@implementation QYCLA_DiscoveryBaseExpressionWallView


- (instancetype)init {
    if (self = [super init]) {
        [self setupView];
        
    }
    return self;
}

- (void)setDataArr:(NSArray<LoveWallListModel *> *)dataArr{
    self.qyParm_modelDataArr = dataArr;
    self.showIndex = 0;
    if (self.qyParm_detailViewArr.count > 0) {
        WallDetailView *view1 = self.qyParm_detailViewArr[0];
        WallDetailView *view2 = self.qyParm_detailViewArr[1];
        [view1 setMj_y:0];
        [view2 setMj_y:kMargin16*2];
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self qyFunc_addTimer];
    });
}

- (void)setWallTopClickBlock:(void (^)(void))block{
    self.qyParm_topBlock = block;
}
- (void)setupView {
    UIView *qyParm_bgView = [UIView new];
    qyParm_bgView.layer.masksToBounds = true;
    qyParm_bgView.layer.cornerRadius = 3;
    qyParm_bgView.backgroundColor = kColor(0xFFF8FD);
    [self addSubview:qyParm_bgView];
    qyParm_bgView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_Height(kMargin16*2).whc_CenterY(0);
    
    UIImageView *wallImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_head_view__confession")]];

    [qyParm_bgView addSubview:wallImg];
    wallImg.whc_LeftSpace(7).whc_Size(kScaleWidth(44), kScaleWidth(22)).whc_CenterY(0);
    UILabel *linew = [UILabel new];
    linew.backgroundColor = kBackgroundColor;
    [qyParm_bgView addSubview:linew];
    linew.whc_LeftSpaceToView(7, wallImg).whc_Width(1).whc_Height(kScaleWidth(18)).whc_CenterY(0);
    wallImg.userInteractionEnabled = true;
    MJWeakSelf
    [wallImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (weakSelf.qyParm_topBlock) {
            weakSelf.qyParm_topBlock();
        }
    }]];
    
    WallDetailView *detailV1 = [WallDetailView new];
    [qyParm_bgView addSubview:detailV1];
    detailV1.whc_Height(kMargin16*2).whc_LeftSpaceToView(5, linew).whc_RightSpace(0);

    WallDetailView *detailV2 = [WallDetailView new];
    [qyParm_bgView addSubview:detailV2];
    detailV2.whc_Height(kMargin16*2).whc_LeftSpaceToView(5, linew).whc_RightSpace(0);
    [detailV1 setMj_y:0];
    [detailV2 setMj_y:kMargin16*2];

    self.qyParm_detailViewArr = @[detailV1,detailV2];
    
    [self qyFunc_addTimer];
    
    
    
    [qyParm_bgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (weakSelf.qyParm_modelDataArr.count > 0) {
            [QYCLA_BuriedPointTool insertPointType:PointConfession_2];
            QYCLA_XZConfessionDetailVC *vc = [[QYCLA_XZConfessionDetailVC alloc] init];
            vc.qyParm_love_wall_id = weakSelf.qyParm_modelDataArr[weakSelf.showIndex].love_wall_id;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
        }
    }]];
    
}
- (void)scrollAction {
    CGFloat height = kMargin16*2;
    WallDetailView *view1 = self.qyParm_detailViewArr[0];
    WallDetailView *view2 = self.qyParm_detailViewArr[1];

    [UIView animateWithDuration:0.4 animations:^{
        if (view1.whc_y == 0) {
            [view1 setMj_y:-height];
            [view2 setMj_y:0];
        }else{
            [view1 setMj_y:0];
            [view2 setMj_y:-height];
        }
    } completion:^(BOOL finished) {
        self.showIndex += 1;
        if (self.showIndex == self.qyParm_modelDataArr.count) {
            self.showIndex = 0;
        }
        NSInteger show = self.showIndex + 1;
        if (self.qyParm_modelDataArr.count == show) {
            show = 0;
        }


        if (view2.whc_y == 0) {
            [view1 setModel:self.qyParm_modelDataArr[show]];
            [view1 setMj_y:height];
        }else{
            [view2 setModel:self.qyParm_modelDataArr[show]];
            [view2 setMj_y:height];
        }

    }];
}

- (void)qyFunc_pauseScroll{
    [self qyFunc_removeTimer];
}

- (void)qyFunc_resumeScroll{
    [self qyFunc_addTimer];
}

- (void)qyFunc_addTimer {
    if (self.qyParm_modelDataArr.count > 0) {
        if (self.qyParm_modelDataArr.count > 1) {
            WallDetailView *view1 = self.qyParm_detailViewArr[0];
            WallDetailView *view2 = self.qyParm_detailViewArr[1];
            if (self.qyParm_modelDataArr.count == self.showIndex+1) {
                self.showIndex = 0;
            }
            if (view2.whc_y == 0) {
                [view2 setModel:self.qyParm_modelDataArr[self.showIndex]];
                [view1 setModel:self.qyParm_modelDataArr[self.showIndex+1]];
            }else{
                [view1 setModel:self.qyParm_modelDataArr[self.showIndex]];
                [view2 setModel:self.qyParm_modelDataArr[self.showIndex+1]];
            }

            if (!self.qyParm_yyTimer) {
                self.qyParm_yyTimer = [YYTimer timerWithTimeInterval:3 target:self selector:@selector(scrollAction) repeats:YES];
            }
        }else{
            WallDetailView *view1 = self.qyParm_detailViewArr[0];
            [view1 setModel:self.qyParm_modelDataArr[0]];
            [self qyFunc_removeTimer];
        }
    }else{
        WallDetailView *view1 = self.qyParm_detailViewArr[0];
        WallDetailView *view2 = self.qyParm_detailViewArr[1];
        [view1 setMj_y:0];
        [view2 setMj_y:kMargin16*2];
        [view1 setModel:nil];
    }
}

- (void)qyFunc_removeTimer {
    if (self.qyParm_yyTimer) {
        [self.qyParm_yyTimer invalidate];
        [self.qyParm_yyTimer fire];
        self.qyParm_yyTimer = nil;
    }
}

- (NSArray<LoveWallListModel *> *)qyParm_modelDataArr{
    if (!_qyParm_modelDataArr) {
        _qyParm_modelDataArr = @[];
    }
    return _qyParm_modelDataArr;
}

- (NSInteger)showIndex{
    if (!_showIndex) {
        _showIndex = 0;
    }
    return _showIndex;
}

@end
