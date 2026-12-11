
#import "QYCLA_Home5TopView.h"
#import "WHC_AutoLayout.h"
#import "SDCycleScrollView.h"

#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_SideRefreshFooter.h"
#import "UICollectionView+QYCLA_SideRefresh.h"
#import "QYCLA_SkillSharingHomeModel.h"


#import "QYCLA_CustomButton.h"

#import "QYCLA_SkillNewMarketModel.h"
#import "QYCLA_SkillOnePeOrderView.h"
#import "HWPanModal.h"

@interface QYCLA_Home5TopView ()<UIScrollViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource,SDCycleScrollViewDelegate>

@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;

@property (nonatomic, strong) NSMutableArray *dataSourceArray1;
@property (nonatomic, strong) UICollectionView *collectionView1;
@property (nonatomic, strong) NSMutableArray *dataSourceArray2;
@property (nonatomic, strong) UICollectionView *collectionView2;


@property(nonatomic, weak) UIImageView *rightImg;

@property(nonatomic, assign) BOOL isNewMarket;
@end


@implementation QYCLA_Home5TopView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kWidth, kScaleWidth(372 - 6 - 4));
        [self setupView];
    }
    return self;
}

- (void)setupView {
    [self addSubview:self.qyParm_adView];
    self.qyParm_adView.whc_CenterX(0).whc_Size(floor(kScaleWidth(343)), kScaleWidth(80)).whc_TopSpace(kScaleWidth(12));
    


    [self addSubview:self.collectionView1];
    self.collectionView1.whc_TopSpaceToView(kMargin16, self.qyParm_adView).whc_LeftSpace(kMargin16).whc_RightSpace(0).whc_Height(kScaleWidth(72));
    
    UIView *techiView = [UIView new];
    [self addSubview:techiView];
    techiView.whc_TopSpaceToView(kMargin16, self.collectionView1).whc_CenterX(0).whc_Size(kWidth, kScaleWidth(152));
    
    
    UILabel *topLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelSemiboldFont(16)];
    topLab.text = @"优质推荐";
    [techiView addSubview:topLab];
    topLab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(0);
    self.topLab = topLab;
    
    
    QYCLA_CustomButton *morebTN = [QYCLA_CustomButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:@"更多"];
    [morebTN setImage:kIMAGEMake(kHMD("right_new")) forState:UIControlStateNormal];

    
    [morebTN setTitleColor:kWhiteColor forState:UIControlStateSelected];
    [morebTN setImage:[kIMAGEMake(kHMD("right_new")) kkkimageWithTintColor:kWhiteColor] forState:UIControlStateSelected];


    
    [morebTN setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
    [techiView addSubview:morebTN];
    morebTN.whc_CenterYToView(0, topLab).whc_RightSpace(kScaleWidth(16)).whc_Width(50);
    MJWeakSelf
    [morebTN addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf pushSkill];
    }];
    self.rightBtn = morebTN;
    
    
    UIImageView *righImgview = [UIImageView qyFunc_markImageByName:kHMD("img_home_newmak")];

    [techiView addSubview:righImgview];
    righImgview.hidden = true;
    self.rightImg = righImgview;
    righImgview.whc_CenterYToView(0, topLab).whc_LeftSpaceToView(5, topLab);
    
    
    [techiView  addSubview:self.collectionView2];
    self.collectionView2.whc_TopSpace(kScaleWidth(30)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(124));
}

- (void)headSetArray1:(NSArray *)array{
    self.dataSourceArray1 = [NSMutableArray arrayWithArray:array];
    [self.collectionView1 reloadData];
}


- (void)headSetArray2:(NSArray *)array withType:(nonnull NSString *)type{
    self.isNewMarket = false;
    if (!kISTechnician) {
        if ([type isEqualToString:kHMD("new_market_user")]) {

            self.isNewMarket = true;
        }
    }
    if (self.isNewMarket) {
        self.topLab.text = @"新人专享";
        self.rightImg.hidden = false;
    }else{
        self.topLab.text = @"优质推荐";
        self.rightImg.hidden = true;
    }

    self.dataSourceArray2 = [NSMutableArray arrayWithArray:array];
    [self.collectionView2 reloadData];
}

