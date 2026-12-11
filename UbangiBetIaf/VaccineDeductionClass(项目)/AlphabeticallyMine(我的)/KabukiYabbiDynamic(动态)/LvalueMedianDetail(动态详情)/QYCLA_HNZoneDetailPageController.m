
#import "QYCLA_HNZoneDetailPageController.h"
#import "HNZoneDetailModel.h"
#import "QYCLA_HNZoneDetailHeaderView.h"
#import "QYCLA_HNZoneCommentController.h"
#import "QYCLA_HNZoneGiftController.h"
#import "QYCLA_HNZoneLikedController.h"
#import "QYCLA_HNZonePlayerControlView.h"
#import "QYCLA_HNZoneInputController.h"
#import "QYCLA_HNZoneDetailCommentLayout.h"
#import "QYCLA_HNZoneGiftLayout.h"

#import "QYCLA_HNZoneBasePageController.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_HomePageBaseController.h"

#import "JXCategoryView.h"
#import "JXPagerView.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"

#import "QYCLA_XZGiftListVC.h"
#import "QYCLA_SPButton.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "QYCLA_TagViewModel.h"
#import "WHC_AutoLayout.h"

#define JXheightForHeaderInSection  kScaleWidth(40)

#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)
@interface QYCLA_HNZoneDetailPageController ()<UIGestureRecognizerDelegate, HNZoneInputControllerDelegate, UIScrollViewDelegate, JXPagerViewDelegate, JXCategoryViewDelegate>
@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;

@property (nonatomic, assign) CGFloat viewTop;

@property (nonatomic, strong) NSArray *qyParm_categoryController;

@property (nonatomic, assign) CGPoint qyParm_lastPoint;
@property (nonatomic, weak) QYCLA_HNZoneDetailHeaderView *qyParm_headerView;
@property (nonatomic, strong) HNZoneDetailModel *qyParm_detailModel;
@property (nonatomic, copy) NSString *qyParm_is_new;

@property (nonatomic, strong) QYCLA_HNZonePlayerControlView *controlView;
@property (nonatomic, strong) QYCLA_HNZoneLikedController *qyParm_zoneLiked;

@property (nonatomic, strong) QYCLA_HNZoneInputController *inputController;

@property (nonatomic, weak) UIButton *qyParm_giftButton;

@property (nonatomic, strong) QYCLA_HNZoneCommentController *qyParm_zoneComment;
@property (nonatomic, strong) QYCLA_HNZoneGiftController *qyParm_zoneGift;

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray <NSString *> *titles;

@property (nonatomic, strong) NSArray <id<JXPagerViewListViewDelegate>> *qyParm_controllers;

@end

@implementation QYCLA_HNZoneDetailPageController

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
   

}


- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [self qyFunc_pauseVoice];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.qyParm_is_new = @"Y";
    self.gk_navTitle = @"动态详情";
    self.qyParm_listZoneModel.showAllText = YES;
    
    [self qyFunc_setUpView];
    [self hn_footerView];
    
    [self ttz_getData];
    [self ttz_setLocalData];

}

- (void)qyFunc_setUpView {
    
    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    [self.view addSubview:self.qyParm_pagingView];
    [self.qyParm_pagingView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.mas_equalTo(self.view);
        make.bottom.offset(-FOOTVIEWHEIGHT);
    }];
    
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = kBackgroundColor;
    
    kWeakObj(self);
    MJRefreshHeader *head = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        QYCLA_HNZoneBasePageController *currentListVC = self.qyParm_controllers[self.qyParm_categoryView.selectedIndex];
        
        [currentListVC qyFunc_beginHeaderRefresh];
        kWeakObj(self);
        currentListVC.qyParm_endHeaderRefreshCallback = ^{
            kStrongObj(self);
            [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        };
        
        [self ttz_getData];
    }];
    head.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.mainTableView.mj_header = head;
    _qyParm_pagingView.mainTableView.backgroundColor = kBackgroundColor;
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(moreActoin) image:kHMD("homepage_more_black")];


}

- (void)moreActoin {
    [QYCLA_CommonRequestManager qyFunc_requestZoneWithUser_id:self.qyParm_detailModel.posts_detail.user_id posts_id:self.qyParm_detailModel.posts_detail.short_posts_id posts_is_selection:self.qyParm_detailModel.posts_detail.short_posts_is_selection byView:self.gk_navRightBarButtonItem.customView];
}



- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerView.viewHeight;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return JXheightForHeaderInSection;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}


- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    
    return self.qyParm_controllers[index];
    
}

- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
}


- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didClickSelectedItemAtIndex:(NSInteger)index {
}

- (void)categoryView:(JXCategoryBaseView *)categoryView scrollingFromLeftIndex:(NSInteger)leftIndex toRightIndex:(NSInteger)rightIndex ratio:(CGFloat)ratio{
}



- (NSArray<id<JXPagerViewListViewDelegate>> *)qyParm_controllers {
    
    if (!_qyParm_controllers) {
        kWeakObj(self);
        QYCLA_HNZoneCommentController *qyParm_zoneComment = [[QYCLA_HNZoneCommentController alloc] init];
        self.qyParm_zoneComment = qyParm_zoneComment;
        qyParm_zoneComment.qyParm_detailModel = self.qyParm_detailModel;
        qyParm_zoneComment.qyParm_posts_id = self.qyParm_posts_id;
        qyParm_zoneComment.qyParm_updateHeaderHander = ^{
            kStrongObj(self);
            [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel:self.qyParm_detailModel needLayout:NO];
        };
        [self addChildViewController:qyParm_zoneComment];
        
        [qyParm_zoneComment setQyParm_refreshCount:^(BOOL hide) {
            if ([self.qyParm_categoryView viewWithTag:888]) {
                [self.qyParm_categoryView viewWithTag:888].hidden = hide;
            }
        }];
        
        _qyParm_controllers = @[qyParm_zoneComment];
    }
    return _qyParm_controllers;
}



- (NSArray<NSString *> *)titles {
    
    if (!_titles) {
        
        _titles = @[@" "];



    }
    return _titles;
}

- (QYCLA_HNZoneDetailHeaderView *)qyParm_headerView {
    
    if (!_qyParm_headerView) {
        QYCLA_HNZoneDetailHeaderView *qyParm_headerView = [[QYCLA_HNZoneDetailHeaderView alloc] init];
        [self.view addSubview:qyParm_headerView];
        _qyParm_headerView = qyParm_headerView;
        
        kWeakObj(self);
        qyParm_headerView.qyParm_clickHandler = ^(HNZoneDetailModel * _Nonnull datailModel, TTZZoneDetailViewClickType type, QYCLA_HNZoneDetailHeaderView * _Nonnull newHeaderView) {
            kStrongObj(self);
            if (type == TTZZoneDetailViewClickAvatar) {
                
              
                
                for (UIViewController *vc in self.navigationController.viewControllers) {
                    
                    if ([vc isKindOfClass:[QYCLA_HomePageBaseController class]]) {
                        QYCLA_HomePageBaseController *personData = (QYCLA_HomePageBaseController *)vc;
                        kLog(@"---%@", personData.user_id);
                        if ([personData.user_id isEqualToString:self.qyParm_listZoneModel.user_id]) {
                            [self.navigationController popToViewController:personData animated:YES];
                            return ;
                        }
                    }
                }
                
                
                [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: datailModel.posts_detail.user_id];

                
                
            } else if (type == TTZZoneDetailViewClickMore) {
                
                [self ttz_showPopViewWithZoneModel:datailModel.posts_detail containerView:newHeaderView];
                
            } else if (type == TTZZoneDetailViewClickLike) {
                [self ttz_follow];
                
            } else if (type == TTZZoneDetailViewClickVoice) {
                [self qyFunc_didTouchToPlayVoice];
            }else if (type == TTZZoneDetailViewClickGift){
                [self hn_sendGift];
            }
        };
        
        qyParm_headerView.qyParm_updateLayoutHandler = ^(QYCLA_HNZoneDetailHeaderView * _Nonnull newHeaderView) {
            kStrongObj(self);
            [self.qyParm_categoryView reloadData];
        };
        
        qyParm_headerView.qyParm_sendGiftHandler = ^(QYCLA_HNZoneDetailHeaderView * _Nonnull qyParm_headerView) {
            kStrongObj(self);
            [self hn_sendGift];
        };
        
        MJWeakSelf;
        qyParm_headerView.qyParm_pushGiftListHandler = ^{
            QYCLA_XZGiftListVC *vc = [[QYCLA_XZGiftListVC alloc] init];
            vc.qyParm_dynamicID = weakSelf.qyParm_detailModel.posts_detail.short_posts_id;
            vc.qyParm_listZoneModel = weakSelf.qyParm_listZoneModel;
            [weakSelf.navigationController pushViewController:vc animated:true];
        };
        
        qyParm_headerView.showUserAction = ^(HNZoneDetailGiftModel * _Nonnull model) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];

        };
        
        qyParm_headerView.containerView.qyParm_tagClickHandler = ^(id  _Nonnull model) {
            XZTagModel *qyParm_tagModel = model;
            QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
            vc.qyParm_tag_id = qyParm_tagModel.short_posts_tag_id;
            [weakself.navigationController pushViewController:vc animated:true];
        };
    }
    return _qyParm_headerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(kMargin16, 0, self.view.width, kScaleWidth(50))];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = kBackgroundColor;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor222;
        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.cellSpacing = kScaleWidth(20);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(15);
         
        UIView *view = [[UIView alloc]init];
        view.tag = 888;
        view.backgroundColor = [UIColor clearColor];
        [_qyParm_categoryView addSubview:view];
        [view whc_AutoSize:kMargin16 top:0 right:kMargin16 bottom:0];
        UIImage *flipImage = kIMAGEMake(kHMD("skill_pingjia_bottom"));

        UIImage *fimg1 = [UIImage imageWithCGImage:flipImage.CGImage scale:flipImage.scale orientation:UIImageOrientationDownMirrored];
        UIImageView *img = [[UIImageView alloc]initWithImage:fimg1];
        [view addSubview:img];
        img.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(0).whc_Height(kScaleWidth(18));

        
        UILabel *lab1 = [UILabel new];
        lab1.textColor = kTitleColor222;
        lab1.font = kGlobelMediumFont(14);
        lab1.text = @"    全部评论";
        [view addSubview:lab1];
        lab1.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kScaleWidth(12)).whc_BottomSpace(0);
        lab1.backgroundColor = kWhiteColor;
        
    }
    return _qyParm_categoryView;
}




