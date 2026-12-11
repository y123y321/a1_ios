
#define COLUMN_COUNT 4

#import "QYCLA_VoiceRoomMoreView.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_SetRoomController.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import <ShareSDKExtension/ShareSDK+Extension.h>
#import "QYCLA_ShareManager.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWMainPartyCell.h"
#import "QYCLA_SVGPas.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_YZEUIKit.h"


@interface YZERoomMoreModel : NSObject
@property (nonatomic, assign) SSDKPlatformType qyParm_platform;
@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) void (^qyParm_selectHandler)(void);
@end

@implementation YZERoomMoreModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title imageName:(NSString *)imageName qyParm_selectHandler:(void (^)(void))qyParm_selectHandler {
    
    YZERoomMoreModel *model = [[YZERoomMoreModel alloc] init];
    model.imageName = imageName;
    model.title = title;
    model.qyParm_selectHandler = qyParm_selectHandler;
    model.qyParm_platform = SSDKPlatformTypeAny;
    
    return model;
}

@end

@interface YZERoomMoreCell : UICollectionViewCell
@property(nonatomic, assign) BOOL isNewGame;

@property (nonatomic, weak) UIImageView *qyParm_iconImage;
@property (nonatomic, weak) UILabel *titleLabel;
@end

@implementation YZERoomMoreCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *qyParm_iconImage = [[UIImageView alloc] init];
        [self.contentView addSubview:qyParm_iconImage];
        self.qyParm_iconImage = qyParm_iconImage;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(10);
        titleLabel.textColor = kTitleColor666;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZERoomMoreModel *)model {
    
    self.qyParm_iconImage.image = [QYCLA_Image qyFunc_imageNamed:model.imageName];
    
    self.titleLabel.text = model.title;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat iconImageH = kScaleWidth(60);
    if (self.isNewGame) {
        iconImageH = kScaleWidth(42);
    }
    CGFloat titleLabelH = kScaleWidth(12);
    
    CGFloat margin = kScaleWidth(9);
    
    
    
    CGFloat iconImageY = (self.height - iconImageH - titleLabelH - margin) * 0.5;
    CGFloat iconImageW = iconImageH;
    CGFloat iconImageX = (self.width - iconImageW) * 0.5;
    self.qyParm_iconImage.frame = CGRectMake(iconImageX, iconImageY, iconImageW, iconImageH);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.qyParm_iconImage.bottom + margin;
    CGFloat titleLabelW = self.width;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
}

@end



@interface QYCLA_VoiceRoomMoreView ()<UIGestureRecognizerDelegate, UICollectionViewDataSource, UICollectionViewDelegate,UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, weak) UIView *bgView;

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *qyParm_modelArray;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@property(nonatomic, assign) BOOL isNewGame;


@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, assign) BOOL isRight;
@end
static NSString *const reuseId = @"YZERoomMoreCell";
@implementation QYCLA_VoiceRoomMoreView




- (instancetype)initWithFrame3:(CGRect)frame qyParm_baseModel:(nonnull QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    
    if (self = [super initWithFrame:frame]) {
      
        self.qyParm_baseModel = qyParm_baseModel;
        self.qyParm_modelArray = [self backArr3];
        [self qyFunc_setUpView];
        [self qyFunc_addGesture];
        [self qyFunc_showView];
    }
    return self;
}


- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(nonnull QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    
    if (self = [super initWithFrame:frame]) {
      
        self.qyParm_baseModel = qyParm_baseModel;
        
        if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            self.qyParm_modelArray = [self backArr1];
            [self qyFunc_setUpView];
            [self qyFunc_addGesture];
            [self qyFunc_showView];
        }else{
            UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView2)];
            tap.delegate = self;
            [self addGestureRecognizer:tap];
            
            UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc]initWithTarget:self action:@selector(panView:)];
            pan.delegate = self;
            [self addGestureRecognizer:pan];
            
            self.isRight = true;
            self.isNewGame = true;
            [self qyFunc_setUpView2];
            [UIView animateWithDuration:0.3 animations:^{
                self.bgView.mj_x = kScaleWidth(83);
            }];

        }
    }
    return self;
}


