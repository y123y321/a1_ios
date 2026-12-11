
#import "QYCLA_Home5MainVC.h"
#import "WHC_AutoLayout.h"
#import "UIViewController+Extension.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_WQWMainPartyCell.h"

#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_Home5TopView.h"


#import "QYCLA_SkillOnePeVC.h"
#import "QYCLA_AllSkillVC.h"
#import "QYCLA_QuickMatchVC.h"
#import "WSkillHomeModel.h"
#import "QYCLA_MainLiveCell.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_CustomButton.h"


#import "QYCLA_SkillSubVC.h"
#import "QYCLA_SkillMain5VC.h"
#import "QYCLA_WSummonEarsVC.h"


#import "QYCLA_BeckoningCallVC.h"

@interface QYCLA_Home5MainVC ()<UITableViewDelegate,UITableViewDataSource,UIScrollViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource>


@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, strong) QYCLA_Home5TopView *headView;
@property (nonatomic, strong) UIView *footView;

@property (nonatomic, strong) NSMutableArray *dataSourceArray2;
@property (nonatomic, strong) UICollectionView *collectionView;


@property (nonatomic, strong) NSArray *qyParm_bannerArray;


@property(nonatomic, strong) UIView *headSecView;
@property(nonatomic, assign) CGFloat tableDataHeight;

@property(nonatomic, weak) UILabel *headLab1;
@property(nonatomic, weak) UILabel *headLab2;
@property(nonatomic, weak) UIButton *headBtn1;
@property(nonatomic, weak) UIButton *headBtn2;
@end

@implementation QYCLA_Home5MainVC{
    CGFloat _headHeight;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    
    [self setupView];
}


- (void)setupView {
    UITableView *tableView = [[UITableView alloc] init];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.showsVerticalScrollIndicator = false;
    [tableView registerClass:[QYCLA_WQWMainPartyCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];
    
    [tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("cell11")];

    [tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("tabhead")];


    tableView.backgroundColor = [UIColor clearColor];

    tableView.tableHeaderView = self.headView;
    
    self.footView.size = CGSizeMake(kWidth, kScaleWidth(50));
    tableView.tableFooterView = self.footView;
    
    self.tableView = tableView;
    [self.view addSubview:tableView];
    [tableView whc_AutoSize:0 top:0 right:0 bottom:0];
    MJWeakSelf
    tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf getData];
    }];
    
    _headHeight = 34;
    [self.view addSubview:self.headSecView];
    self.headSecView.height = kScaleWidth(_headHeight);
    self.headSecView.whc_Size(kWidth, self.headSecView.height).whc_LeftSpace(0).whc_TopSpace(0);
    self.headSecView.hidden = true;

    self.page = 1;
    [self getData];
}

- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_homepageV3WithParameters:@{@"heartbeat_signal":@"Y"} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[WSkillHomeModel class] json:[[responseObject valueForKey:@"list"] yy_modelToJSONString]];

        
        [weakSelf.headView headSetArray1:arr];
    }];
    
    [QYCLA_CommonRequestManager qyFunc_homePageTechnicianWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *list = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[[responseObject valueForKey:@"list"] yy_modelToJSONString]];

        [weakSelf.headView headSetArray2:list withType:[responseObject valueForKey:@"type"]];

    }];
    
    [QYCLA_CommonRequestManager qyFunc_homepagePartyRoomWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *list = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:[[responseObject valueForKey:@"list"] yy_modelToJSONString]];

        weakSelf.dataSourceArray = [NSMutableArray arrayWithArray:list];

        [weakSelf.tableView reloadData];
        weakSelf.tableDataHeight = weakSelf.dataSourceArray.count *kScaleWidth(84);
        [weakSelf.tableView.mj_header endRefreshing];
    }];
    
    [QYCLA_CommonRequestManager qyFunc_homePageLiveRoomWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *list = [NSArray yy_modelArrayWithClass:[YZELiveRoomCategoryModel class] json:[[responseObject valueForKey:@"list"] yy_modelToJSONString]];

        weakSelf.dataSourceArray2 = [NSMutableArray arrayWithArray:list];

        if (weakSelf.dataSourceArray2 > 0) {
            weakSelf.footView.size = CGSizeMake(kWidth, kScaleWidth(50) + kScaleWidth(ceil(weakSelf.dataSourceArray2.count/2.0)*(200+4)));
            weakSelf.tableView.tableFooterView = weakSelf.footView;
        }else{
            weakSelf.tableView.tableFooterView = [UIView new];
        }
        [weakSelf.collectionView reloadData];
    }];

    
    if (self.qyParm_bannerArray.count > 0) {
        return;
    }
