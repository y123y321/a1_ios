//
//  QYCLA_BeckoningCallVC.m
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckoningCallVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_BeckFlowLayout.h"

#import "QYCLA_BkCardCell.h"

#import "QYCLA_BeckoningCallView.h"
#import "QYCLA_BkButtonView.h"
#import "QYCLA_BeckoningVM.h"

#import "QYCLA_SVGPas.h"
#import <Lottie/Lottie.h>

#import "QYCLA_MyCoinController.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_ConfirmPayPopView.h"

#import "HWPanModal.h"
#import "JXCategoryListContainerView.h"
#import "QYCLA_CZHAvRelationTool.h"
#import <AudioToolbox/AudioToolbox.h>

#import "AppDelegate.h"

@interface QYCLA_BeckoningCallVC ()<UICollectionViewDelegate,UICollectionViewDataSource,JXCategoryListContentViewDelegate>


@property(nonatomic, assign) BOOL isXdlm;
@property(nonatomic, strong) QYCLA_XdlmCardConfigModel *configModel;

@property(nonatomic, strong) NSMutableArray *dataArray;
@property(nonatomic, strong) UICollectionView *centCollect;

@property(nonatomic, strong) LOTAnimatedSwitch *lotSwitch;

//@property(nonatomic, strong) UIImageView *bgImg;
@property(nonatomic, strong) SVGAVideoEntity *svgItem1;
@property(nonatomic, strong) SVGAVideoEntity *svgItem2;

//@property(nonatomic, strong) UILabel *priceLab;
//@property(nonatomic, strong) UIImageView *priceImg;
//@property(nonatomic, strong) SVGAPlayer *centSVGBtn;
//@property(nonatomic, strong) UILabel *priceCentlab;

@property (strong, nonatomic) YYTimer *callTimer;

@property(nonatomic, assign) BOOL canRefresh;
@end

@implementation QYCLA_BeckoningCallVC
//{
//    int idexssvoic;
//}

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
//    idexssvoic = 1000;
    
    self.gk_navigationBar.hidden = YES;
    
    self.dataArray = @[].mutableCopy;
    self.isXdlm = true;
    
    [self setupView];
    
    
    [self getCardData];
    [self getConfigData];
}

- (void)payisChange:(BOOL)ischange {
    if (self.dataArray.count < 1) {
        return;
    }
    QYCLA_XdlmCardModel *model2 = self.dataArray[0];
    NSString *str = model2.heartbeat_card_id;
    for (QYCLA_XdlmCardModel *model in self.dataArray) {
        if (model.isSelect) {
            str = model.heartbeat_card_id;
            break;;
        }
    }

    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmMatchPayWithParameters:@{@"exchange_coin_flg":ischange?@"Y":@"N",@"card_id":str} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSString *rodid = [responseObject objectForKey:@"user_release_order_id"];
        if (rodid.isNotBlank) {
            [weakSelf pushCallview:rodid];
        }
        [weakSelf getConfigData];
    }];
}

#pragma mark - 交互
/// 下单
- (void)pushCallview:(NSString *)orderID {
//    self.qyParm_fd_interactivePopDisabled = true;
    QYCLA_BeckoningCallView *view = [QYCLA_BeckoningCallView new];
    view.isBoss = true;
    view.isXdlm = self.isXdlm;
    view.configModel = self.configModel;
//    [self.view addSubview:view];
    view.frame = CGRectMake(0, kHeight, kWidth, kHeight);
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    [delegate.window addSubview:view];

    [UIView animateWithDuration:0.2 animations:^{
        view.mj_y = 0;
    }];
    view.order_id = orderID;
    
    
    [self endVoice];
}

/// 下单
- (void)touchMatch {
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
       return;
    }
//    NSLog(@"%d",idexssvoic);
//    idexssvoic ++;
    