- (void)qyFunc_hideView2 {
    [UIView animateWithDuration:0.3 animations:^{
        self.bgView.mj_x = self.width;
    }completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];

}

- (void)qyFunc_addGesture {
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([gestureRecognizer isKindOfClass:[UIPanGestureRecognizer class]]) {
        if ([touch.view isDescendantOfView:self.bgView]) {
            return true;
        }
        return false;
    }
    if ([touch.view isDescendantOfView:self.bgView]) {
        
        return NO;
    }
    return YES;
}



- (void)panView:(UIPanGestureRecognizer *)panGesture {
    CGPoint point = [panGesture translationInView:self.bgView];
    CGFloat x = point.x;
    CGFloat outx = x+self.bgView.mj_x;
    
    if (outx < kScaleWidth(83)) {
        return;
    }
    
    
    [self.bgView setMj_x:outx];
    [panGesture setTranslation:CGPointZero inView:panGesture.view];
    
    if (panGesture.state == UIGestureRecognizerStateEnded) {
        CGFloat w = kScaleWidth(292/3);
        if (outx > w+kScaleWidth(83)) {
            [self qyFunc_hideView2];
        }else{
            [UIView animateWithDuration:0.2 animations:^{
                [self.bgView setMj_x:kScaleWidth(83)];
            }];
        }
    }
}


- (void)qyFunc_setUpView2 {
    UIView *bgView = [UIView new];
    bgView.backgroundColor = [kTitleColor222 colorWithAlphaComponent:0.85];
    bgView.frame = CGRectMake(self.width, 0, kScaleWidth(292), kHeight);
    [self addSubview:bgView];
    self.bgView = bgView;
    
    self.qyParm_modelArray = [self backArr4];

    
    CGFloat itemWidth = kScaleWidth(70);
    CGFloat qyParm_itemHeight = kScaleWidth(88);
    CGFloat qyParm_lineSpace = kScaleWidth(1);
    CGFloat insetHeight = kScaleWidth(5);
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(itemWidth, qyParm_itemHeight);
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    
    NSInteger row = (self.qyParm_modelArray.count + COLUMN_COUNT - 1) / COLUMN_COUNT;
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewW = kScaleWidth(292);
    CGFloat collectionViewH = row * (qyParm_itemHeight + qyParm_lineSpace) - 1 + insetHeight * 2;
    CGFloat collectionViewY = kStatusBarHeight;
    CGRect collectionViewF = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:collectionViewF collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[YZERoomMoreCell class] forCellWithReuseIdentifier:reuseId];
    self.collectionView = collectionView;
    

    [bgView addSubview:collectionView];
    
    
    
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelSemiboldFont(14)];
    lab1.text = @"更多房间";
    [bgView addSubview:lab1];
    lab1.whc_LeftSpace(kScaleWidth(12)).whc_TopSpaceToView(kScaleWidth(6), collectionView);
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.bounces = false;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.showsVerticalScrollIndicator = false;
    [tableView registerClass:[QYCLA_WQWRoomMorePartyCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];
    tableView.backgroundColor = [UIColor clearColor];
    self.tableView = tableView;
    [bgView addSubview:tableView];
    tableView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(5, lab1);
    [self getData];
}


- (void)getData {
    [QYCLA_CommonRequestManager qyFunc_roomGetRandomRoomWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr1 = [responseObject objectForKey:@"list"];

        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryModel class] json:[arr1 yy_modelToJSONString]];
        self.dataSourceArray = arr.mutableCopy;
        [self.tableView reloadData];
    }];
}