//    kHMD("posts")
    [QYCLA_CommonRequestManager qyFunc_getBannerwithTypeBySVGA:@"home" qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray, NSString * _Nonnull svga) {

        
        weakSelf.qyParm_bannerArray = qyParm_bannerArray;
        NSMutableArray *urlArr = [NSMutableArray array];
        for (YZEBasicBannerModel *model in qyParm_bannerArray) {
            [urlArr addObject:model.carousel_url];
        }
        [weakSelf.headView setQyParm_bannerArray:urlArr];
        
        if (weakSelf.bannerBackSVGA) {
            weakSelf.bannerBackSVGA(svga);
        }
    }];
}
    

- (void)headerClick:(kHomeHeadClickType)clickType {
    switch (clickType) {
        case kHomeHeadClickMoreParty:
            [self.tabBarController setSelectedIndex:1];
            break;
        case kHomeHeadClickMoreLive:
            [self.tabBarController setSelectedIndex:2];
            break;
        case kHomeHeadClickSkill:{
            QYCLA_SkillMain5VC *vc = [QYCLA_SkillMain5VC new];
            [self.navigationController pushViewController:vc animated:true];
        }
            break;
        case kHomeHeadClickSkillNewMarket:{
            QYCLA_SkillOnePeVC *vc = [QYCLA_SkillOnePeVC new];
            [self.navigationController pushViewController:vc animated:true];
        }
            break;
        case kHomeHeadClickMatch:{
            QYCLA_QuickMatchVC *vc = [QYCLA_QuickMatchVC new];
            vc.modalPresentationStyle = UIModalPresentationFullScreen;
            [self presentViewController:vc animated:true completion:^{
            }];
        }
            break;
        case kHomeHeadClickCallNewOrder:{
            QYCLA_WSummonEarsVC *vc = [QYCLA_WSummonEarsVC new];
            vc.modalPresentationStyle = UIModalPresentationFullScreen;
            [self presentViewController:vc animated:true completion:^{
            }];
        }
            break;
        case kHomeHeadClickCallXDLM:{
            if (self.changeXDLMBlock) {
                self.changeXDLMBlock();
            }
            return;
            QYCLA_BeckoningCallVC *vc = [QYCLA_BeckoningCallVC new];
            [self.navigationController pushViewController:vc animated:true];
        }
            break;
        default:
            break;
    }
}

- (void)headerClick2:(kHomeHeadClickType)clickType :(NSString *)target_id{
    if (clickType == kHomeHeadClickSkill) {
        QYCLA_SkillMain5VC *vc = [QYCLA_SkillMain5VC new];
        vc.skill_id = target_id;
        [self.navigationController pushViewController:vc animated:true];
    }else if (clickType == kHomeHeadClickPushRoom){
        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/Room/getMostHotValueRoomId") pamameters:@{kHMD("target_type"):kHMD("room"),kHMD("category_id"):target_id} qySucHandler:^(id  _Nonnull responseObject) {

            NSString *roomid = [NSString stringWithFormat:@"%@",[[responseObject objectForKey:@"d"] objectForKey:@"room_id"]];
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:roomid room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

            }];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }else if (clickType == kHomeHeadClickPushUserPage){
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:target_id];
    }else if (clickType == kHomeHeadClickPushRoomByRoomID){
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:target_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

        }];
    }
}