- (void)hn_footerView {
    
    _inputController = [[QYCLA_HNZoneInputController alloc] initWithFrame:CGRectMake(0, kHeight - FOOTVIEWHEIGHT, self.view.frame.size.width, FOOTVIEWHEIGHT)];
    _inputController.textView.qyParm_inputTextView.qyParm_placeHolder = @"请输入评论内容";
    _inputController.delegate = self;
    [self.view addSubview:_inputController];
    
}

- (void)inputController:(QYCLA_HNZoneInputController *)inputController didChangeHeight:(CGFloat)height
{
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        
        CGRect inputFrame = ws.inputController.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y =self.view.height - height;
        
        ws.inputController.frame = inputFrame;

    } completion:nil];
}

- (void)inputController:(QYCLA_HNZoneInputController *)inputController didSendMessage:(NSString *)msg
{
    
    NSLog(@"发送内容%@",msg);
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"content"] = msg;
    parameters[kHMD("posts_id")] = self.qyParm_posts_id;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/addComment") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self.inputController reset];
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSDictionary *comments = [data valueForKey:kHMD("comment")];

        HNZoneDetailCommentsModel *newCommentModel = [HNZoneDetailCommentsModel qyFunc_modelWithJson:comments];
        
        QYCLA_HNZoneDetailCommentLayout *layout = [[QYCLA_HNZoneDetailCommentLayout alloc] init];
        
        [layout qyFunc_layoutWithCommentModel:newCommentModel];
        [self.qyParm_zoneComment qyFunc_addCommentWithLayout:layout];
        
        HNZoneModel *qyParm_zoneModel = self.qyParm_detailModel.posts_detail;
        NSInteger commentCount = [qyParm_zoneModel.short_posts_comment_num integerValue];
        qyParm_zoneModel.short_posts_comment_num = [NSString stringWithFormat:kHMD("%ld"), commentCount + 1];
        self.qyParm_detailModel.posts_detail = qyParm_zoneModel;
        
        [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel:self.qyParm_detailModel needLayout:true];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [self.inputController reset];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.inputController reset];

    } qyParm_endRefresh:^{
    } showLoading:true];
    

}