//    AudioServicesPlaySystemSound(1021);
//    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);

    QYCLA_XdlmCardPirceModel *model = self.configModel.price[self.isXdlm?0:1];
    
    NSString *pric = model.price;
    if (!model.discounts_date.isNotBlank || [model.discounts_date isEqualToString:@"0"]) {
    }else{
        pric = model.discounts_price;
    }

    BOOL isChnage = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < pric.intValue;
    MJWeakSelf
    if (isChnage) {
        if (([QYCLA_UserDefaults qyFunc_getUserModel].user_coin.doubleValue/100) +  [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.doubleValue < pric.doubleValue) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:kstrForMat(kCoinNameTechnician, @"余额不足，是否前往充值") leftTitle:@"取消" rightRititle:@"充值" rightAction:^{
                QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
                [self.navigationController pushViewController:myCoin animated:true];
            }];
        }else{
            QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:true];
            view.coinName = pric;
            view.sumBitAciton = ^{
                [weakSelf payisChange:true];
            };
            [view presentInView:nil];
        }
    }else{
        [self payisChange:false];
    }
}

- (void)reloadConfigView {
    [self endTime];
    if (!self.configModel) {
        return;;
    }
    [self.centCollect reloadData];
    
    QYCLA_XdlmCardPirceModel *model = self.configModel.price[self.isXdlm?0:1];
    
    if (!model.discounts_date.isNotBlank || [model.discounts_date isEqualToString:@"0"]) {
    }else{
        if (![model.discounts_date containsString:@"."]) {
            self.callTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(updateCallDuration) repeats:true];
        }
    }
}

- (void)endTime {
    [self.callTimer invalidate];
    self.callTimer = nil;
}

- (void)updateCallDuration {
    QYCLA_XdlmCardPirceModel *model = self.configModel.price[self.isXdlm?0:1];
    NSInteger time = [model.discounts_date integerValue]-1;
    if (time < 0) {
        [self endTime];
        [self getConfigData];
        return;
    }
    model.discounts_date = @(time).stringValue ;
    if (self.canRefresh) {
        NSArray *cellArr = [self.centCollect visibleCells];
        for (QYCLA_BkCardCell *cell in cellArr) {
            [cell ksetConfigModel:self.configModel];
        }
    }
    

//    self.priceLab.text = kstrForMat(@"新人半价：", [model.discounts_date qyFunc_returnDateFromTimeStampByDateFormat:@"HH:mm:ss"]);
}



///  切换模式
- (void)touchHead:(UIButton *)sender {
    UIImageView *movImg = [sender.superview viewWithTag:999999];
    
    BOOL isleft = sender.tag == 1;

    
    [UIView transitionWithView:movImg duration:0.3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
        UIImage *im2 = kIMAGEMake(isleft?@"xddxh_xdlm01":@"xddxh_zalm01");
        movImg.image = im2;
        movImg.mj_x = isleft?kScaleWidth(1):kScaleWidth(112 + 1);
    } completion:nil];
    
//    [UIView transitionWithView:self.bgImg duration:0.3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
//        self.bgImg.image = kIMAGEMake(isleft?@"xddxh_bg1":@"xddxh_bg2");
//    } completion:nil];

//    [self changeBtn:isleft];
    
    self.isXdlm = isleft;
    
    [self getCardData];
    
    [self reloadConfigView];
}
//
//- (void)changeBtn:(BOOL)isLeft {
//    if (isLeft) {
//        self.centSVGBtn.videoItem = self.svgItem1;
//    }else{
//        self.centSVGBtn.videoItem = self.svgItem2;
//    }
//    [self.centSVGBtn startAnimation];
//}





- (void)touchRule:(UIButton *)sender {
    if (self.configModel) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.configModel.rule_url];
    }
}

- (void)switchAction:(UISwitch *)sender {
    [self getCardData];
}

#pragma mark - 接口
- (void)getConfigData {
    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmCardConfigWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_XdlmCardConfigModel *model = [QYCLA_XdlmCardConfigModel yy_modelWithDictionary:responseObject];
        weakSelf.configModel = model;
        [weakSelf reloadConfigView];
    }];

}