- (void)touchPush:(UIButton *)sender {
    [self headerClick:sender.tag];
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
    if (scrollView == self.tableView) {
        CGFloat sectionHeaderHeight = kScaleWidth(_headHeight);
        if(scrollView.contentOffset.y<=sectionHeaderHeight&&scrollView.contentOffset.y>=0) {
            scrollView.contentInset = UIEdgeInsetsMake(-scrollView.contentOffset.y, 0, 0,0);
        } else if (scrollView.contentOffset.y>=sectionHeaderHeight) {
            scrollView.contentInset = UIEdgeInsetsMake(-sectionHeaderHeight, 0, 0, 0);
        }

        return;;
        
        
        if (scrollView.contentOffset.y > kScaleWidth(361)) {
            if (self.headSecView.hidden == true) {
                [UIView animateWithDuration:0.2 animations:^{
                    self.headSecView.hidden = false;
                }];
                self.tableView.whc_TopSpace(kScaleWidth(_headHeight));
                scrollView.delegate = nil;
                [scrollView setContentOffset:CGPointMake(0, scrollView.contentOffset.y + kScaleWidth(_headHeight))];
                scrollView.delegate = self;
            }
        }
        if (scrollView.contentOffset.y < kScaleWidth(361 + _headHeight)) {
            if (self.headSecView.hidden == false) {
                [UIView animateWithDuration:0.2 animations:^{
                    self.headSecView.hidden = true;
                }];
                self.tableView.whc_TopSpace(0);
                scrollView.delegate = nil;
                [scrollView setContentOffset:CGPointMake(0, scrollView.contentOffset.y - kScaleWidth(_headHeight))];
                scrollView.delegate = self;
            }
        }

        if (self.dataSourceArray.count > 0) {
            UIButton *but12 = [self.headSecView viewWithTag:888100];
            UIButton *but1 = [self.headSecView viewWithTag:888101];
            if (scrollView.contentOffset.y > self.tableDataHeight + kScaleWidth(361 + 42 + _headHeight)) {
                if (but1.selected != true) {
                    [but1.titleLabel setFont:kGlobelSemiboldFont(16)];
                    [but12.titleLabel setFont:kGlobelMediumFont(14)];
                    but1.selected = true;
                    but12.selected = false;
                }
            }else{
                if (but1.selected != false) {
                    [but1.titleLabel setFont:kGlobelMediumFont(14)];
                    [but12.titleLabel setFont:kGlobelSemiboldFont(16)];
                    but1.selected = false;
                    but12.selected = true;
                }
            }
        }
        
        if (scrollView.contentOffset.y > kScaleWidth(50) + kNavigationBarHeight) {
            [self changeHead:self.headView.rightBtn :self.headView.topLab :kWhiteColor :true];
        }else{
            [self changeHead:self.headView.rightBtn :self.headView.topLab :kTitleColor222 :false];
        }

        
        if (scrollView.contentOffset.y > kScaleWidth(200) + kNavigationBarHeight) {
            [self changeHead:self.headBtn1 :self.headLab1 :kWhiteColor :true];
        }else{
            [self changeHead:self.headBtn1 :self.headLab1 :kTitleColor222 :false];
        }
        if (self.dataSourceArray.count > 0) {
            if (scrollView.contentOffset.y > self.tableDataHeight + kScaleWidth(361 + 42 - 170 + _headHeight)  +kNavigationBarHeight) {
                [self changeHead:self.headBtn2 :self.headLab2 :kWhiteColor :true];
            }else{
                [self changeHead:self.headBtn2 :self.headLab2 :kTitleColor222 :false];
            }
        }


        
    }
}

- (void)changeHead:(UIButton *)btn :(UILabel *)lab :(UIColor *)color :(BOOL)selected{
    if (selected) {
        if (btn.selected != selected) {
            lab.textColor = color;
            btn.selected = selected;
        }
    }else{
        lab.textColor = color;
        btn.selected = selected;
    }
}