- (void)ttz_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = self.qyParm_posts_id;


    parameters[kHMD("is_new")] = self.qyParm_is_new;

    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/detail") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dataDic = [responseObject valueForKey:@"d"];




        
        HNZoneDetailModel *qyParm_detailModel = [HNZoneDetailModel qyFunc_modelWithJson:dataDic];
        
        HNZoneModel *qyParm_zoneModel = qyParm_detailModel.posts_detail;
        qyParm_zoneModel.showAllText = YES;
        
        self.qyParm_detailModel = qyParm_detailModel;
        
        
        
        self.qyParm_zoneComment.qyParm_detailModel = qyParm_detailModel;
        [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel:self.qyParm_detailModel needLayout:YES];
        
        self.qyParm_headerView.frame = CGRectMake(0, 0, self.view.width, self.qyParm_headerView.viewHeight);
        [self reshr];
        [self.qyParm_pagingView reloadData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if ([[responseObject valueForKey:@"c"] integerValue] == 10087)



        {
            [Toast showTipsViewWithString:responseObject[@"m"]];




            [self.navigationController popViewControllerAnimated:YES];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
    
    
    
    
}

- (void)reshr {
    
    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/giftlist_260") pamameters:@{kHMD("posts_id") : self.qyParm_detailModel.posts_detail.short_posts_id} qySucHandler:^(id  _Nonnull responseObject) {


        
        
        NSDictionary *d = responseObject[@"d"];




       
        NSString *qyParm_total_coin = kstrForMat(d[kHMD("total_coin")], @"");




        
        NSString *string = [NSString stringWithFormat:@"%@人送礼 %@助力值",d[@"total_user_num"],qyParm_total_coin];
        [self.qyParm_headerView.qyParm_rightButton setTitle:string forState:(UIControlStateNormal)];
        [self.qyParm_headerView.qyParm_rightButton setImageTitleSpace:5];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } qyParm_endRefresh:^{

    } showLoading:true];
}

- (void)ttz_setLocalData {
    
    if (self.qyParm_listZoneModel != nil) {
        
        HNZoneModel *qyParm_zoneModel = self.qyParm_listZoneModel;
        
        HNZoneDetailModel *qyParm_detailModel = [[HNZoneDetailModel alloc] init];
        
        qyParm_detailModel.posts_detail = qyParm_zoneModel;
        
        self.qyParm_zoneComment.qyParm_detailModel = qyParm_detailModel;
        
        [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel:qyParm_detailModel needLayout:YES];

        [self.qyParm_pagingView reloadData];
    }
}





- (void)hn_sendGift {
    [self.inputController reset];
    [self.qyParm_giftView qyFunc_showView];
}


- (void)ttz_showPopViewWithZoneModel:(HNZoneModel *)qyParm_zoneModel containerView:(QYCLA_HNZoneDetailHeaderView *)containerView {
    [QYCLA_CommonRequestManager qyFunc_requestZoneWithUser_id:qyParm_zoneModel.user_id posts_id:qyParm_zoneModel.short_posts_id posts_is_selection:qyParm_zoneModel.short_posts_is_selection byView:containerView.containerView.qyParm_moreButton];
}


- (void)deletePosts:(NSDictionary *)parameters {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/delete") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        [self.navigationController popViewControllerAnimated:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:YES];
}

- (void)qyFunc_didTouchToPlayVoice {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying == YES) {
           
           if (self.qyParm_detailModel.posts_detail.isPlaying == YES) {
               
               [self qyFunc_pauseVoice];
               
           } else {
               
               [self qyFunc_pauseVoice];
               
               [self qyFunc_playVoice];
               
           }
       } else {
           
           [self qyFunc_playVoice];
       }
    
}

- (void)qyFunc_playVoice {
    
    HNZoneModel *qyParm_zoneModel = self.qyParm_detailModel.posts_detail;
    
    qyParm_zoneModel.isPlaying = YES;
    
    self.qyParm_detailModel.posts_detail = qyParm_zoneModel;
    
    [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel: self.qyParm_detailModel needLayout:NO];
    
    
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        
        kWeakObj(self);
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:qyParm_zoneModel.short_posts_voice_url qyParm_finishPlayingHandler:^{
            kStrongObj(self);
            [self qyFunc_pauseVoice];
        }];
        
    });
}


- (void)qyFunc_pauseVoice {
    
   HNZoneModel *qyParm_zoneModel = self.qyParm_detailModel.posts_detail;
    
    qyParm_zoneModel.isPlaying = false;
    
    self.qyParm_detailModel.posts_detail = qyParm_zoneModel;
    
    [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel: self.qyParm_detailModel needLayout:NO];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    

}