- (void)qyFunc_setUpView {
    
    CGFloat itemWidth = kScaleWidth(75);
    CGFloat qyParm_itemHeight = kScaleWidth(88);
    CGFloat qyParm_lineSpace = kScaleWidth(1);
    CGFloat insetHeight = kScaleWidth(5);
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(itemWidth, qyParm_itemHeight);
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = qyParm_lineSpace;
    
    NSInteger row = (self.qyParm_modelArray.count + COLUMN_COUNT - 1) / COLUMN_COUNT;
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewW = self.width;
    CGFloat collectionViewH = row * (qyParm_itemHeight + qyParm_lineSpace) - 1 + insetHeight * 2 + kSafeAreaBottomHeight;
    CGFloat collectionViewY = self.height;
    CGRect collectionViewF = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:collectionViewF collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[YZERoomMoreCell class] forCellWithReuseIdentifier:reuseId];
    self.collectionView = collectionView;
    
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(22), 0, kScaleWidth(22));

    UIView *view = [UIView new];
    self.bgView = view;
    view.frame = collectionViewF;
    [self addSubview:view];
    
    UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kWhiteColor;
        corner.radius = QQRadiusMake(12, 12, 0, 0);
    } size:CGSizeMake(kWidth, 12+collectionViewH)]];
    [view addSubview:img];
    [img whc_AutoSize:0 top:-10 right:0 bottom:0];
    
    [view addSubview:collectionView];
    [collectionView whc_AutoSize:0 top:0 right:0 bottom:0];

}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_modelArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZERoomMoreCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.qyParm_modelArray[indexPath.row]];
    cell.isNewGame = self.isNewGame;
    if (self.isRight) {
        [cell.titleLabel setTextColor:kWhiteColor];
    }
    return cell;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZERoomMoreModel *model = self.qyParm_modelArray[indexPath.row];
    
    if (model.qyParm_platform != SSDKPlatformTypeAny) {
        kWeakObj(self);
        __block NSString *room_id = self.qyParm_baseModel.room_id;
        [QYCLA_ShareManager qyFunc_shareToThirdWithModel:self.qyParm_baseModel.share qyParm_platform:model.qyParm_platform qySucHandler:^(SSDKPlatformType qyParm_platform) {
            kStrongObj(self);
                NSString *type;
               if (qyParm_platform == SSDKPlatformTypeWechat) {
                   type = kHMD("Wechat");
               } else if (qyParm_platform == SSDKPlatformSubTypeWechatTimeline) {
                   type = kHMD("Wechat_p");
               } else if (qyParm_platform == SSDKPlatformTypeQQ) {
                   type = @"QQ";

               } else if (qyParm_platform == SSDKPlatformTypeSinaWeibo) {
                   type = kHMD("sina");
               }
            if (type.isNotBlank && type != nil) {
                NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                 parameters[@"category"] = kHMD("room");

                 parameters[kHMD("method")] = type;

                 parameters[@"room_id"] = room_id;

                 [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/shareSuccess") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                 } qyFiaHandler:^(NSError * _Nonnull error) {
                 }];
            }
        }];
        
    } else {
        if (model.qyParm_selectHandler) {
            model.qyParm_selectHandler();
        }
    }
    if (self.isRight) {
        [self qyFunc_hideView2];
    }else{
        [self qyFunc_hideView];
    }
}


