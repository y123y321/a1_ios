

#define ITEM_HEIGHE   kScaleWidth(100)
#define LINE_SPACE   kScaleWidth(3)

#import <zlib.h>
#import "QYCLA_VoiceRoomGiftDrawView.h"
#import "QYCLA_BaseGiftDetailCell.h"
#import "QYCLA_BaseGiftModel.h"
#import "QYCLA_DownloadGiftTool.h"
#import "QYCLA_VoiceRoomSendGiftListView.h"
#import "QYCLA_BaseGiftRecieveUserView.h"
#import "QYCLA_BaseGiftFunctionView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_CustomButton.h"






@interface QYCLA_VoiceRoomGiftDrawView()<UICollectionViewDataSource, UICollectionViewDelegate,YZEVoiceRoomSendGiftListViewDelegate,YZEBaseGiftFunctionViewDelegate>

@property(nonatomic,strong) NSMutableArray<GiftCoordinateModel *> *qyParm_imgArr;
@property(nonatomic,strong) NSMutableArray<GiftCoordinateModel *> *qyParm_drawGiftPathArr;
@property (nonatomic, assign) int qyParm_giftCount;
@property (nonatomic, assign) int needMoney;




@property (nonatomic, weak) UIView *containerView;



@property (nonatomic, weak) QYCLA_BaseGiftRecieveUserView *qyParm_recieveUserView;
@property (nonatomic, weak) QYCLA_VoiceRoomSendGiftListView *qyParm_listView;

@property (nonatomic, weak) UIView *qyParm_drawOperationView;
@property (nonatomic, weak) UILabel *qyParm_giftCountLabel;
@property (nonatomic, weak) UIButton *qyParm_drawBackBtn;
@property (nonatomic, weak) UIButton *qyParm_drawClearBtn;

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) UIPageControl *pageControl;

@property (nonatomic, weak) QYCLA_BaseGiftFunctionView *qyParm_functionView;



@property (nonatomic, strong) NSMutableArray *dataSource;


@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;


@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *qyParm_selectNormalDetailModel;

@property (nonatomic, strong) UIImage *qyParm_selectImage;



@property (nonatomic, weak) QYCLA_CustomButton *qyParm_pushDrawButton;
@end


static NSString *const reuseId = @"QYCLA_BaseGiftDetailCell";
@implementation QYCLA_VoiceRoomGiftDrawView




- (void)qyFunc_showView {
    self.hidden = NO;
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.5);
    }];
}
- (void)qyFunc_hideView {
    [self clean];
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        self.qyParm_pushDrawButton.hidden = true;
    } completion:^(BOOL finished) {
        self.hidden = YES;
        self.qyParm_pushDrawButton.hidden = false;
        if (self.qyParm_hideViewHandler) {
            self.qyParm_hideViewHandler();
        }
    }];
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        [self qyFunc_getGiftData];
    }
    return self;
}

- (void)qyFunc_getGiftData {
    
    [[QYCLA_DownloadGiftTool shareInstance] qyFunc_downloadGiftWithGiftDataGetDraw:^(id  _Nonnull responseObject) {
 
        NSDictionary *data = [responseObject valueForKey:@"d"];




                
        self.dataSource =  [NSMutableArray arrayWithArray: [NSArray yy_modelArrayWithClass:[QYCLA_BaseGiftDetailModel class] json:[[data valueForKey:@"list"]yy_modelToJSONString]]];



        if(self.dataSource.count != 0){
            self.pageControl.numberOfPages = ceil(self.dataSource.count/4.0);
        }
        [self.collectionView reloadData];
    }];
}