- (void)getCardData {
    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmCardListWithParameters:@{@"type":self.isXdlm?@"normal":@"senior",@"gender":self.lotSwitch.isOn?@"female":@"male"} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_XdlmCardModel class] json:[responseObject[@"card_list"]yy_modelToJSONString]];
        if (arr.count > 0) {
            [weakSelf.dataArray removeAllObjects];
        }
        [weakSelf.dataArray addObjectsFromArray:arr];
        [weakSelf.centCollect reloadData];
        
        if (weakSelf.dataArray.count > 0) {
            [weakSelf reloadArraySec:0];
            [weakSelf.centCollect scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:weakSelf.dataArray.count * 10 inSection:0] atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally animated:NO];
        }
    }];
}

#pragma mark - 布局
- (void)setupView {
//    UIImageView *bg = [UIImageView qyFunc_markImageByName:@"xddxh_bg1"];
//    bg.contentMode = UIViewContentModeScaleAspectFill;
////    UIImageView *bg = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
////        graColor.fromColor = kColor(0x1A1064);
////        graColor.toColor = kColor(0x310E49);
////        graColor.type = QQGradualChangeTypeUpLeftToDownRight;
////
////    } size:CGSizeMake(kWidth, kHeight) cornerRadius:QQRadiusZero]];
//
//    [self.view addSubview:bg];
//    [bg whc_AutoSize:0 top:0 right:0 bottom:0];
//    self.bgImg = bg;
    
    
//    SVGAPlayer *bgSvg = [SVGAPlayer new];
//  =----、  bgSvg.contentMode = UIViewContentModeScaleAspectFill;
//    [self.view addSubview:bgSvg];
//    [bgSvg whc_AutoSize:0 top:0 right:0 bottom:0];
//    [KKPSVG playByName2:@"lmbg" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//        bgSvg.videoItem = videoItem;
//        [bgSvg startAnimation];
//    }];

    
    /// 顶部

    
//    UIButton *backbtn = [UIButton new];
//    [backbtn setImage:kIMAGEMake(@"xddxh_fh") forState:UIControlStateNormal];
//    [self.view addSubview:backbtn];
//    backbtn.whc_SizeWH(kScaleWidth(32)).whc_LeftSpace(kScaleWidth(12)).whc_TopSpace(kStatusBarHeight + kScaleWidth(16));
//    [backbtn addTarget:self action:@selector(touchBack) forControlEvents:UIControlEventTouchUpInside];
    
    UIView *topView = [UIView new];
    topView.backgroundColor = kColor(0xFFDAC6);
    [self.view addSubview:topView];
    topView.whc_Size(kScaleWidth(226), kScaleWidth(32)).whc_CenterX(0).whc_TopSpace(  kScaleWidth(16));
    kCornerViewBorderRadius(topView, kScaleWidth(16), 1, kColor(0xFFBFAA));
    
    UIButton *leftBnt = [UIButton new];
    leftBnt.tag = 1;
    [leftBnt setImage:kIMAGEMake(@"xddxh_xdlm02") forState:UIControlStateNormal];
    [topView addSubview:leftBnt];
    
    UIButton *leftBnt2 = [UIButton new];
    [leftBnt2 setImage:kIMAGEMake(@"xddxh_zalm02") forState:UIControlStateNormal];
    [topView addSubview:leftBnt2];

    leftBnt.whc_LeftSpace(kScaleWidth(1)).whc_Size(kScaleWidth(112), kScaleWidth(30)).whc_CenterY(0);
    leftBnt2.whc_RightSpace(kScaleWidth(1)).whc_SizeEqualView(leftBnt).whc_CenterY(0);

    UIImageView *moveImg = [UIImageView qyFunc_markImageByName:@"xddxh_xdlm01"];
    [topView addSubview:moveImg];
    moveImg.whc_SizeEqualView(leftBnt);
    moveImg.whc_CenterY(0);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        moveImg.mj_x = kScaleWidth(1);
    });
    moveImg.tag = 999999;
    [leftBnt addTarget:self action:@selector(touchHead:) forControlEvents:UIControlEventTouchUpInside];
    [leftBnt2 addTarget:self action:@selector(touchHead:) forControlEvents:UIControlEventTouchUpInside];

    
    LOTAnimatedSwitch *toggle1 = [LOTAnimatedSwitch switchNamed:@"nnqh"];
    
    [toggle1 setProgressRangeForOffState:0 toProgress:0.5];
    [toggle1 setProgressRangeForOnState:0.5 toProgress:1];

    self.lotSwitch = toggle1;
    [toggle1 setOn:[[QYCLA_UserDefaults qyFunc_getUserModel].user_gender isEqualToString:kMale]];
    
    
    [self.view addSubview:toggle1];
    toggle1.whc_Size(kScaleWidth(48), kScaleWidth(36)).whc_CenterYToView(0, topView).whc_LeftSpace(kScaleWidth(18));
    [toggle1 addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];

    
    UIButton *rulebtn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(14) title:@"规则"];
    [self.view addSubview:rulebtn];
    rulebtn.whc_CenterYToView(0, toggle1).whc_RightSpace(kScaleWidth(24));
    [rulebtn addTarget:self action:@selector(touchRule:) forControlEvents:UIControlEventTouchUpInside];

    
    /// 数据
    
    [self.view addSubview:self.centCollect];
    self.centCollect.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(kIsiPhoneX?28:16), topView).whc_Width(kWidth).whc_Height(kScaleWidth(kIsiPhoneX?540:474));
    
    
    
    /// 底部

    
