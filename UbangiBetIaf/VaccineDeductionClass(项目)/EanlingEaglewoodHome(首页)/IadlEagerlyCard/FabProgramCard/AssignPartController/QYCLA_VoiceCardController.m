
#define ITEM_SPACE kScaleWidth(15)

#import "QYCLA_VoiceCardController.h"
#import "QYCLA_GXCardView.h"
#import "QYCLA_VoiceCardCell.h"
#import "QYCLA_VoiceCardPublishController.h"
#import "QYCLA_VoiceCardModel.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_VoiceCardFunctionView.h"
#import "QYCLA_HNZoneCategoryController.h"
#import <ImSDK/ImSDK.h>
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_VoiceCardDefaultView.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>
#import "QYCLA_GradientView.h"
#import "QYCLA_WaterWaveView.h"
#import "AppDelegate.h"

#import "QYCLA_CZHPopView.h"

@interface QYCLA_VoiceCardController ()<GXCardViewDataSource, GXCardViewDelegate, YZEVoiceCardFunctionViewDelegate, SVGAPlayerDelegate, YZEVoiceCardCellDelegate>
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) UILabel *qyParm_leftLabel;
@property (nonatomic, weak) UIButton *qyParm_publishView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_publishLabel;
@property (nonatomic, weak) UIButton *qyParm_sortButton;
@property (nonatomic, weak) UIButton *qyParm_backButton;
@property (nonatomic, weak) QYCLA_GradientView *qyParm_wholeBackgroud;
@property (nonatomic, weak) QYCLA_GXCardView *cardView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) QYCLA_VoiceCardModel *qyParm_curruntModel;
@property (nonatomic, strong) QYCLA_VoiceCardCell *qyParm_displayCell;
@property (nonatomic, weak) QYCLA_VoiceCardFunctionView *qyParm_functionView;
@property (nonatomic, weak) QYCLA_VoiceCardDefaultView *qyParm_defaultView;



@property(nonatomic, weak) CAEmitterLayer *qyParm_emitterLayer;
@property (nonatomic, strong) SVGAParser *parse;
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, weak) QYCLA_WaterWaveView *qyParm_waveView;
@property (nonatomic, copy) NSString *qyParm_currentSort;
@end

static NSString * const reuseId = @"QYCLA_VoiceCardCell";
static NSInteger  const qyParm_MAXLISTCOUNT = 5;
static NSString * const qyParm_SORT_ONLY_FEMALE = @"只看女生";
static NSString * const qyParm_SORT_ONLY_MALE = @"只看男生";
static NSString * const qyParm_SORT_ONLY_ALL = @"查看全部";
@implementation QYCLA_VoiceCardController

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("find_look_friend");

}


- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    
    [self.qyParm_displayCell qyFunc_pauseVoice];
    
    self.qyParm_emitterLayer.birthRate = 0;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.qyParm_emitterLayer.birthRate = 1;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self qyFunc_update];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    
    self.gk_navigationBar.hidden = true;
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];

    self.page = 1;
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].gender_type == YZEUserGenderFemale) {
        self.qyParm_currentSort = qyParm_SORT_ONLY_MALE;
    } else {
        self.qyParm_currentSort = qyParm_SORT_ONLY_FEMALE;
    }
    
    [self qyFunc_getData];
    
    [self qyFunc_setUpView];
    
    [self eiliao_setUpNavigationBar];
}

- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)eiliao_setUpNavigationBar {
    
    UIButton *pulishButton = [[UIButton alloc] init];
    [pulishButton addTarget:self action:@selector(qyFunc_back) forControlEvents:UIControlEventTouchUpInside];
    [pulishButton setImage:[QYCLA_Image qyFunc_imageNamed:@"navigationbar_back_white"] forState:UIControlStateNormal];


    [pulishButton setTitle:kHMD("   ") forState:(UIControlStateNormal)];

    [self.view addSubview:pulishButton];
    self.qyParm_backButton = pulishButton;
    
    UILabel *qyParm_leftLabel = [[UILabel alloc] init];
    qyParm_leftLabel.text = @"找朋友";
    qyParm_leftLabel.font = kGlobelMediumFont(22);
    qyParm_leftLabel.textColor = kColor(0xffffff);
    [self.view addSubview:qyParm_leftLabel];
    self.qyParm_leftLabel = qyParm_leftLabel;
    
    UIButton *qyParm_publishView = [[UIButton alloc] init];
    [qyParm_publishView addTarget:self action:@selector(qyFunc_publish) forControlEvents:UIControlEventTouchUpInside];
    qyParm_publishView.backgroundColor = kRGBColor(0xFFFFFF, 0.3);
    [self.view addSubview:qyParm_publishView];
    self.qyParm_publishView = qyParm_publishView;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_publishView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    
    UILabel *qyParm_publishLabel = [[UILabel alloc] init];
    qyParm_publishLabel.text = @"我也要发";
    qyParm_publishLabel.font = [UIFont systemFontOfSize:12];
    qyParm_publishLabel.textColor = kColor(0xffffff);
    [qyParm_publishView addSubview:qyParm_publishLabel];
    self.qyParm_publishLabel = qyParm_publishLabel;
    
    
    UIButton *qyParm_sortButton = [[UIButton alloc] init];
    qyParm_sortButton.backgroundColor = kRGBColor(0xFFFFFF, 0.3);
    [qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_sort")] forState:UIControlStateNormal];

    [qyParm_sortButton addTarget:self action:@selector(qyFunc_sort) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_sortButton];
    self.qyParm_sortButton = qyParm_sortButton;
    

    
    
    
}

- (void)qyFunc_update {
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
}

- (void)qyFunc_setUpView {
    

    QYCLA_GradientView *qyParm_wholeBackgroud = [[QYCLA_GradientView alloc] init];
    qyParm_wholeBackgroud.qyParm_gradientType = YZEGradientTypeTopToBottom;
    qyParm_wholeBackgroud.qyParm_gradientColorArrays = @[kColor(0xF996FF), kThemeColor2];
    [self.view addSubview:qyParm_wholeBackgroud];
    self.qyParm_wholeBackgroud = qyParm_wholeBackgroud;
    
    
    QYCLA_WaterWaveView *qyParm_waveView = [[QYCLA_WaterWaveView alloc] init];
    qyParm_waveView.backgroundColor = [UIColor clearColor];
    qyParm_waveView.qyParm_percent = 0.6;
    qyParm_waveView.qyParm_firstWaveColor = kRGBColor(0xffffff, 0.5);
    qyParm_waveView.qyParm_secondWaveColor = kRGBColor(0xffffff, 1.0);
    [self.view addSubview:qyParm_waveView];
    self.qyParm_waveView = qyParm_waveView;
    
    [qyParm_waveView qyFunc_startWave];
    

    QYCLA_GXCardView *cardView = [[QYCLA_GXCardView alloc] init];
    cardView.qyParm_visibleCount = 2;
    cardView.dataSource = self;
    cardView.delegate = self;
    cardView.lineSpacing = 10.0;
    cardView.qyParm_interitemSpacing = ITEM_SPACE;
    cardView.maxAngle = 15.0;
    cardView.maxRemoveDistance = 100.0;
    [cardView registerClass:[QYCLA_VoiceCardCell class] forCellReuseIdentifier:reuseId];
    [self.view addSubview:cardView];
    self.cardView = cardView;
    
    QYCLA_VoiceCardDefaultView *qyParm_defaultView = [[QYCLA_VoiceCardDefaultView alloc] init];
    [self.view addSubview:qyParm_defaultView];
    self.qyParm_defaultView = qyParm_defaultView;
    kWeakObj(self);
    [qyParm_defaultView qyFunc_voiceCardDefaultViewWithReloadHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    }];
    
    [qyParm_defaultView qyFunc_voiceCardDefaultViewWithGoHandler:^{
        kStrongObj(self);
        
        self.tabBarController.selectedIndex = 1;
    }];
   
 
    
    QYCLA_VoiceCardFunctionView *qyParm_functionView = [[QYCLA_VoiceCardFunctionView alloc] init];
    qyParm_functionView.delegate = self;
    [self.view addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;
    

    self.qyParm_functionView.hidden = YES;
 
   
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MAXLISTCOUNT);



    
    
    if ([self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_FEMALE]) {
        parameters[kHMD("search_gender")] = kFemale;


    } else if ([self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_MALE]) {
        parameters[kHMD("search_gender")] = kMale;


    } else {
        parameters[kHMD("search_gender")] = kHMD("all");



    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/voice/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        [self.dataSourceArray removeAllObjects];
        
        if (list.count > 0) {
          
            self.qyParm_functionView.hidden = NO;
           
            self.qyParm_defaultView.hidden = YES;
        } else {
            self.qyParm_curruntModel = nil;
        
            self.qyParm_functionView.hidden = YES;
            self.qyParm_defaultView.hidden = NO;
        }
        
        if (list.count < qyParm_MAXLISTCOUNT) {
            self.page = 1;
            
            if (list.count == 0) {
                
                return ;
            }
        } else {
           self.page++;
        }
        

        for (NSDictionary *dic in list) {
            
            QYCLA_VoiceCardModel *model = [QYCLA_VoiceCardModel qyFunc_modelWithJson:dic];
            [self.dataSourceArray addObject:model];
            
        }
        
        [self.cardView reloadData];
        
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        [self qyFunc_code10059TipsWithResponseObject:responseObject];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        [self.dataSourceArray removeAllObjects];
        [self.cardView reloadData];
        if (self.dataSourceArray.count > 0) {
          
            self.qyParm_functionView.hidden = NO;
           
            self.qyParm_defaultView.hidden = YES;
        } else {
            self.qyParm_curruntModel = nil;
        
            self.qyParm_functionView.hidden = YES;
            self.qyParm_defaultView.hidden = NO;
        }
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}




- (NSInteger)numberOfCountInCardView:(QYCLA_GXCardView *)cardView {
    return self.dataSourceArray.count;
}

- (GXCardViewCell *)qyFunc_cardView:(QYCLA_GXCardView *)cardView cellForRowAtIndex:(NSInteger)index {
    
    QYCLA_VoiceCardCell *cell = [cardView dequeueReusableCellWithIdentifier:reuseId];
    cell.delegate = self;
    cell.alpha = 0.8;
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[index]];
    
    return cell;
}



- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didRemoveLastCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index {
    
    [self qyFunc_getData];
    
}



- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didRemoveCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index direction:(GXCardCellSwipeDirection)direction qyParm_isGesture:(BOOL)qyParm_isGesture {
    kLog(@"didRemoveCell forRowAtIndex = %ld, direction = %ld", index, direction);
    
    
   
    
    QYCLA_VoiceCardCell *dcell = (QYCLA_VoiceCardCell*)cell;
    
    [dcell qyFunc_stopVoice];
    
    if (direction == GXCardCellSwipeDirectionLeft) {
        [self qyFunc_donotLikeVoice];
    } else if (direction == GXCardCellSwipeDirectionRight){
        [self qyFunc_likeVoice];
    }
    
    if (self.dataSourceArray.count > 0) {
          
        self.qyParm_functionView.hidden = NO;
       
        self.qyParm_defaultView.hidden = YES;
    } else {
       
        self.qyParm_functionView.hidden = YES;
        self.qyParm_defaultView.hidden = NO;
    }
    
}

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didDisplayCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index {
    
    QYCLA_VoiceCardCell *dcell = (QYCLA_VoiceCardCell*)cell;
    
    self.qyParm_displayCell = dcell;
    
    dcell.alpha = 1;

    self.qyParm_curruntModel = self.dataSourceArray[index];

    [self.qyParm_functionView qyFunc_setButtonEnable:YES];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];

    [self qyFunc_voiceStatus];
    
    
    kLog(@"didDisplayCell forRowAtIndex = %ld", index);
}

- (void)qyFunc_cardView:(QYCLA_GXCardView *)cardView didMoveCell:(GXCardViewCell *)cell forMovePoint:(CGPoint)point direction:(GXCardCellSwipeDirection)direction  {
    

    
    
}


- (void)qyFunc_didTouchAvatarWithCell:(GXCardViewCell *)cell {
    
    if (!self.qyParm_curruntModel.user_id.isNotBlank) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: self.qyParm_curruntModel.user_id];

}




- (void)qyFunc_publish {
    

    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneReleaseNews2]) {
        return;
    }
    
    QYCLA_VoiceCardPublishController *publish = [[QYCLA_VoiceCardPublishController alloc] init];
    [self.navigationController pushViewController:publish animated:YES];
}