- (void)qyFunc_setUpView {
    UIColor *defaultColor = kRGBColor(0x05001A, 0.95);
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = (kScaleWidth(260) + kSafeAreaBottomHeight);;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = defaultColor;
    containerView.frame = containerViewF;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    QYCLA_VoiceRoomSendGiftListView *qyParm_listView = [[QYCLA_VoiceRoomSendGiftListView alloc] init];
    qyParm_listView.delegate = self;
    [self.containerView addSubview:qyParm_listView];
    self.qyParm_listView = qyParm_listView;
    

    QYCLA_BaseGiftRecieveUserView *qyParm_recieveUserView = [[QYCLA_BaseGiftRecieveUserView alloc] init];
    [containerView addSubview:qyParm_recieveUserView];
    qyParm_recieveUserView.backgroundColor = defaultColor;
    self.qyParm_recieveUserView = qyParm_recieveUserView;
    
    QYCLA_BaseGiftFunctionView *qyParm_functionView = [[QYCLA_BaseGiftFunctionView alloc] init];
    qyParm_functionView.delegate = self;
    [containerView addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;
    qyParm_functionView.backgroundColor = defaultColor;
    [qyParm_functionView qyFunc_byDraw];
    
    UIView *drawView = [UIView new];
    [self.containerView addSubview:drawView];
    self.qyParm_drawOperationView = drawView;
    
    UILabel *giftCountLab = [UILabel new];
    [giftCountLab setTextColor:[UIColor whiteColor]];
    [giftCountLab setFont:kGlobelRegularFont(14)];
    [drawView addSubview:giftCountLab];
    giftCountLab.whc_LeftSpace(kMargin15).whc_TopSpace(0).whc_BottomSpace(0).whc_WidthAuto();
    self.qyParm_giftCountLabel = giftCountLab;
    
    UIButton *clearBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [clearBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_send_gift_draw_clear")] forState:UIControlStateNormal];

    [clearBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_send_gift_draw_clear_select")] forState:UIControlStateSelected];

    [drawView addSubview:clearBtn];
    clearBtn.whc_RightSpace(kMargin15).whc_Size(kScaleWidth(20),kScaleWidth(20)).whc_CenterY(0);
    [clearBtn addTarget:self action:@selector(clean) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_drawClearBtn = clearBtn;
    UIButton *qyParm_backBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [qyParm_backBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_send_gift_draw_undo")] forState:UIControlStateNormal];

    [qyParm_backBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_send_gift_draw_undo_select")] forState:UIControlStateSelected];

    [drawView addSubview:qyParm_backBtn];
    qyParm_backBtn.whc_SizeEqualView(clearBtn).whc_CenterY(0).whc_RightSpaceToView(kScaleWidth(8), clearBtn);
    [qyParm_backBtn addTarget:self action:@selector(undo) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_drawBackBtn = qyParm_backBtn;
    qyParm_backBtn.adjustsImageWhenHighlighted = NO;
    clearBtn.adjustsImageWhenHighlighted = NO;

    
    
    
    self.backgroundColor = [UIColor clearColor];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kWidth/4 - kScaleWidth(3), ITEM_HEIGHE);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0,0);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView registerClass:[QYCLA_BaseGiftDetailCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.pagingEnabled = YES;
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.bounces = NO;
    [self.containerView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    UIPageControl *pageControl = [[UIPageControl alloc] init];
    pageControl.currentPageIndicatorTintColor = kRGBColor(0xffffff, 1.0);
    pageControl.pageIndicatorTintColor = kRGBColor(0xffffff, 0.5);
    [self.containerView addSubview:pageControl];
    self.pageControl = pageControl;
    
    

    QYCLA_CustomButton *but = [QYCLA_CustomButton buttonWithType:UIButtonTypeCustom];
    but.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
    but.margin = kScaleWidth(25);
    [but setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_send_gift_draw_begin")] forState:UIControlStateNormal];

    [but.titleLabel setFont:kGlobelMediumFont(14)];
    [but setTitle:@"触摸开始绘制" forState:UIControlStateNormal];
    but.userInteractionEnabled = false;
    
    [self addSubview:but];
    self.qyParm_pushDrawButton = but;
    self.qyParm_pushDrawButton.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kScaleWidth(355) + kSafeAreaBottomHeight);
        
}

- (void)setQyParm_select_gift_id:(NSString *)qyParm_select_gift_id{
    _qyParm_select_gift_id = qyParm_select_gift_id;
    if (!qyParm_select_gift_id.isNotBlank) {
        return;
    }
    for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in self.dataSource) {
        qyParm_detailModel.isSelect = NO;
    }
    
    [self.dataSource enumerateObjectsUsingBlock:^(QYCLA_BaseGiftDetailModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj.gift_id isEqualToString:qyParm_select_gift_id]) {
            obj.isSelect = true;
            NSIndexPath *index = [NSIndexPath indexPathForItem:idx inSection:0];
            [self.collectionView reloadData];
            [self.collectionView scrollToItemAtIndexPath:index atScrollPosition:UICollectionViewScrollPositionNone animated:false];
            self.qyParm_selectNormalDetailModel = obj;
            return;
        }
    }];
}

- (void)setQyParm_selectNormalDetailModel:(QYCLA_BaseGiftDetailModel *)qyParm_selectNormalDetailModel{
    _qyParm_selectNormalDetailModel = qyParm_selectNormalDetailModel;
    
    [UIImage imageGetByGiftUrl:qyParm_selectNormalDetailModel.gift_id qyParm_gift_name:qyParm_selectNormalDetailModel.gift_name qyParm_gift_logo:qyParm_selectNormalDetailModel.gift_logo returnImgBlock:^(UIImage * _Nonnull qyParm_img) {
        self.qyParm_selectImage = qyParm_img;
    }];
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel user_id:(NSString *)user_id {
    self.qyParm_baseModel = qyParm_baseModel;
    self.user_id = user_id;
    if (user_id.isNotBlank) {
        self.qyParm_listView.hidden = YES;
        self.qyParm_recieveUserView.hidden = NO;
    } else {
        self.qyParm_recieveUserView.hidden = YES;
        self.qyParm_listView.hidden = NO;
        [self.qyParm_listView qyFunc_setViewDataWithModel:qyParm_baseModel];
    }
}
- (void)qyFunc_recieveUserWithUser_avatar:(NSString *)user_avatar user_nickname:(NSString *)user_nickname {
    [self.qyParm_recieveUserView qyFunc_recieveUserWithUser_avatar:user_avatar user_nickname:user_nickname];
}


- (void)qyFunc_listViewDidSelectUserWithUser_id:(NSString *)user_id {
    self.qyParm_select_user_id = user_id;
    [self updateGiftCount];
}

- (void)qyFunc_updateSelectUserID:(NSString *)qyParm_select_user_id{
    self.qyParm_select_user_id = qyParm_select_user_id;
    [self.qyParm_listView qyFunc_updateSelectUserID:qyParm_select_user_id];
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return ceil(self.dataSource.count / 4.0) *4;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
        

    if (indexPath.row >= self.dataSource.count) {
        [cell qyFunc_setCellDataWithModel:nil];
    }else{
        QYCLA_BaseGiftDetailModel *qyParm_detailModel = self.dataSource[indexPath.row];
        [cell qyFunc_setCellDataWithModel:qyParm_detailModel];
    }
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.row >= self.dataSource.count) {
        return;
    }
    for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in self.dataSource) {
        qyParm_detailModel.isSelect = NO;
    }
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = self.dataSource[indexPath.row];
    qyParm_detailModel.isSelect = YES;
    self.qyParm_selectNormalDetailModel = qyParm_detailModel;

    [collectionView reloadData];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        QYCLA_BaseGiftDetailCell *cell = (QYCLA_BaseGiftDetailCell *)[collectionView cellForItemAtIndexPath:indexPath];
        [cell qyFunc_upDate];
    });
}


- (void)qyFunc_didBackWithFunctionView:(BOOL)hideCount {
    [self qyFunc_hideView];
}

- (void)qyFunc_didTouchToSendGiftWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView {
    if (self.qyParm_giftCount < 10) {
        [Toast showTipsViewWithString:@"至少画出10个才能送出"];
        return;
    }
    int qyParm_selfCoin = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin intValue];
    if (qyParm_selfCoin < self.needMoney) {
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
        } sureHandler:^{
            [self.qyParm_functionView qyFunc_recharge];
        }];
        return;
    }
    [self qyFunc_sendGift];
}