- (void)qyFunc_showView {
   
    [UIView animateWithDuration:0.3 animations:^{
        
        self.bgView.bottom = self.height;
        
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.bgView.top = self.height;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}


- (NSArray *)qyParm_modelArray {
    
    if (!_qyParm_modelArray) {
        _qyParm_modelArray = @[];
        _dataSourceArray = @[].mutableCopy;
    }
    return _qyParm_modelArray;
}


- (NSArray *)backArr3 {
    NSMutableArray *temple = [NSMutableArray array];
    YZERoomMoreModel *app = [YZERoomMoreModel qyFunc_modelWithTitle:@"APP好友" imageName:@"share_platform_self" qyParm_selectHandler:^{
        [QYCLA_MGJRouter openURL:qyParm_MCORoomShareToAppRouter];
    }];
    
    [temple addObject:app];
    
    [self addThreeShare:temple];
    return temple;;
}

- (void)addThreeShare:(NSMutableArray *)temple {


}


- (NSArray *)backArr4 {
    kWeakObj(self);
    
    NSMutableArray *temple = [NSMutableArray array];

    
    YZERoomMoreModel *exit = [YZERoomMoreModel qyFunc_modelWithTitle:@"退出房间" imageName:@"room_mw_exit" qyParm_selectHandler:^{
        
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认退出吗？" leftTitle:@"取消"  rightRititle:@"退出" rightAction:^{
            [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
        }];

    }];
    YZERoomMoreModel *exit2 = [YZERoomMoreModel qyFunc_modelWithTitle:@"收起房间" imageName:@"room_mw_sq" qyParm_selectHandler:^{
        [QYCLA_MGJRouter openURL:qyParm_MCORoomShrinkRouter];
    }];


    YZERoomMoreModel *report = [YZERoomMoreModel qyFunc_modelWithTitle:@"举报房间" imageName:@"room_mw_rp" qyParm_selectHandler:^{
       
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"user_id"] = @"";


        [QYCLA_MGJRouter openURL:qyParm_MCORoomPushToReportRouter withUserInfo:[userInfo copy] completion:^(id result) {
            kLog(@"---%@", result);
        }];
    }];
    YZERoomMoreModel *exit23 = [YZERoomMoreModel qyFunc_modelWithTitle:@"邀请好友" imageName:@"room_mw_yq" qyParm_selectHandler:^{
        [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewMore1")];

    }];

    [temple addObject:exit];
    [temple addObject:exit2];
    [temple addObject:report];
    [temple addObject:exit23];
    
    if (self.qyParm_baseModel.roleType == YZEUserRoleSuperAdmin) {
        YZERoomMoreModel *blockade2 = [YZERoomMoreModel qyFunc_modelWithTitle:@"挂播提示" imageName:@"room_mw_gb" qyParm_selectHandler:^{
            kStrongObj(self);
            if (self.qyParm_baseModel.room_seat.count > 0) {
                [self qyFunc_guaboRoom:self.qyParm_baseModel.room_seat[0].user_id];
            }
        }];
        [temple addObject:blockade2];

        YZERoomMoreModel *blockade = [YZERoomMoreModel qyFunc_modelWithTitle:@"封锁房间" imageName:@"room_mw_fb" qyParm_selectHandler:^{
            kStrongObj(self);
            
            [self qyFunc_blackadeRoom];
                
        }];
        
        [temple addObject:blockade];

        
        YZERoomMoreModel *blockade23 = [YZERoomMoreModel qyFunc_modelWithTitle:@"违规提示" imageName:@"room_mw_wg" qyParm_selectHandler:^{
            kStrongObj(self);
            [self qyFunc_blackadeRoom2];
        }];
        
        [temple addObject:blockade23];

    }

    return temple;
}

- (NSArray *)backArr1 {
    kWeakObj(self);
    
    NSMutableArray *temple = [NSMutableArray array];
    YZERoomMoreModel *app = [YZERoomMoreModel qyFunc_modelWithTitle:@"APP好友" imageName:@"share_platform_self" qyParm_selectHandler:^{
        [QYCLA_MGJRouter openURL:qyParm_MCORoomShareToAppRouter];
    }];
    
    [temple addObject:app];

    [self addThreeShare:temple];
    
    
    
    YZERoomMoreModel *report = [YZERoomMoreModel qyFunc_modelWithTitle:@"举报房间" imageName:@"room_more_report" qyParm_selectHandler:^{
       
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"user_id"] = @"";




        [QYCLA_MGJRouter openURL:qyParm_MCORoomPushToReportRouter withUserInfo:[userInfo copy] completion:^(id result) {
            kLog(@"---%@", result);
        }];
    }];
    
           
    YZERoomMoreModel *exit = [YZERoomMoreModel qyFunc_modelWithTitle:@"退出房间" imageName:@"room_more_exit" qyParm_selectHandler:^{
        
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认退出吗？" leftTitle:@"取消"  rightRititle:@"退出" rightAction:^{
            [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
        }];

    }];

    if (self.qyParm_baseModel.is_MyLive) {
        YZERoomMoreModel *liveend = [YZERoomMoreModel qyFunc_modelWithTitle:@"结束直播" imageName:@"room_more_exit" qyParm_selectHandler:^{
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确定要结束直播吗？" leftTitle:@"取消"  rightRititle:@"结束" rightAction:^{
                [QYCLA_MGJRouter openURL:qyParm_MCORoomLiveEnd];
            }];
        }];
        [temple addObject:liveend];
    }else{
        report.title = @"举报直播间";
        exit.title = @"退出直播间";
        [temple addObject:report];
        [temple addObject:exit];
    }
    if (self.qyParm_baseModel.roleType == YZEUserRoleSuperAdmin) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            YZERoomMoreModel *blockade2 = [YZERoomMoreModel qyFunc_modelWithTitle:@"挂播提示" imageName:@"room_more_guabo" qyParm_selectHandler:^{
                kStrongObj(self);
                [self qyFunc_guaboRoom:self.qyParm_baseModel.room_owner_info.user_id];
            }];
            [temple addObject:blockade2];
            
            YZERoomMoreModel *blockade23 = [YZERoomMoreModel qyFunc_modelWithTitle:@"违规提示" imageName:@"room_more_weigui" qyParm_selectHandler:^{
                kStrongObj(self);
                [self qyFunc_blackadeRoom2];
            }];
            [temple addObject:blockade23];

        }
    }

 
    if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        
        
    }
    return temple;
}


