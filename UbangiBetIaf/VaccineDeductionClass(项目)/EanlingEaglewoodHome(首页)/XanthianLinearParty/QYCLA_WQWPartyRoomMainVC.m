
#import "QYCLA_WQWPartyRoomMainVC.h"
#import "QYCLA_SearchBaseController.h"
#import "QYCLA_WQWLiveRankVC.h"
#import "JXCategoryTitleView.h"
#import "JXPagerView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryTypeModel.h"
#import "QYCLA_WQWPartyListVC.h"
#import "SDCycleScrollView.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_SVGPas.h"
#import "UIViewController+Extension.h"
#import "SWEET_NewHotChatMainVC.h"
#import "QYCLA_PublicHotChatModel.h"
#import "QYCLA_SonRankModel.h"
#import "QYCLA_AvatarView.h"
#import "TYCyclePagerView.h"
#import "TYPageControl.h"
#import "BannerCollectionViewCell.h"
#import "QYCLA_WQWMainPartyHeadCell.h"
#import "QYCLA_HomeCategoryModel.h"

@interface QYCLA_WQWPartyRoomMainVC ()<JXPagerViewDelegate,JXCategoryViewDelegate,JXPagerMainTableViewGestureDelegate,TYCyclePagerViewDataSource,TYCyclePagerViewDelegate,UICollectionViewDataSource,UICollectionViewDelegate>

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

//banner
@property (nonatomic,strong) TYCyclePagerView *qyParm_cycleView;
@property (nonatomic,strong) TYPageControl *pageControl;
@property (nonatomic, strong) NSMutableArray *qyParm_bannerArray;


@property (strong, nonatomic) UIView *qyParm_headerBgView;

@property (nonatomic, strong) UIView *guangchangView;

@property (nonatomic, strong) UIView *headView;

@property (nonatomic, strong) NSArray *dataSourceArray;

@property (nonatomic, strong) UICollectionView *collectionView;

@property (nonatomic,strong) QYCLA_AvatarView *bigAvatar;

@property (nonatomic,strong) YYLabel *bigContent;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@end

@implementation QYCLA_WQWPartyRoomMainVC

- (void)setupUI {
    
    [self.view addSubview:self.qyParm_pagingView];
    [self.qyParm_pagingView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.equalTo(self.view);
        make.width.offset(kWidth);
    }];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    kWeakObj(self);
    self.qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        //获取baner 数据
        [self qyFunc_getBannerData];
        //获取广场留言
        [self qyFunc_getHistory];
        //热门数据
        [self getRecommendData];
        // 刷新红包配送列表
        [RedPacketFloatManager requestRedEnvelopeDelivery];
        
        QYCLA_WQWPartyListVC *category = (QYCLA_WQWPartyListVC *)self.qyParm_pagingView.currentList;
        [category requestData];
    }];

}

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self qyFunc_getHistory];

}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.qyParm_bannerArray = [NSMutableArray array];

    [self setupUI];
    //获取baner 数据
    [self qyFunc_getBannerData];
    //获取广场留言
    [self qyFunc_getHistory];
    //热门数据
    [self getRecommendData];
    
}

- (void)qyFunc_getBannerData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getBannerwithType:kHMD("party") qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray) {
        weakSelf.qyParm_bannerArray = [NSMutableArray arrayWithArray:qyParm_bannerArray];
        [weakSelf.qyParm_cycleView reloadData];
        weakSelf.pageControl.numberOfPages = weakSelf.qyParm_bannerArray.count;
    }];
}