- (void)qyFunc_didChangeGiftCountWithFunctionView:(NSString *)qyParm_giftCount{
}

- (void)qyFunc_sendGift {
    if (self.user_id.isNotBlank) {
        [self qyFunc_sendGiftWithUserIds:self.user_id];
    } else {
        if (self.qyParm_select_user_id.isNotBlank) {
            NSString *selectUserIds;
            if ([self.qyParm_select_user_id isEqualToString:@"0"]) {




                NSMutableArray *temple = [NSMutableArray array];
                for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
                    if (![qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && ![qyParm_seatModel.user_id isEqualToString:@"0"]) {




                        [temple addObject:qyParm_seatModel.user_id];
                    }
                }
                selectUserIds = [temple componentsJoinedByString:@","];




            } else {
                selectUserIds = self.qyParm_select_user_id;
            }
            [self qyFunc_sendGiftWithUserIds:selectUserIds];
        } else {
            [Toast showTipsViewWithString:@"请选择您要赠送礼物的用户~"];
        }
    }
}

- (void)qyFunc_sendGiftWithUserIds:(NSString *)userIds {

    
    NSMutableArray *arr = [NSMutableArray array];
    for (GiftCoordinateModel *obj in self.qyParm_imgArr) {
        for (CALayer *layer in obj.imgLayerArr) {
            NSMutableDictionary *pram = [NSMutableDictionary dictionary];
            [pram setObject:@(layer.position.x) forKey:@"x"];




            [pram setObject:@(layer.position.y) forKey:@"y"];




            NSDictionary *dic = @{kHMD("gift_id"):obj.giftDetailModel.gift_id,

                                  @"gift_logo":obj.giftDetailModel.gift_logo,
                                  @"gift_name":obj.giftDetailModel.gift_name};
            [pram setObject:dic forKey:kHMD("model")];


            [arr addObject:pram];
        }
    }
    if (arr.count > 0) {
        NSMutableDictionary *pram = arr[0];
        [pram setObject:@(kWidth) forKey:@"w"];




        [pram setObject:@(kHeight) forKey:@"h"];




    }
    NSString *json = [arr yy_modelToJSONString];
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[kHMD("user_ids")] = userIds;

    parameters[kHMD("special_gift_json")] = json;

    
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/gift/sendSpecial") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self qyFunc_hideView];
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
        NSString *user_score = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_score"]];
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = user_coin;
        qyParm_userModel.user_score = user_score;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        [self.qyParm_functionView qyFunc_updateCoin];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

- (void)jiemi :(NSString *)str1{

    
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    NSInteger curSection = round(scrollView.contentOffset.x / scrollView.frame.size.width);
    _pageControl.currentPage = curSection;
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat listViewX = 0;
    CGFloat listViewY = 0;
    CGFloat listViewW = self.width - listViewX * 2;
    CGFloat listViewH = LIST_VIEW_HEIGHT;
    self.qyParm_listView.frame = CGRectMake(listViewX, listViewY, listViewW, listViewH);

    self.qyParm_recieveUserView.frame = self.qyParm_listView.frame;
    
    self.qyParm_drawOperationView.frame = CGRectMake(0, listViewH, self.width, kScaleWidth(40));
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = listViewH + kScaleWidth(40);
    CGFloat collectionViewW = self.width - collectionViewX * 0.5;
    CGFloat collectionViewH = (ITEM_HEIGHE + LINE_SPACE) - LINE_SPACE;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
    self.pageControl.top = self.collectionView.bottom + kScaleWidth(6);
    self.pageControl.centerX = self.width * 0.5;
    
    
    CGFloat functionViewH = kScaleWidth(30);
    CGFloat functionViewX = 0;
    CGFloat functionViewY = self.containerView.height - functionViewH - kScaleWidth(5) - kSafeAreaBottomHeight;
    CGFloat functionViewW = self.containerView.width - functionViewX * 2;
    self.qyParm_functionView.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
}


- (void)updateGiftCount {
    int count = 0;
    for (GiftCoordinateModel *model in self.qyParm_imgArr) {
        count += model.imgLayerArr.count;
    }
    self.needMoney = 0;
    self.qyParm_giftCount = count;
    self.qyParm_pushDrawButton.hidden = !(count == 0);
    self.qyParm_drawClearBtn.selected = !(count == 0);
    self.qyParm_drawBackBtn.selected = !(count == 0);

    self.qyParm_functionView.qyParm_sendButton.alpha = count < 10 ? 0.5 : 1;
    if (count < 10) {
        [self.qyParm_giftCountLabel setText:@"礼物数量需不少于10个"];
        return;
    }
    
    
    int qyParm_money = 0;
    for (GiftCoordinateModel *model in self.qyParm_imgArr) {
        qyParm_money += [model.giftDetailModel.gift_coin intValue] * model.imgLayerArr.count;
    }
    
    if ([self.qyParm_select_user_id isEqualToString:@"0"]) {




        NSMutableArray *temple = [NSMutableArray array];
        for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
            if (![qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && ![qyParm_seatModel.user_id isEqualToString:@"0"]) {




                [temple addObject:qyParm_seatModel.user_id];
            }
        }
        self.qyParm_select_user_id = [temple componentsJoinedByString:@","];




    }
    
    NSArray *qyParm_selectArray = [self.qyParm_select_user_id componentsSeparatedByString:@","];




    qyParm_money = qyParm_money * (int)MAX((int)qyParm_selectArray.count, 1);
    
    self.needMoney = qyParm_money;
    
    NSString *monstr = [NSString stringWithFormat:@"%d",qyParm_money];




    NSString *prompt = [NSString stringWithFormat:@"需花费%@%@",monstr,kCoinName];
    NSRange range = [prompt rangeOfString:monstr];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:prompt color:[UIColor whiteColor] font:kGlobelRegularFont(14)];
    [attr yy_setColor:kThemeColor2 range:range];
    [self.qyParm_giftCountLabel setAttributedText:attr];

}