- (void)qyFunc_blackadeRoom {
    
    [QYCLA_YZEGlobalTool qyFunc_showTextTitle:@"请输入封锁房间理由" content:@"" rightRititle:@"封锁" rightAction:^(NSString * _Nonnull str) {
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;

        parameters[kHMD("remark")] = str.isNotBlank?str:@"未填写";
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setForbidden") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }];
}

- (void)qyFunc_blackadeRoom2 {
    [QYCLA_YZEGlobalTool qyFunc_showTextTitle:@"违规提示" content:@"" rightRititle:@"确定" rightAction:^(NSString * _Nonnull str) {
        NSString *mark = str.isNotBlank? str: @"违规";
        NSDictionary *parm = @{@"room_id":self.qyParm_baseModel.room_id,@"remark":mark,@"admin_user_id":[QYCLA_UserDefaults qyFunc_getUserModel].user_id};
        
        [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/room/warnInform" pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[NSMutableDictionary dictionaryWithDictionary:@{@"data":@{@"room_id":self.qyParm_baseModel.room_id,@"content":mark},@"type":@"violation_prompt"}] groupId:self.qyParm_baseModel.room_id];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];


    }];
}

- (void)qyFunc_guaboRoom:(NSString *)user_id {
    if ([user_id isEqualToString:@"0"]) {

        [Toast showTipsViewWithString:@"当前没有人在主持"];
        return;
    }
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"提示" content:@"是否发送挂播提醒" leftTitle:@"取消" leftAction:^{
        
    } rightRititle:@"发送" rightAction:^{
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/sendHangUpNotify") pamameters:@{kHMD("room_host_user_id"):user_id} qySucHandler:^(id  _Nonnull responseObject) {

        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }];
}


- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    QYCLA_WQWRoomMorePartyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];

    [cell setDataModel:self.dataSourceArray[indexPath.row]];
    cell.backgroundColor = [UIColor clearColor];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.row];
    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(80);
}


@end