//广场留言
- (void)qyFunc_getHistory {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(1);
    parameters[kHMD("pagesize")] = @(20);
    parameters[kHMD("detail_flg")] = @"Y";
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/history") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *list = [d valueForKey:@"list"];
        
        if (list.count >=1) {
            
            NSDictionary *firstDic = [list ls_objectAtIndex:0];
            NSDictionary *public_chat_extra = [firstDic valueForKey:kHMD("public_chat_extra")];
            QYCLA_PublicHotChatModel *qyParm_chatModel = [QYCLA_PublicHotChatModel qyFunc_modelWithJson:public_chat_extra];
            [self.bigAvatar qyFunc_setViewDataWithAvatarUrl:qyParm_chatModel.fromUser.user_avatar decorationUrl:qyParm_chatModel.fromUser.user_frame_source];
            
            //第一人留言
            CGFloat width = self.guangchangView.width - self.bigAvatar.right - kScaleWidth(14);
            NSMutableAttributedString * attributedNickname = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@:",qyParm_chatModel.fromUser.user_nickname]];
            attributedNickname.yy_font = kGlobelMediumFont(13);
            attributedNickname.yy_color = kWhiteColor;
            
            NSMutableAttributedString *attributedContent = [qyParm_chatModel.content qyFunc_yylabelEmotionStringWithEmojiHeight:16 font:kGlobelMediumFont(12) scalePercent:0.8].mutableCopy;
            attributedContent.yy_font = kGlobelMediumFont(13);
            attributedContent.yy_color = kColor(0xFFEC7D);
            [attributedNickname appendAttributedString:attributedContent];
            attributedNickname.yy_lineSpacing = 6;
            
            YYTextContainer  *container = [YYTextContainer containerWithSize:CGSizeMake(width,MAXFLOAT)];
            container.maximumNumberOfRows = 1;
            container.truncationType = YYTextTruncationTypeEnd; // 设置结尾处为省略号，默认只是截断
        
            NSDictionary *attDic = @{NSFontAttributeName: kGlobelMediumFont(13), NSForegroundColorAttributeName:kColor(0xFFEC7D)};
            container.truncationToken = [[NSAttributedString alloc] initWithString:@"..." attributes:attDic];
            self.bigContent.textLayout = [YYTextLayout layoutWithContainer:container text:attributedNickname];
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

//热门数据
- (void)getRecommendData {
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("location")] = @"hot";
    parameters[@"page"] = @(1);
    parameters[kHMD("pagesize")] = @(20);
    parameters[kHMD("recommend_list_flg")] = @"Y";

    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOHomeCategory pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *recommend_list = [data valueForKey:kHMD("recommend_list")];

        if (recommend_list.count > 0) {
            weakSelf.dataSourceArray = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:[recommend_list yy_modelToJSONString]];
            
            for (QYCLA_HomeCategoryModel * model in weakSelf.dataSourceArray) {
                    for (QYCLA_HomeCategoryTypeModel *cateModel in weakSelf.qyParm_categoryArr) {
                        if ([model.room_party_category_id isEqualToString:@"0"] && [cateModel.party_name isEqualToString:@"交友"]) {
                            model.room_category = cateModel.party_name;
                            model.party_tag_bg = cateModel.party_tag_bg;
                        }else if ([model.room_party_category_id isEqualToString:cateModel.party_category_id]){
                            model.room_category = cateModel.party_name;
                            model.party_tag_bg = cateModel.party_tag_bg;
                        }
                    }
            }
            weakSelf.headView.height = kScaleWidth(182);
            [weakSelf.collectionView reloadData];
        }else{
            weakSelf.headView.height = 0;
        }
        weakSelf.qyParm_cycleView.whc_y = self.headView.bottom + kScaleWidth(12);
        weakSelf.qyParm_headerBgView.height = weakSelf.qyParm_cycleView.whc_maxY;

        [self.qyParm_pagingView reloadData];

    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
    
   
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    YZEBasicBannerModel *model = self.qyParm_bannerArray[index];
    if (model.qyParm_targetType == YZEAppTargetRoom || model.qyParm_targetType == YZEAppTargetRoomNumber) {
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomBannerEnter];
    }
    [self qyFunc_gotoTargetWithTargetType:model.qyParm_targetType targetUrl:model.carousel_href targetID:model.carousel_id shareFlg:model.share_flg webCategory:YZEWebCarousel];
}





- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerBgView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerBgView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 0.001;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return nil;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return 1;
}


- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    
    QYCLA_WQWPartyListVC *vc = [QYCLA_WQWPartyListVC new];
    QYCLA_HomeCategoryTypeModel * model = [self.qyParm_categoryArr ls_objectAtIndex:index];
    model.location = @"hot";
    vc.cateModel = model;
    vc.categoryArr = self.qyParm_categoryArr;
    vc.qyParm_pagingView = self.qyParm_pagingView;
    return vc;
}