- (void)pushSkill {
    if (kISTechnician) {
        self.clickHead(kHomeHeadClickMatch);
    }else{
        if (self.clickHead) {
            if (self.isNewMarket) {
                self.clickHead(kHomeHeadClickSkillNewMarket);
            }else{
                self.clickHead(kHomeHeadClickSkill);
            }
        }
    }
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (collectionView == self.collectionView2) {
        return self.dataSourceArray2.count;
    }
    return self.dataSourceArray1.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    if (collectionView == self.collectionView2) {
        UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell2") forIndexPath:indexPath];

        if (![cell.contentView viewWithTag:888]) {
            cell.contentView.layer.masksToBounds = true;
            cell.contentView.layer.cornerRadius = kScaleWidth(6);
            cell.contentView.backgroundColor = kWhiteColor;
            
            SDAnimatedImageView *bgiMG = [SDAnimatedImageView new];
            bgiMG.contentMode = UIViewContentModeScaleAspectFill;
            bgiMG.clipsToBounds = true;
            [cell.contentView addSubview:bgiMG];
            bgiMG.tag = 888;
            
            bgiMG.whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(1);
            
            
            UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(12)];
            [cell.contentView addSubview:lab1];
            lab1.tag = 8889;
            UILabel *lab12 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(12)];
            [cell.contentView addSubview:lab12];
            lab12.tag = 88899;

            lab1.whc_LeftSpace(kScaleWidth(4)).whc_RightSpace(kScaleWidth(4)).whc_TopSpaceToView(0, bgiMG).whc_BottomSpace(0);
            lab12.whc_LeftSpace(4).whc_RightSpace(4).whc_BottomSpaceToView(1, lab1);
        }
        YZESkillSharingCategoryUserModel *model = self.dataSourceArray2[indexPath.row];
        SDAnimatedImageView *bgiMG = [cell.contentView viewWithTag:888];
        [bgiMG qyFunc_setImageWithUrl:model.user_avatar];

        UILabel *lab1 = [cell.contentView viewWithTag:8889];
        UILabel *lab123 = [cell.contentView viewWithTag:88899];
        if (self.isNewMarket) {
            lab1.text = [NSString stringWithFormat:@"%@%@/%@",model.skill_coin,kCoinNameTechnician,model.skill_unit];
            lab123.text = model.skill_name;
        }else{
            lab1.text = model.user_nickname;
        }

        return cell;
    }
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell1") forIndexPath:indexPath];

    if (![cell.contentView viewWithTag:888]) {
        SDAnimatedImageView *bgiMG = [SDAnimatedImageView new];
        [cell.contentView addSubview:bgiMG];
        bgiMG.tag = 888;
        [bgiMG whc_AutoSize:0 top:0 right:0 bottom:0];
    }
    WSkillHomeModel *model = self.dataSourceArray1[indexPath.row];
    SDAnimatedImageView *bgiMG = [cell.contentView viewWithTag:888];
    [bgiMG qyFunc_setImageWithUrl:model.icon_v2];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    if (collectionView == self.collectionView2) {
        YZESkillSharingCategoryUserModel *model = self.dataSourceArray2[indexPath.row];
        if (self.isNewMarket) {
            NewMarketSkillList *modle = [NewMarketSkillList yy_modelWithJSON:[model yy_modelToJSONString]];
            modle.skill_market_accompany = model.accompany_type;
            modle.skill_market_unit = model.skill_unit;
            modle.skill_market_coin = model.skill_coin;
            
            QYCLA_SkillOnePeOrderView *view = [QYCLA_SkillOnePeOrderView new];
            [view setInfoModel:modle];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:view];
            view.skillModel = [QYCLA_SkillNewMarketModel yy_modelWithJSON:[model yy_modelToJSONString]];
        }else{
            self.clickHead2(kHomeHeadClickPushUserPage, model.user_id);
        }
    }else{
        WSkillHomeModel *model = self.dataSourceArray1[indexPath.row];

        NSInteger type = -1;
        if (kISTechnician) {
            for (WSkillHomeModel *modelar in self.dataSourceArray1) {
                if ([modelar.target_type isEqualToString:kHMD("party_room")]) {
                    if (modelar.room_list.count > 0) {
                        int i = arc4random()%modelar.room_list.count;
                        WSkillHomeRoomModel *model2 = modelar.room_list[i];
                        self.clickHead2(kHomeHeadClickPushRoomByRoomID, model2.room_id);
                        return;;
                    }
                }
            }
        }else{
            if ([model.target_type isEqualToString:@"heartbeat_signal"]) {

                type = kHomeHeadClickCallXDLM;
            }else if ([model.target_type isEqualToString:kHMD("call_technician")]) {

                type = kHomeHeadClickCallNewOrder;
            }else if ([model.target_type isEqualToString:kHMD("new_market")]) {

                type = kHomeHeadClickSkillNewMarket;
            }else if ([model.target_type isEqualToString:kHMD("skill")]) {

                type = kHomeHeadClickSkill;
            }else if ([model.target_type isEqualToString:kHMD("skill_item")]) {

                self.clickHead2(kHomeHeadClickSkill, model.target_id);
            }else if ([model.target_type isEqualToString:kHMD("party_room")]) {

                if (model.room_list.count > 0) {
                    int i = arc4random()%model.room_list.count;
                    WSkillHomeRoomModel *model2 = model.room_list[i];
                    self.clickHead2(kHomeHeadClickPushRoomByRoomID, model2.room_id);
                }
            }else if ([model.target_type isEqualToString:kHMD("quick_match")]) {

                type = kHomeHeadClickMatch;
            }else if ([model.target_type isEqualToString:kHMD("room")]){

                self.clickHead2(kHomeHeadClickPushRoom, model.target_id);
            }
        }
        if (type != -1) {
            if (self.clickHead) {
                self.clickHead(type);
            }
        }
    }
}





- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    if (self.clickBanner) {
        self.clickBanner(index);
    }
}


- (SDCycleScrollView *)qyParm_adView {
    if (!_qyParm_adView) {
        SDCycleScrollView *qyParm_cycleView = [[SDCycleScrollView alloc] init];
        qyParm_cycleView.backgroundColor = [UIColor clearColor];
        qyParm_cycleView.autoScrollTimeInterval = 5;
        qyParm_cycleView.layer.masksToBounds = true;
        qyParm_cycleView.layer.cornerRadius = kScaleWidth(12);
        qyParm_cycleView.delegate = self;
        qyParm_cycleView.showPageControl = false;
        _qyParm_adView = qyParm_cycleView;
    }
    return _qyParm_adView;
}
- (NSMutableArray *)dataSourceArray1{
    if (!_dataSourceArray1) {
        _dataSourceArray1 = @[].mutableCopy;
        _dataSourceArray2 = @[].mutableCopy;
    }
    return _dataSourceArray1;
}

- (void)setQyParm_bannerArray:(NSArray *)qyParm_bannerArray{
    _qyParm_bannerArray = qyParm_bannerArray;
    [self.qyParm_adView setImageURLStringsGroup:qyParm_bannerArray];
}


- (UICollectionView *)collectionView1{
    if (!_collectionView1) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = CGSizeMake(kScaleWidth(110), kScaleWidth(72));
        layout.minimumLineSpacing = kScaleWidth(6);
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.bounces = false;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("cell1")];

        collectionView.contentInset = UIEdgeInsetsMake(0, 0, 0, kMargin16);
        _collectionView1 = collectionView;
    }
    return _collectionView1;
}
- (UICollectionView *)collectionView2{
    if (!_collectionView2) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = CGSizeMake(kScaleWidth(92), kScaleWidth(124));
        layout.minimumLineSpacing = kScaleWidth(8);
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("cell2")];

        collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(16), 0, kScaleWidth(16));
        _collectionView2 = collectionView;
        
        
        MJWeakSelf
        QYCLA_SideRefreshFooter *refreshFooter = [QYCLA_SideRefreshFooter refreshWithLoadAction:^{
            CGPoint off = collectionView.contentOffset;
            off.x = collectionView.contentSize.width - collectionView.bounds.size.width + collectionView.contentInset.right - 70;
            [collectionView setContentOffset:off animated:true];
            [weakSelf pushSkill];
        }];
        collectionView.qyParm_sideRefreshFooter = refreshFooter;
    }
    return _collectionView2;
}


@end