- (void)clean{
    for (GiftCoordinateModel *model in self.qyParm_imgArr) {
        for (CALayer *layer in model.imgLayerArr) {
            [layer removeFromSuperlayer];
        }
    }
    [self.qyParm_imgArr removeAllObjects];
    [self.qyParm_drawGiftPathArr removeAllObjects];
    [self updateGiftCount];
    [self setNeedsDisplay];
}

- (void)undo{
    for (CALayer *layer in self.qyParm_imgArr.lastObject.imgLayerArr) {
        [layer removeFromSuperlayer];
    }
    [self.qyParm_imgArr removeLastObject];
    [self.qyParm_drawGiftPathArr removeLastObject];
    [self updateGiftCount];
    [self setNeedsDisplay];
}






-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    UITouch *touch = [touches anyObject];
    if ([touch.view isEqual:self.qyParm_drawOperationView]) {
        return;
    }
    
    if (self.qyParm_giftCount >= 140) {
        [Toast showTipsViewWithString:@"最多绘制140个礼物"];
        return;
    }
    CGPoint point = [touch locationInView:touch.view];

    GiftCoordinateModel *model = [GiftCoordinateModel new];
    model.point = point;
    model.giftDetailModel = self.qyParm_selectNormalDetailModel;
    [self.qyParm_drawGiftPathArr addObject:model];
    
    [self.qyParm_imgArr addObject:model];
}