- (void)touchScroll:(UIButton *)sender {
    if (sender.tag == 888100) {
        [self.tableView setContentOffset:CGPointMake(0, kScaleWidth(361 + _headHeight + 2)) animated:true];
    }else{
        [self.tableView setContentOffset:CGPointMake(0, self.tableDataHeight + kScaleWidth(361 + _headHeight + 42 + 2)) animated:true];
    }
}


- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    UITableViewHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("tabhead")];

    view.backgroundView = [UIView new];
    view.backgroundView.backgroundColor = [UIColor clearColor];
    if (![view viewWithTag:88]) {
        UIView *contView = [UIView new];
        contView.tag = 88;
        [view.contentView addSubview:contView];
        [contView whc_AutoSize:0 top:0 right:0 bottom:0];
        
        UILabel *topLab = [UILabel newLabByColor:kTitleColor222  font:kGlobelSemiboldFont(16)];
        topLab.text = @"心动派对";
        [contView addSubview:topLab];
        topLab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(4));

        
        QYCLA_CustomButton *morebTN = [QYCLA_CustomButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:@"更多"];
        [morebTN setImage:kIMAGEMake(kHMD("right_new")) forState:UIControlStateNormal];

        
        
        [morebTN setTitleColor:kWhiteColor forState:UIControlStateSelected];
        [morebTN setImage:[kIMAGEMake(kHMD("right_new")) kkkimageWithTintColor:kWhiteColor] forState:UIControlStateSelected];


        [morebTN setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
        [contView addSubview:morebTN];
        morebTN.whc_CenterYToView(0, topLab).whc_RightSpace(kScaleWidth(16)).whc_Width(50);;
        [morebTN addTarget:self action:@selector(touchPush:) forControlEvents:UIControlEventTouchUpInside];
        morebTN.tag = kHomeHeadClickMoreParty;

        self.headLab1 = topLab;
        self.headBtn1 = morebTN;

        

    }

    return view;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return kScaleWidth(_headHeight);
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWMainPartyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];

    [cell setDataModel:self.dataSourceArray[indexPath.row]];
    cell.backgroundColor = [UIColor clearColor];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.row];
    if ([model.room_number isEqualToString:kHMD("banner")]) {

        return;
    }
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomTable];
    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{

    return kScaleWidth(115);
}


- (UIView *)headSecView{
    if (!_headSecView) {
        UIView *headView = [UIView new];
        
        UIButton *topLab = [UIButton newBtnByPram:[kWhiteColor colorWithAlphaComponent:0.7]  font:kGlobelSemiboldFont(16) title:@"心动派对"];
        [topLab setTitleColor:kWhiteColor forState:UIControlStateSelected];
        
        [headView addSubview:topLab];
        topLab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(0);

        
        UIButton *lefBtn1 = [UIButton newBtnByPram:[kWhiteColor colorWithAlphaComponent:0.7] font:kGlobelMediumFont(14) title:@"热聊直播"];
        [lefBtn1 setTitleColor:kWhiteColor forState:UIControlStateSelected];
        
        [headView addSubview:lefBtn1];
        lefBtn1.whc_CenterYToView(0, topLab).whc_LeftSpaceToView(kScaleWidth(16), topLab);
        
        
        


        QYCLA_CustomButton *morebTN = [QYCLA_CustomButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:@"更多"];
        [morebTN setImage:kIMAGEMake(kHMD("right_new")) forState:UIControlStateNormal];

        
        [morebTN setTitleColor:kWhiteColor forState:UIControlStateSelected];
        [morebTN setImage:[kIMAGEMake(kHMD("right_new")) kkkimageWithTintColor:kWhiteColor] forState:UIControlStateSelected];


        [morebTN setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
        [headView addSubview:morebTN];
        morebTN.whc_TopSpace(kScaleWidth(8)).whc_RightSpace(kScaleWidth(16)).whc_Width(50);;
        
        MJWeakSelf
        [morebTN addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            if (topLab.selected) {
                [weakSelf headerClick:kHomeHeadClickMoreParty];
            }else{
                [weakSelf headerClick:kHomeHeadClickMoreLive];
            }
        }];
        
        morebTN.selected = true;
        

        [topLab addTarget:self action:@selector(touchScroll:) forControlEvents:UIControlEventTouchUpInside];
        [lefBtn1 addTarget:self action:@selector(touchScroll:) forControlEvents:UIControlEventTouchUpInside];

        topLab.selected = true;
        topLab.tag = 888100;
        lefBtn1.tag = 888101;

        

        _headSecView = headView;
    }
    return _headSecView;
}