- (void)ttz_follow {
    
    HNZoneModel *qyParm_zoneModel = self.qyParm_detailModel.posts_detail;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = qyParm_zoneModel.short_posts_id;


    if (qyParm_zoneModel.posts_like_id == YES) {
        parameters[kHMD("is_like")] = @"N";




    } else {
        parameters[kHMD("is_like")] = @"Y";




    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/like") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSInteger count = [qyParm_zoneModel.short_posts_like_num integerValue];
        
        if (qyParm_zoneModel.posts_like_id == YES) {
            count--;
        } else {
            count++;
        }
        
        qyParm_zoneModel.short_posts_like_num = [NSString stringWithFormat:kHMD("%ld"), count];


        
        qyParm_zoneModel.posts_like_id = !qyParm_zoneModel.posts_like_id;
        
        self.qyParm_detailModel.posts_detail = qyParm_zoneModel;
        
        
        NSArray *qyParm_likeArray = self.qyParm_detailModel.like_list;
        
        NSMutableArray *templeArray = [NSMutableArray arrayWithArray:qyParm_likeArray];
        
        QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        if (qyParm_zoneModel.posts_like_id == YES) {
            
            self.qyParm_detailModel.is_like = @"Y";




            
            HNZoneDetailLikeModel *likeModel = [[HNZoneDetailLikeModel alloc] init];
            likeModel.user_id = userInfo.user_id;
            likeModel.user_avatar = userInfo.user_avatar;
            likeModel.user_nickname = userInfo.user_nickname;
            
            [templeArray insertObject:likeModel atIndex:0];
            
            [self.qyParm_zoneLiked qyFunc_followTimelineWithModel:likeModel];
            
        } else {
            self.qyParm_detailModel.is_like = @"N";




            
            for (HNZoneDetailLikeModel *likeModel in qyParm_likeArray) {
                
                if ([likeModel.user_id isEqualToString:userInfo.user_id]) {
                    [templeArray removeObject:likeModel];
                    
                    [self.qyParm_zoneLiked qyFunc_unFollowTimelineWithModel:likeModel];
                    
                    continue;
                }
            }
        }
        self.qyParm_detailModel.like_list = templeArray;
        
        [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel:self.qyParm_detailModel needLayout:NO];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];

}


- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        
 
        if (self.qyParm_returnHandler) {
            self.qyParm_returnHandler(self.qyParm_detailModel.posts_detail);
        }
        
      
    }
}

- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.qyParm_posts_id = self.qyParm_listZoneModel.short_posts_id;
        qyParm_giftView.user_id = self.qyParm_listZoneModel.user_id;
        qyParm_giftView.qyParm_onlyShowPack = YES;
        [qyParm_giftView qyFunc_recieveUserWithUser_avatar:self.qyParm_listZoneModel.user_avatar user_nickname:self.qyParm_listZoneModel.user_nickname];
        [self.view addSubview:qyParm_giftView];
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
            
            HNZoneModel *zonModel = self.qyParm_detailModel.posts_detail;
            
            zonModel.short_posts_gift_num = [NSString stringWithFormat:kHMD("%ld"), [zonModel.short_posts_gift_num integerValue] + 1];


            
            [self.qyParm_headerView qyFunc_setHeanderViewDataWithDetailModel:self.qyParm_detailModel needLayout:NO];
            
            QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
            
            HNZoneGiftModel *qyParm_giftModel = [[HNZoneGiftModel alloc] init];
            qyParm_giftModel.user_rich_level = userInfo.user_rich_level;
            qyParm_giftModel.user_charm_level = userInfo.user_charm_level;
            qyParm_giftModel.send_coin = [NSString stringWithFormat:kHMD("%ld"), [qyParm_detailModel.gift_number integerValue] * [qyParm_detailModel.gift_coin integerValue]];


            qyParm_giftModel.user_birth = userInfo.user_birth;
            qyParm_giftModel.gift_num = qyParm_detailModel.gift_number;
            qyParm_giftModel.user_id = userInfo.user_id;
            qyParm_giftModel.user_nickname = userInfo.user_nickname;
            qyParm_giftModel.user_gender = userInfo.user_gender;
            qyParm_giftModel.user_avatar = userInfo.user_avatar;
            qyParm_giftModel.create_time = [NSString qyFunc_getCurrentTimeStamp];
            qyParm_giftModel.gift_logo = qyParm_detailModel.gift_logo;
            qyParm_giftModel.gift_name = qyParm_detailModel.gift_name;
            
            QYCLA_HNZoneGiftLayout *giftLayout = [[QYCLA_HNZoneGiftLayout alloc] init];
            [giftLayout qyFunc_layoutWithGiftModel:qyParm_giftModel];
            
            
            [self.qyParm_zoneGift qyFunc_addGiftWithLayout:giftLayout];
        };
        _qyParm_giftView = qyParm_giftView;
    }
    return _qyParm_giftView;
}

- (void)dealloc {
    
    kLog(@"---动态详情销毁%@", self);
    
}

@end

