
#import "QYCLA_VoiceRoomAddController.h"
#import "QYCLA_SetRoomController.h"
#import "QYCLA_VoiceRoomAddView.h"
#import "QYCLA_UserRelationBaseCell.h"
#import "QYCLA_RoomBackgroundImageview.h"
@interface QYCLA_VoiceRoomAddController ()<YZEVoiceRoomAddViewDelegate>
@property (nonatomic, weak) QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView;
@property (nonatomic, weak) QYCLA_VoiceRoomAddView *qyParm_addView;

@end

@implementation QYCLA_VoiceRoomAddController

- (NSString *)qyFunc_addLocationType {
    return @"";
}

- (void)viewDidLoad {
 
    
    self.qyParm_doNotneedShowDefaultPage = YES;
    self.qyParm_doNotNeedRequestFirstTime = YES;
    
    [self qyFunc_addBackground];
    
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    
    [self eiliao_setUpNavigationBar];
    [self qyFunc_addNotification];
    
    
    self.qyParm_backgroundImageView.frame = self.view.bounds;
    
    CGFloat templeY = kNavigationBarHeight;
    
    if (!kIsiPhoneX && kStatusBarHeight > 20) {
        templeY = kNavigationBarHeight - 20;
    }
    CGFloat addViewX = self.view.left;
    CGFloat addViewY = templeY;
    CGFloat addViewW = self.view.width;
    CGFloat addViewH = kScaleWidth(50);
    self.qyParm_addView.frame = CGRectMake(addViewX, addViewY, addViewW, addViewH);
    
    CGFloat tableViewX = self.view.left;
    CGFloat tableViewY = self.qyParm_addView.bottom;
    CGFloat tableViewW = self.view.width;
    CGFloat tableViewH = self.view.height - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
}

- (void)qyFunc_addNotification {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_update) name:qyParm_MCORoomInfoNotification object:nil];
}

- (void)qyFunc_addBackground {
    
    
    QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView = [[QYCLA_RoomBackgroundImageview alloc] init];
    qyParm_backgroundImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    [self qyFunc_setBackgroundImage];
}


- (void)eiliao_setUpNavigationBar {
    
    self.gk_navTitle = @"房间信息";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        UIBarButtonItem *cancelItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_roomSet) titleColor:kColor(0xFFFFFF) titleFont:kGlobelRegularFont(14) title:@"房间设置"];
        self.gk_navRightBarButtonItem = cancelItem;
    }
}


- (void)qyFunc_setUpView {

    QYCLA_VoiceRoomAddView *qyParm_addView = [[QYCLA_VoiceRoomAddView alloc] init];
    qyParm_addView.delegate = self;
    [self.view addSubview:qyParm_addView];
    self.qyParm_addView = qyParm_addView;
    
    [super qyFunc_setUpView];
    
  
}



- (void)qyFunc_roomSet {
    
    QYCLA_SetRoomController *setRoom = [[QYCLA_SetRoomController alloc] init];
    setRoom.qyParm_baseModel = self.qyParm_baseModel;
    [self.navigationController pushViewController:setRoom animated:YES];
    
}

- (void)qyFunc_didTouchToPopWithAddView:(QYCLA_VoiceRoomAddView *)qyParm_addView {
    
    [self.navigationController popViewControllerAnimated:YES];

    
}

- (void)qyFunc_addViewTextDidChangeWithString:(NSString *)string {
    
    kLog(@"----搜索=%@", string);
    [self qyFunc_searchWithString:string];
}

- (void)qyFunc_searchWithString:(NSString *)string {
    
    [self qyFunc_getDatawithString:string];
}


- (void)qyFunc_getDatawithString:(NSString *)string {
    
    if (!([string stringByReplacingOccurrencesOfString:@" " withString:@""].isNotBlank)) {




        return;
    }
    
    self.parameters[kHMD("location")] = [self qyFunc_addLocationType];

    self.parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    self.parameters[kHMD("search_key")] = string;

    
    [super qyFunc_getData];
}




- (void)didMoveToParentViewController:(UIViewController *)parent {
    
    if (parent == nil) {
        if (self.qyParm_haveOperated == YES) {
            
        }
    }
}


- (void)qyFunc_update {
    
    [self qyFunc_setBackgroundImage];
    
}

- (void)qyFunc_setBackgroundImage {
    [self.qyParm_backgroundImageView qyFunc_setBgImageWithUrl:self.qyParm_baseModel.room_background_img];

}




- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}



@end