- (void)viewToTop {
//    QYCLA_WQWPartyListVC *category = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
//    [category.tableView scrollToTop];
}

- (JXPagerView *)qyParm_pagingView{
    if(!_qyParm_pagingView){
        _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
        _qyParm_pagingView.backgroundColor = [UIColor clearColor];
        _qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
        _qyParm_pagingView.cellBgColor = [UIColor clearColor];
        
        _qyParm_pagingView.mainTableView.gestureDelegate = self;
    }
    return _qyParm_pagingView;
}

- (UIView *)listView{
    return self.view;
}

- (BOOL)mainTableViewGestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    if (otherGestureRecognizer == self.listContainerView.scrollView.panGestureRecognizer) {
        return NO;
    }
    return true;
}
#pragma mark  无限轮播图
- (TYCyclePagerView *)qyParm_cycleView{
    if (!_qyParm_cycleView) {
        _qyParm_cycleView = [[TYCyclePagerView alloc] initWithFrame: CGRectMake(kScaleWidth(12), self.headView.bottom + kScaleWidth(12), kWidth - kScaleWidth(24), kScaleWidth(80))];
        _qyParm_cycleView.backgroundColor = [UIColor clearColor];
        _qyParm_cycleView.dataSource = self;
        _qyParm_cycleView.delegate = self;
        _qyParm_cycleView.autoScrollInterval = 3;
        _qyParm_cycleView.isInfiniteLoop = YES;
        
        _qyParm_cycleView.layer.masksToBounds = true;
        _qyParm_cycleView.layer.cornerRadius = kScaleWidth(12);
        [_qyParm_cycleView registerClass:[BannerCollectionViewCell class] forCellWithReuseIdentifier:@"BannerCollectionViewCell"];
    }
    return _qyParm_cycleView;
}
-(TYPageControl *)pageControl
{
    
    if (!_pageControl) {
        _pageControl = [[TYPageControl alloc] init];
        _pageControl.currentPageIndicatorSize = CGSizeMake(kScaleWidth(8), kScaleWidth(2));
        _pageControl.pageIndicatorSize = CGSizeMake(kScaleWidth(8), kScaleWidth(2));
        _pageControl.currentPageIndicatorImage = [UIImage imageNamed:@"home_page_current_dot"];
        _pageControl.pageIndicatorImage = [UIImage imageNamed:@"home_page_other_dot"];
        [self.qyParm_cycleView addSubview:_pageControl];
        
        [_pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.qyParm_cycleView);
            make.height.offset(kScaleWidth(20));
            make.left.right.equalTo(self.qyParm_cycleView);
        }];
    }
    return _pageControl;
}

-(NSInteger)numberOfItemsInPagerView:(TYCyclePagerView *)pageView{
    
    return self.qyParm_bannerArray.count;
}


- (__kindof UICollectionViewCell *)pagerView:(TYCyclePagerView *)pagerView cellForItemAtIndex:(NSInteger)index{
    BannerCollectionViewCell *cell = [pagerView dequeueReusableCellWithReuseIdentifier:@"BannerCollectionViewCell" forIndex:index];
    YZEBasicBannerModel *model = [self.qyParm_bannerArray ls_objectAtIndex:index];
    cell.imageUrl = model.carousel_url;
    return cell;
}
- (TYCyclePagerViewLayout *)layoutForPagerView:(TYCyclePagerView *)pageView {
    
    TYCyclePagerViewLayout *layout = [[TYCyclePagerViewLayout alloc]init];
    layout.itemSize = CGSizeMake(kWidth - kScaleWidth(24), CGRectGetHeight(pageView.frame));
    layout.itemSpacing = 0;
    layout.itemHorizontalCenter = YES;
    layout.layoutType = TYCyclePagerTransformLayoutNormal;
    return layout;
}