- (QYCLA_Home5TopView *)headView{
    if (!_headView) {
        QYCLA_Home5TopView *view = [QYCLA_Home5TopView new];
        
        MJWeakSelf
        [view setClickBanner:^(NSInteger index) {
            YZEBasicBannerModel *model = weakSelf.qyParm_bannerArray[index];
            if (model.qyParm_targetType == YZEAppTargetRoom || model.qyParm_targetType == YZEAppTargetRoomNumber) {
                [QYCLA_BuriedPointTool insertPointRoomType:PointRoomBannerEnter];
            }
            [weakSelf qyFunc_gotoTargetWithTargetType:model.qyParm_targetType targetUrl:model.carousel_href targetID:model.carousel_id shareFlg:model.share_flg webCategory:YZEWebCarousel];
        }];
        [view setClickHead:^(kHomeHeadClickType type) {
            [weakSelf headerClick:type];
        }];
        [view setClickHead2:^(kHomeHeadClickType type, NSString *target_id) {
            [weakSelf headerClick2:type :target_id];
        }];
        


        
        _headView = view;
    }
    return _headView;

}

- (UIView *)footView{
    if (!_footView) {
        UIView *view1 = [UIView new];
        
        
        UILabel *topLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelSemiboldFont(16)];
        [view1 addSubview:topLab];
        topLab.text = @"热聊直播";
        topLab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(12));
        [view1 addSubview:self.collectionView];
        
        
        QYCLA_CustomButton *morebTN = [QYCLA_CustomButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:@"更多"];
        [morebTN setImage:kIMAGEMake(kHMD("right_new")) forState:UIControlStateNormal];

        
        
        [morebTN setTitleColor:kWhiteColor forState:UIControlStateSelected];
        [morebTN setImage:[kIMAGEMake(kHMD("right_new")) kkkimageWithTintColor:kWhiteColor] forState:UIControlStateSelected];


        [morebTN setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
        [view1 addSubview:morebTN];
        morebTN.whc_CenterYToView(0, topLab).whc_RightSpace(kScaleWidth(16)).whc_Width(50);;
        [morebTN addTarget:self action:@selector(touchPush:) forControlEvents:UIControlEventTouchUpInside];
        morebTN.tag = kHomeHeadClickMoreLive;

        
        self.headLab2 = topLab;
        self.headBtn2 = morebTN;

        
        self.collectionView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpace(0).whc_TopSpace(kScaleWidth(30 + 12));
        
        _footView = view1;
    }
    return _footView;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray2.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {

    QYCLA_MainLiveCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWMainLiveCell") forIndexPath:indexPath];
    [cell setModel:self.dataSourceArray2[indexPath.row]];
    

    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomeCategoryModel *model = self.dataSourceArray2[indexPath.row];
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomTable];
    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}


- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
        _dataSourceArray2 = @[].mutableCopy;
        _qyParm_bannerArray = @[];
    }
    return _dataSourceArray;
}



- (void)viewToTop {
    [self.tableView scrollToTop];
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.itemSize = CGSizeMake(kScaleWidth(164), kScaleWidth(174));
        layout.minimumLineSpacing = kScaleWidth(4);
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin16, 0, kWidth - kMargin16, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        [collectionView registerClass:[QYCLA_MainLiveCell class] forCellWithReuseIdentifier:kHMD("WQWMainLiveCell")];
        collectionView.scrollEnabled = false;

        _collectionView = collectionView;
    }
    return _collectionView;
}


- (UIView *)listView{
    return self.view;
}

@end