- (void)qyFunc_sort {
   
    
    QYCLA_CZHPopView *popView = [QYCLA_CZHPopView czh_popUpWithPoint:CGPointMake( kScaleWidth(280), kNavigationBarHeight + 10)];
    
    
    [popView czh_addItemWithImageName:@"" title:qyParm_SORT_ONLY_FEMALE titleColor:[self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_FEMALE] ? kTitleColor222 : kTitleColor999 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {




        
        if (![self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_FEMALE]) {
            self.qyParm_currentSort = qyParm_SORT_ONLY_FEMALE;
            [self qyFunc_getData];
        }
        
    }];
    
    [popView czh_addItemWithImageName:@"" title:qyParm_SORT_ONLY_MALE titleColor:[self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_MALE] ? kTitleColor222 : kTitleColor999 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {




        if (![self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_MALE]) {
            self.qyParm_currentSort = qyParm_SORT_ONLY_MALE;
            [self qyFunc_getData];
        }
        
    }];
    
    [popView czh_addItemWithImageName:@"" title:qyParm_SORT_ONLY_ALL titleColor:[self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_ALL] ? kTitleColor222 : kTitleColor999 qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {




        
        if (![self.qyParm_currentSort isEqualToString:qyParm_SORT_ONLY_ALL]) {
            self.qyParm_currentSort = qyParm_SORT_ONLY_ALL;
            [self qyFunc_getData];
        }
    }];
    
    [popView qyFunc_showView];
}


- (void)qyFunc_voiceStatus {
    
    [self.qyParm_displayCell qyFunc_voiceStatus];

}





- (void)qyFunc_didTouchLikeWithFunctionView:(QYCLA_VoiceCardFunctionView *)qyParm_functionView {
    
    if (!self.qyParm_curruntModel.user_id.isNotBlank) {
        return;
    }
    
    [self.cardView removeTopCardViewFromSwipe:GXCardCellSwipeDirectionRight];
}

-(void)qyFunc_didTouchDonotLikeWithFunctionView:(QYCLA_VoiceCardFunctionView *)qyParm_functionView {
    
    if (!self.qyParm_curruntModel.user_id.isNotBlank) {
        return;
    }
    
    [self.cardView removeTopCardViewFromSwipe:GXCardCellSwipeDirectionLeft];
}

- (void)qyFunc_didTouchChatWithFunctionView:(QYCLA_VoiceCardFunctionView *)qyParm_functionView {
    
    if (!self.qyParm_curruntModel.user_id.isNotBlank) {
        return;
    }
    
    [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.qyParm_curruntModel.user_id];

    
}


- (void)qyFunc_likeVoice {
    
    
    
    if (!self.qyParm_curruntModel.user_id.isNotBlank) {
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = self.qyParm_curruntModel.short_posts_id;


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/voice/like") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        kWeakObj(self);

        [self.parse parseWithNamed:kHMD("card_like") inBundle:[QYCLA_Image bundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {

               kStrongObj(self);
               if (videoItem != nil) {
                   self.player.hidden = NO;
                   self.player.videoItem = videoItem;
                   [self.player startAnimation];
               }
       }  failureBlock:^(NSError * _Nonnull error) {
           kLog(@"--%@", error);
       }];
          
        
        if ([self.qyParm_curruntModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            return ;
        }
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSString *say_hi_content = [data valueForKey:kHMD("say_hi_content")];

        
  
        NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
        dataDic[@"content"] = say_hi_content;


        dataDic[@"msgType"] = kHMD("say_hi");



        
        
        NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
        qyParm_toUser[@"user_avatar"] = self.qyParm_curruntModel.user_avatar;


        qyParm_toUser[@"user_id"] = self.qyParm_curruntModel.user_id;



        qyParm_toUser[@"user_nickname"] = self.qyParm_curruntModel.user_nickname;


        
        [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:dataDic qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
            
           
            
        } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
            
            [Toast showTipsViewWithString:@"招呼已发送"];
            
           [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:parameters];
 
        } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
            
           
        }];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
        
        
        [self qyFunc_code10059TipsWithResponseObject:responseObject];
        
      
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        if (self.dataSourceArray.count > 0) {
              
            self.qyParm_functionView.hidden = NO;
           
            self.qyParm_defaultView.hidden = YES;
        } else {
            self.qyParm_curruntModel = nil;
        
            self.qyParm_functionView.hidden = YES;
            self.qyParm_defaultView.hidden = NO;
        }
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    
    [player stopAnimation];
    
    self.player.hidden = YES;
  
}