//    UILabel *pricLab = [UILabel newLabByColor:kWhiteColor font:[UIFont fontWithName:@"Helvetica" size:12]];
//    [self.view addSubview:pricLab];
//    self.priceLab = pricLab;
//
//    UIImageView *pricImg = [UIImageView new];
//    [self.view addSubview:pricImg];
//    self.priceImg = pricImg;
    
//    SVGAPlayer *centSVGBtn = [SVGAPlayer new];
//    centSVGBtn.contentMode = UIViewContentModeScaleAspectFill;
//    [self.view addSubview:centSVGBtn];
//    self.centSVGBtn = centSVGBtn;
//    [centSVGBtn addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchMatch)]];
    
//    UILabel *pric22Lab = [UILabel new];;
//    [self.view addSubview:pric22Lab];
//    self.priceCentlab = pric22Lab;

    
//    centSVGBtn.whc_Size(kScaleWidth(237), kScaleWidth(70)).whc_CenterX(0).whc_BottomSpace(kScaleWidth(15)+kSafeAreaBottomHeight);
//
//    pricLab.whc_BottomSpaceToView(3, centSVGBtn).whc_CenterX(0);
//    pricImg.whc_Size(kScaleWidth(64), kScaleWidth(34)).whc_LeftSpaceToView(5, pricLab).whc_BottomSpaceEqualView(pricLab);
//    pric22Lab.whc_CenterX(0).whc_BottomSpaceEqualViewOffset(centSVGBtn, kScaleWidth(14));
    
    
//    MJWeakSelf
//    [KKPSVG playByName2:@"zalm" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//        weakSelf.svgItem2 = videoItem;
//    }];
//
//    [KKPSVG playByName2:@"xdlm" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
//        weakSelf.svgItem1 = videoItem;
//        [weakSelf changeBtn:1];
//    }];
    
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count * 20;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BkCardCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell2") forIndexPath:indexPath];
    cell.backgroundColor = [UIColor clearColor];
    
    cell.isXdlm = self.isXdlm;
    
    [cell ksetDataModel:self.dataArray[indexPath.item % self.dataArray.count]];

    [cell ksetConfigModel:self.configModel];
    MJWeakSelf
    [cell setClickMatch:^{
        [weakSelf touchMatch];
    }];
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
//    if (!self.isScroll) {
//        [self.centCollect scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:indexPath.item  inSection:0] atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally animated:true];
//        self.isScroll = true;
//        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//            self.isScroll = false;
//        });
//    }
    
}



- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    
    NSArray *cellArr = [self.centCollect visibleCells];
    if (cellArr.count == 0) {
        return;
    }
    NSArray *sortedIndexPaths = [cellArr sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
        NSIndexPath *path1 = (NSIndexPath *)[self.centCollect indexPathForCell:obj1];
        NSIndexPath *path2 = (NSIndexPath *)[self.centCollect indexPathForCell:obj2];
        return [path1 compare:path2];
    }];
    
    NSIndexPath *index = [self.centCollect indexPathForCell:sortedIndexPaths[0]];
    
    NSInteger indexxxx = self.dataArray.count *10  + (index.item+1) % self.dataArray.count;
    
    
    [self reloadSelecCell:sortedIndexPaths];
    if (indexxxx == index.row) {
        return;
    }
    if (sortedIndexPaths.count < 3) {
        return;
    }
    
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.centCollect scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:indexxxx  inSection:0] atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally animated:NO];
//    });

}



- (void)reloadSelecCell:(NSArray *)sortedIndexPaths {
    QYCLA_BkCardCell *cell = sortedIndexPaths[MIN(sortedIndexPaths.count-1, 1)];
    if (cell.isSelect) {
        return;;
    }
    
    for (QYCLA_BkCardCell *cell in sortedIndexPaths) {
        cell.isSelect = false;
    }
    cell.isSelect = true;

    NSIndexPath *path122 = (NSIndexPath *)[self.centCollect indexPathForCell:cell];
    [self reloadArraySec:path122.item % self.dataArray.count];
}


- (void)reloadArraySec :(NSInteger)index {
    for (QYCLA_XdlmCardModel *model in self.dataArray) {
        model.isSelect = false;
    }
    QYCLA_XdlmCardModel *model = self.dataArray[index];
    model.isSelect = true;
}


- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate
{
//    NSLog(@"111111111");
//    if (!decelerate) {
//        NSLog(@"2222222222");
//    }
}


- (UICollectionView *)centCollect{
    if (!_centCollect) {
        QYCLA_BeckFlowLayout *layout = [QYCLA_BeckFlowLayout new];
        layout.itemSize = CGSizeMake(kScaleWidth(316), kScaleWidth(kIsiPhoneX?540:474));

        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = 0;

        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        
//        collectionView.pagingEnabled = true;

        collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(30), 0, kScaleWidth(30));
        [collectionView registerClass:[QYCLA_BkCardCell class] forCellWithReuseIdentifier:kHMD("cell2")];

//        collectionView.clipsToBounds = false;
        _centCollect = collectionView;
    
    }
    return _centCollect;
}


//由于collectionView没有类似于viewDidload这样的方法，只能寄托于下面的这个代理方法。这个代理方法是在cell将要出现的时候就调用一次。
//- (void)collectionView:(UICollectionView *)collectionView willDisplayCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath
//{
//    //记录将要出现的cell，来作为下面的是否换cell做判断。
////    self.nextItem = indexPath.item;
//
//    NSLog(@"%ld------------------------------,%lud",(long)indexPath.item,indexPath.item % self.dataArray.count);
//
//}






- (void)listDidAppear{
    self.canRefresh = true;
}

- (void)listDidDisappear{
    self.canRefresh = false;
    
    [self endVoice];
}

- (void)endVoice {
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    NSArray *cellArr = [self.centCollect visibleCells];
    for (QYCLA_BkCardCell *cell in cellArr) {
        [cell changeVoice];
    }
}

- (void)touchBack {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)dealloc{
    kLog(@"销毁22222222");
    [self endTime];
}


@end