-(void)pagerView:(TYCyclePagerView *)pageView didScrollFromIndex:(NSInteger)fromIndex toIndex:(NSInteger)toIndex{

    self.pageControl.currentPage = toIndex;
}
- (void)pagerView:(TYCyclePagerView *)pageView didSelectedItemCell:(__kindof UICollectionViewCell *)cell atIndex:(NSInteger)index{
    
    YZEBasicBannerModel *model = self.qyParm_bannerArray[index];
    if (model.qyParm_targetType == YZEAppTargetRoom || model.qyParm_targetType == YZEAppTargetRoomNumber) {
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomBannerEnter];
    }
    [self qyFunc_gotoTargetWithTargetType:model.qyParm_targetType targetUrl:model.carousel_href targetID:model.carousel_id shareFlg:model.share_flg webCategory:YZEWebCarousel];
}

-(void)requestForRoomId:(NSString *)type{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = type;
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/room/randomRoom" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        
        NSString *room_id = [NSString stringWithFormat:@"%@",data[@"room_id"]];

        if ([NSString isBlankString:room_id]) {
            [Toast showTipsViewWithString:@"暂无房间"];
            return;
        }
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomTable];
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
        }];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

- (UIView *)guangchangView{
    if(!_guangchangView){
        
        kWeakSelf
        
        _guangchangView = [[UIView alloc] initWithFrame:CGRectMake(kScaleWidth(12), kScaleWidth(20), kWidth - kScaleWidth(24), kScaleWidth(170))];
        _guangchangView.backgroundColor = [UIColor clearColor];
        
        UIImageView *imageView = [[UIImageView alloc] init];
        imageView.image = [UIImage imageNamed:@"home_guangchang_bg"];
        imageView.contentMode = UIViewContentModeScaleToFill;
        imageView.userInteractionEnabled = true;
        [_guangchangView addSubview:imageView];
        
        [imageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf requestForRoomId:@"hot"];
        }]];
        
        CGFloat width = kScaleWidth(196);
        CGFloat partyWidth = kScaleWidth(152);
        CGFloat gameWidth = kScaleWidth(160);

        [imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.offset(0);
            make.width.offset(width);
            make.height.offset(kScaleWidth(107));
        }];
        
        UIImageView *partyImg = [[UIImageView alloc] init];
        partyImg.image = [UIImage imageNamed:@"home_party_bg"];
        partyImg.contentMode = UIViewContentModeScaleToFill;
        partyImg.userInteractionEnabled = true;
        [_guangchangView addSubview:partyImg];
        
        [partyImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf requestForRoomId:@"party_category"];
        }]];
        [partyImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.top.offset(0);
            make.width.offset(partyWidth);
            make.height.offset(kScaleWidth(49));
        }];
        
        UIImageView *gameImg = [[UIImageView alloc] init];
        gameImg.image = [UIImage imageNamed:@"home_game_bg"];
        gameImg.contentMode = UIViewContentModeScaleToFill;
        gameImg.userInteractionEnabled = true;
        [_guangchangView addSubview:gameImg];
        
        [gameImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            if (weakSelf.pushToVc) {
                weakSelf.pushToVc();
            }
        }]];
        
        [gameImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.offset(0);
            make.top.equalTo(partyImg.mas_bottom).offset(kScaleWidth(5));
            make.width.offset(gameWidth);
            make.height.offset(kScaleWidth(53));
        }];
        
        //广场
        UIImageView *spaceImg = [[UIImageView alloc] init];
        spaceImg.image = [UIImage imageNamed:@"home_guangchang_buttom"];
        spaceImg.contentMode = UIViewContentModeScaleToFill;
        spaceImg.userInteractionEnabled = true;
        [_guangchangView addSubview:spaceImg];
        
        [spaceImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [QYCLA_BuriedPointTool insertPointType:PointFrontPage];
            SWEET_NewHotChatMainVC *hotChat = [[SWEET_NewHotChatMainVC alloc] init];
            [weakSelf.navigationController pushViewController:hotChat animated:YES];
        }]];
        
        [spaceImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(imageView.mas_left);
            make.right.equalTo(gameImg.mas_right);
            make.top.equalTo(gameImg.mas_bottom).offset(kScaleWidth(14));
            make.height.offset(kScaleWidth(36));
        }];
        
        UIImageView *spaceIconImg = [[UIImageView alloc] init];
        spaceIconImg.image = [UIImage imageNamed:@"home_guangchang_icon"];
        [spaceImg addSubview:spaceIconImg];
        [spaceIconImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.offset(0);
            make.left.offset(kScaleWidth(12));
            make.height.offset(kScaleWidth(22));
            make.width.offset(kScaleWidth(74));
        }];
        
        self.bigAvatar = [[QYCLA_AvatarView alloc] init];
        self.bigAvatar.contentMode = UIViewContentModeScaleAspectFill;
        self.bigAvatar.layer.cornerRadius = kScaleWidth(12);
        self.bigAvatar.layer.masksToBounds = true;
        [spaceImg addSubview:self.bigAvatar];
        [self.bigAvatar mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(spaceIconImg.mas_right).offset(kScaleWidth(10));
            make.centerY.offset(0);
            make.height.offset(kScaleWidth(24));
            make.width.offset(kScaleWidth(24));
        }];
        
        self.bigContent = [[YYLabel alloc] init];
        self.bigContent.numberOfLines = 0;
        [spaceImg addSubview:self.bigContent];
        [self.bigContent mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.bigAvatar.mas_right).offset(kScaleWidth(2));
            make.right.offset(-kScaleWidth(12));
            make.centerY.offset(0);
        }];
        
    }
    return _guangchangView;
}