- (void)qyFunc_donotLikeVoice {
    
    
    
    if (!self.qyParm_curruntModel.user_id.isNotBlank) {
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = self.qyParm_curruntModel.short_posts_id;


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/voice/dislike") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
        
        [self qyFunc_code10059TipsWithResponseObject:responseObject];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        if (self.dataSourceArray.count > 0) {
              
            self.qyParm_functionView.hidden = NO;
           
            self.qyParm_defaultView.hidden = YES;
        } else {
            self.qyParm_curruntModel = nil;
        
            self.qyParm_functionView.hidden = YES;
            self.qyParm_defaultView.hidden = NO;
        }
        
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
}

- (void)qyFunc_code10059TipsWithResponseObject:(NSDictionary *)responseObject {
    
    [[QYCLA_CZHAudioPlayer shareInstance] czh_stopCurrentAudio];
    
    [self.dataSourceArray removeAllObjects];
    [self.cardView reloadData];
    self.qyParm_curruntModel = nil;
    
    self.qyParm_functionView.hidden = YES;
    self.qyParm_defaultView.hidden = NO;
      
    NSInteger code = [[responseObject valueForKey:@"c"] integerValue];




      
    NSString *message = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"m"]];
      
    if (code != 10059) {
        return ;
    }
          
             
    AppDelegate *delagete = (AppDelegate *)[UIApplication sharedApplication].delegate;
        
  

    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:message leftTitle:@"取消" rightRititle:@"去录制" rightAction:^{
        [self qyFunc_publish];
    }];
    
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
     CGFloat templeY = kStatusBarHeight;
       
   if (!kIsiPhoneX && kStatusBarHeight > 20) {
       templeY = kStatusBarHeight - 20;
       
   }
    
    CGFloat leftbtnX = 15;
    CGFloat leftbtnY = templeY;
    CGFloat leftbtnW = kScaleWidth(50);
    CGFloat leftbtnH = kNoStatusNavigationBarHeight;
    self.qyParm_backButton.frame = CGRectMake(leftbtnX, leftbtnY, leftbtnW, leftbtnH);
    
    
    CGFloat leftLabelX = CGRectGetMaxX(self.qyParm_backButton.frame) + 15;
    CGFloat leftLabelY = templeY;
    CGFloat leftLabelW = kScaleWidth(100);
    CGFloat leftLabelH = kNoStatusNavigationBarHeight;
    self.qyParm_leftLabel.frame = CGRectMake(leftLabelX, leftLabelY, leftLabelW, leftLabelH);
    
    
    CGFloat sortButtonH = 30;
    CGFloat sortButtonY = templeY + (kNoStatusNavigationBarHeight - sortButtonH) * 0.5;
    CGFloat sortButtonW = 30;
    CGFloat sortButtonX = self.view.width - sortButtonW - 16;
    self.qyParm_sortButton.frame = CGRectMake(sortButtonX, sortButtonY, sortButtonW, sortButtonH);
    [self.qyParm_sortButton qyFunc_cornerAllCornersWithCornerRadius:sortButtonH * 0.5];
    
    CGFloat publishViewH = sortButtonH;

    CGFloat avatarImageViewW = 25;
    CGFloat avatarImageViewH = 25;
    CGFloat avatarImageViewX = 2.5;
    CGFloat avatarImageViewY = (publishViewH - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat publishLabelX = self.qyParm_avatarImageView.right + 4.5;
    CGFloat publishLabelY = 0;
    CGFloat publishLabelW = [self.qyParm_publishLabel.text qyFunc_sizeWithFont:self.qyParm_publishLabel.font].width;
    CGFloat publishLabelH = publishViewH - publishLabelY * 2;
    self.qyParm_publishLabel.frame = CGRectMake(publishLabelX, publishLabelY, publishLabelW, publishLabelH);
    
    
    CGFloat publishViewW = self.qyParm_publishLabel.right + 9;
    CGFloat publishViewX = self.qyParm_sortButton.left - publishViewW - 10;
    self.qyParm_publishView.frame = CGRectMake(publishViewX, sortButtonY, publishViewW, publishViewH);
    [self.qyParm_publishView qyFunc_cornerAllCornersWithCornerRadius:publishViewH * 0.5];
    
    self.qyParm_wholeBackgroud.frame = self.view.bounds;
    

    CGFloat margin = kScaleWidth(20);
    CGFloat functionViewH = kScaleWidth(44);
    

    
    CGFloat cardViewH = kScaleWidth(450) + ITEM_SPACE;
    CGFloat cardViewW = kScaleWidth(321);
    CGFloat cardViewX = (self.view.width - cardViewW) * 0.5;
    CGFloat cardViewY = (self.view.height - cardViewH - margin) * 0.5;
    self.cardView.frame = CGRectMake(cardViewX, cardViewY, cardViewW, cardViewH);
    
    
    CGFloat defaultViewX = cardViewX;
    CGFloat defaultViewY = cardViewY + ITEM_SPACE;
    CGFloat defaultViewW = cardViewW;
    CGFloat defaultViewH = kScaleWidth(450);
    self.qyParm_defaultView.frame = CGRectMake(defaultViewX, defaultViewY, defaultViewW, defaultViewH);
    

    
    
    CGFloat functionViewX = 0;
    CGFloat functionViewY = self.cardView.bottom + margin;
    CGFloat functionViewW = self.view.width - functionViewX * 2;
    self.qyParm_functionView.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    
    
   
    CGFloat waveViewX = 0;
    CGFloat waveViewY = functionViewY;
    CGFloat waveViewW = self.view.width - waveViewX * 2;
    CGFloat waveViewH = self.view.height - waveViewY;
    self.qyParm_waveView.frame = CGRectMake(waveViewX, waveViewY, waveViewW, waveViewH);
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (CAEmitterLayer *)qyParm_emitterLayer
{
    if (!_qyParm_emitterLayer) {
        CAEmitterLayer *qyParm_emitterLayer = [CAEmitterLayer layer];
        qyParm_emitterLayer.emitterPosition = CGPointMake(-300,0);
        qyParm_emitterLayer.emitterSize = CGSizeMake(4000, 0);
        qyParm_emitterLayer.emitterMode = kCAEmitterLayerCuboid;
        qyParm_emitterLayer.emitterShape = kCAEmitterLayerLine;
        qyParm_emitterLayer.renderMode = kCAEmitterLayerAdditive;
        NSMutableArray *array = [NSMutableArray array];
        for (int i = 0; i<3; i++) {
            CAEmitterCell *stepCell = [CAEmitterCell emitterCell];
            stepCell.birthRate = 5;
            stepCell.velocity = 500;
            stepCell.velocityRange = 300;
            stepCell.yAcceleration = 0;
            stepCell.scale = 0.5;
            stepCell.scaleSpeed = 0.1;
            
            stepCell.lifetime = 1.8;
        
            stepCell.alphaSpeed = -0.5;
            stepCell.alphaRange = 0.5;

            stepCell.emissionLongitude = 0.75 *M_PI;
            
            UIImage *image = [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:kHMD("emitter_meteor_%d.png"), arc4random_uniform(3)+1]];


            stepCell.contents = (id)[image CGImage];
        
            


            [array addObject:stepCell];
        }
        qyParm_emitterLayer.emitterDepth = 10;
        qyParm_emitterLayer.shadowOpacity = 0;
        qyParm_emitterLayer.shadowRadius = 0;
        qyParm_emitterLayer.emitterCells = array;
        [self.view.layer addSublayer:qyParm_emitterLayer];
        [_qyParm_emitterLayer insertSublayer:qyParm_emitterLayer above:self.qyParm_wholeBackgroud.layer];
        _qyParm_emitterLayer = qyParm_emitterLayer;
    }
    return _qyParm_emitterLayer;
}

- (SVGAParser *)parse {
    if (!_parse) {
        _parse = [[SVGAParser alloc]init];
    }
    return _parse;
}

- (SVGAPlayer *)player {
    if (!_player) {
        
        CGFloat playerW = kScaleWidth(128);
        CGFloat playerH = kScaleWidth(128);
        CGFloat playerX = (self.view.width - playerW) * 0.5;
        CGFloat playerY = kNavigationBarHeight + kScaleWidth(116);
        CGRect playerF = CGRectMake(playerX, playerY, playerW, playerH);
        
        _player = [[SVGAPlayer alloc]initWithFrame:playerF];
        _player.delegate = self;
        _player.hidden = YES;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self.view addSubview:_player];
    }
    return _player;
}

@end