-(void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    UITouch *touch = [touches anyObject];
    if ([touch.view isEqual:self.qyParm_drawOperationView]) {
        return;
    }
    
    if (self.qyParm_giftCount >= 140) {
        return;
    }

    CGPoint point=[touch locationInView:touch.view];
    

    
    if(point.x < 0 || point.x > kWidth  || point.y > self.height - self.containerView.height - kDRAWGIFTSPACE/2 || point.y < kStatusBarHeight){
        return;
    }

    GiftCoordinateModel *model = [GiftCoordinateModel new];
    model.point = point;
    [self.qyParm_drawGiftPathArr lastObject].isShow = false;
    [[self.qyParm_drawGiftPathArr lastObject].pointArr addObject:model];
    [self setNeedsDisplay];
}


- (void)drawRect:(CGRect)rect {

    for (GiftCoordinateModel *obj1 in self.qyParm_drawGiftPathArr) {
        if (obj1.isShow) {
            continue;
        }
        CGPoint qyParm_lastPoint = CGPointZero;
        for (GiftCoordinateModel *obj in obj1.pointArr) {
            if ((obj.point.x < qyParm_lastPoint.x + kDRAWGIFTSPACE && obj.point.y < qyParm_lastPoint.y+ kDRAWGIFTSPACE)&&(obj.point.x > qyParm_lastPoint.x - kDRAWGIFTSPACE && obj.point.y > qyParm_lastPoint.y - kDRAWGIFTSPACE) ) {
                continue;
            }
            qyParm_lastPoint = obj.point;
            BOOL qyParm_jump = false;
            for (GiftCoordinateModel *obj3 in self.qyParm_imgArr) {
                for (CALayer *layer in obj3.imgLayerArr) {
                    if (CGPointEqualToPoint(obj.point, layer.position)) {
                        qyParm_jump = true;
                        break;
                    }
                }
                if (qyParm_jump)
                    break;
            }
            if (qyParm_jump)
                continue;
                
            CALayer *Mylayer = [CALayer layer];
            Mylayer.bounds = CGRectMake(0, 0, kDRAWGIFTWIDTH, kDRAWGIFTWIDTH);
            Mylayer.position=obj.point;
            Mylayer.contents=(id)self.qyParm_selectImage.CGImage;
            [self.layer addSublayer:Mylayer];
            [self.qyParm_imgArr.lastObject.imgLayerArr addObject:Mylayer];
            [self updateGiftCount];
        }
        obj1.isShow = true;
    }
}


- (NSMutableArray *)qyParm_imgArr{
    if (!_qyParm_imgArr) {
        _qyParm_imgArr = [NSMutableArray array];
    }
    return _qyParm_imgArr;
}

-(NSArray *)qyParm_drawGiftPathArr{
    if(!_qyParm_drawGiftPathArr){
        _qyParm_drawGiftPathArr = [NSMutableArray array];
    }
    return _qyParm_drawGiftPathArr;
}

@end