- (UIView *)qyParm_headerBgView{
    if (!_qyParm_headerBgView) {
        UIView *qyParm_bgView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(230))];
        _qyParm_headerBgView = qyParm_bgView;
        
        [qyParm_bgView addSubview:self.guangchangView];
        
        [qyParm_bgView addSubview:self.headView];

        [qyParm_bgView addSubview:self.qyParm_cycleView];

    }
    return _qyParm_headerBgView;;
}


- (UIView *)headView{
    if (!_headView) {
        QYCLA_GradientView *bgView = [[QYCLA_GradientView alloc]initWithFrame:CGRectMake(kScaleWidth(12), self.guangchangView.bottom, kWidth-kScaleWidth(24), kScaleWidth(182))];
        bgView.clipsToBounds = true;
        bgView.layer.masksToBounds = YES;
        bgView.layer.cornerRadius = kScaleWidth(12);
        bgView.layer.borderWidth = kScaleWidth(2);
        bgView.layer.borderColor = kWhiteColor.CGColor;
        bgView.qyParm_gradientType = YZEGradientTypeTopToBottom;
        bgView.qyParm_gradientColorArrays = @[kColor(0xDCEEFF),kColor(0xFFFFFF)];
        
        UIImageView *topImage = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"home_partyList_Hot_image"]];
        topImage.contentMode = UIViewContentModeScaleToFill;
        [bgView addSubview:topImage];
        [topImage mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(2));
            make.right.offset(-kScaleWidth(2));
            make.width.offset(kScaleWidth(125));
            make.height.offset(kScaleWidth(122));
        }];
        
        UILabel *descLab = [[UILabel alloc] init];
        descLab.text = @"官方推荐";
        descLab.textColor = kColor(0x181818);
        descLab.font = kGlobelSemiboldFont(16);
        [bgView addSubview:descLab];
        [descLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.offset(kScaleWidth(16));
            make.top.offset(kScaleWidth(10));
        }];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = CGSizeMake(kScaleWidth(98), kScaleWidth(130));
        layout.minimumLineSpacing = kScaleWidth(10);
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.bounces = false;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        [collectionView registerClass:[QYCLA_WQWMainPartyHeadCell class] forCellWithReuseIdentifier:kHMD("QYCLA_WQWMainPartyHeadCell")];

        self.collectionView = collectionView;
        [bgView addSubview:collectionView];
        [collectionView whc_AutoSize:kScaleWidth(15) top:kScaleWidth(32) right:kScaleWidth(15) bottom:kScaleWidth(5)];
        _headView = bgView;
    }
    return _headView;
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWMainPartyHeadCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("QYCLA_WQWMainPartyHeadCell") forIndexPath:indexPath];

    [cell setDataModel:[self.dataSourceArray ls_objectAtIndex:indexPath.row]];
    return cell;
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HomeCategoryModel *model = [self.dataSourceArray ls_objectAtIndex:indexPath.row];
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomTable];

    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}


@end


