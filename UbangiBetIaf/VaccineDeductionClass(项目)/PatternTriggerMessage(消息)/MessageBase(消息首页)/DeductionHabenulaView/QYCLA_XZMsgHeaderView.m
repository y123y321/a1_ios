
#import "QYCLA_XZMsgHeaderView.h"
#import "QYCLA_SystemAnnounceController.h"
#import "QYCLA_SystemMessageController.h"
#import "QYCLA_InteractBaseController.h"
#import "QYCLA_DispatchCenterMainVC.h"

#import "AppDelegate+Jpush.h"
#import "SWEET_MsgHeadLineView.h"
#import "QYCLA_MessageBaseController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWHomeDoughnutColletionCell.h"
#import "QYCLA_VoiceRoomTool.h"
#import "SystemViewController.h"
#import "QYCLA_MessagePrivateChatListController.h"


@interface XZMessageBaseHeaderModel : NSObject

@property (nonatomic, copy) NSString *imageName;;
@property (nonatomic, copy) NSString *title;

@property (nonatomic, copy) NSString *content;

@property (nonatomic, copy) NSString *time;
@property (nonatomic, assign) NSInteger unread;
@property (nonatomic, copy) void (^cellHandler)(NSIndexPath *indexPath);
@end

@implementation XZMessageBaseHeaderModel


@end


@interface XZMessageBaseHeaderCell : UIView

@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_unreadLabel;

@property (nonatomic, weak) UILabel *qyParm_contenLabel;

@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@property (nonatomic, weak) UIView *qyParm_lineView;
@property (nonatomic, strong) XZMessageBaseHeaderModel *model;

@end

@implementation XZMessageBaseHeaderCell



- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.font = kGlobelMediumFont(16);
        titleLabel.textColor = kTitleColor222;
        [self addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        
        
        UILabel *qyParm_unreadLabel = [[UILabel alloc] init];
        qyParm_unreadLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_unreadLabel.backgroundColor = [UIColor redColor];
        qyParm_unreadLabel.font = kGlobelRegularFont(10);
        qyParm_unreadLabel.textColor = kColor(0xffffff);
        [self addSubview:qyParm_unreadLabel];
        self.qyParm_unreadLabel = qyParm_unreadLabel;
        
        
        
        CGFloat iconImageViewW = kScaleWidth(54);
        CGFloat margin = kScaleWidth(16);
        
        [self.iconImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.top.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(iconImageViewW, iconImageViewW));
        }];
        
        
        [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.iconImageView.mas_bottom).offset(kScaleWidth(8));
            make.centerX.equalTo(self.iconImageView);
        }];
        
        
        CGFloat unreadLabelH = kScaleWidth(14);
        CGFloat unreadLabelW = 0;
        NSInteger count = [self.qyParm_unreadLabel.text integerValue];

       if (count <= 9) {
            unreadLabelW = unreadLabelH;
        } else {
            unreadLabelW = [self.qyParm_unreadLabel.text qyFunc_sizeWithFont:self.qyParm_unreadLabel.font].width + kScaleWidth(10);
        }
        
     
        
        [self.qyParm_unreadLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self.iconImageView).offset(unreadLabelW/2 - 3);
            make.top.equalTo(self.iconImageView).offset(-unreadLabelW/2 + 3);
            make.size.mas_equalTo(CGSizeMake(unreadLabelW, unreadLabelW));
        }];
        
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.qyParm_unreadLabel qyFunc_cornerAllCornersWithCornerRadius:unreadLabelH * 0.5];
        });
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(XZMessageBaseHeaderModel *)model {
    
    self.iconImageView.image = kIMAGEMake(model.imageName);
    self.titleLabel.text = model.title;
    

    
    NSInteger count = model.unread;
    
    if (count <= 0) {
        self.qyParm_unreadLabel.hidden = YES;
    } else {
        self.qyParm_unreadLabel.hidden = NO;
    }
    
    if (count > 99) {
        self.qyParm_unreadLabel.text = @"99+";

    } else {
        self.qyParm_unreadLabel.text = @(model.unread).stringValue;
    }
 
   
}


@end


@interface QYCLA_XZMsgHeaderView ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong) NSMutableArray<XZMessageBaseHeaderCell *> *cells;
@property (nonatomic, strong) XZMessageBaseHeaderModel *system;
@property (nonatomic, strong) XZMessageBaseHeaderModel *qyParm_announce;
@property (nonatomic, strong) XZMessageBaseHeaderModel *qyParm_interact;
@end

static NSString * const reuseId = @"YZEMessageBaseHeaderCell";
@implementation QYCLA_XZMsgHeaderView

- (void)viewHide{
}
- (void)viewShow{
}

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.backgroundColor = [UIColor clearColor];//kColor(0xffffff);
        
        [self qyFunc_setData];
        
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addObserVser];
        
        
    }
    return self;
}


- (void)qyFunc_addObserVser {
    

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateUnread) name:qyParm_MCOSystemMessageNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateUnread) name:qyParm_MCOSystemAnnounceNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateUnread) name:qyParm_MCOInteractMessageNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateUnread) name:qyParm_MCODynamicMessageNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateUnread) name:qyParm_MCOTabBarClickMessageVCNotification object:nil];
    
}


- (void)qyFunc_setUpView {
    BOOL qyParm_ist = [[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"N"];
    NSInteger cellH = kScaleWidth(68);
    NSInteger width = kWidth;
    
//    self.backgroundColor = kColor(0xffffff);
    UIView *qyParm_bgView = [[UIView alloc] init];
    [self addSubview:qyParm_bgView];
    
    [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kScaleWidth(100));
    }];
    
    [self.dataSourceArray enumerateObjectsUsingBlock:^(XZMessageBaseHeaderModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        XZMessageBaseHeaderCell *cell = [[XZMessageBaseHeaderCell alloc] initWithFrame:CGRectZero];
        [cell addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
              if (obj.cellHandler) {
                  obj.cellHandler([NSIndexPath indexPathForRow:idx inSection:0]);
              }
        }]];
        [cell qyFunc_setCellDataWithModel:obj];
        [qyParm_bgView addSubview:cell];
        [self.cells addObject:cell];
    }];
    
    [self.cells mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [self.cells mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(10));
        make.height.offset(kScaleWidth(80));
    }];
    
    
    
    [self addSubview:self.collectionView];
    self.collectionView.whc_TopSpaceToView(0, qyParm_bgView).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    
}

- (void)qyFunc_setData {
    [self.dataSourceArray addObject:self.system];
    [self.dataSourceArray addObject:self.qyParm_announce];
    [self.dataSourceArray addObject:self.qyParm_interact];
    [self qyFunc_updateUnread];
}

- (void)qyFunc_updateUnread {
    
    NSInteger sysCount = [QYCLA_UserDefaults qyFunc_getUserModel].unread.system_message_unread + [QYCLA_UserDefaults qyFunc_getUserModel].unread.system_notify_unread;
    self.system.unread = sysCount;
    self.system.content = @"";
    self.system.time = @"";
    
    self.qyParm_announce.unread = [QYCLA_UserDefaults qyFunc_getUserModel].unread.dynamic_message_unread;
    self.qyParm_announce.content = [QYCLA_UserDefaults qyFunc_getUserModel].unread.dynamic_message_last_content;
    self.qyParm_announce.time = [QYCLA_UserDefaults qyFunc_getUserModel].unread.dynamic_message_last_time;
    
    self.qyParm_interact.unread = [QYCLA_UserDefaults qyFunc_getUserModel].unread.stranger_msg_unread_num;
    self.qyParm_interact.content = @"";
    self.qyParm_interact.time = @"";
    
    [self reloadData];
}

- (void)reloadData {
    [self.dataSourceArray enumerateObjectsUsingBlock:^(XZMessageBaseHeaderModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (self.cells.count > 0) {
            [self.cells[idx] qyFunc_setCellDataWithModel:obj];
        }
    }];
}


- (void)qyFunc_reloadData {
    kWeakObj(self);
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/message/index" pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        QYCLA_UnreadModel * model = [QYCLA_UnreadModel yy_modelWithDictionary:data];

        QYCLA_UserModel *qyParm_userModel = QYCLA_UserDefaults.qyFunc_getUserModel;
        qyParm_userModel.unread = model;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        NSInteger sysCount = model.system_message_unread + model.system_notify_unread;
        self.system.unread = sysCount;
        self.qyParm_announce.unread = model.dynamic_message_unread;
        self.qyParm_interact.unread = model.stranger_msg_unread_num;
        [self reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (XZMessageBaseHeaderModel *)system {
    
    if (!_system) {
        _system = [[XZMessageBaseHeaderModel alloc] init];
        _system.imageName = kHMD("message_base_system_announcement");
        _system.title = @"系统消息";
        NSInteger count = [QYCLA_UserDefaults qyFunc_getUserModel].unread.system_message_unread + [QYCLA_UserDefaults qyFunc_getUserModel].unread.system_notify_unread;
        _system.unread = count;

        _system.cellHandler = ^(NSIndexPath *indexPath) {

            UIViewController *qyParm_currentVc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            SystemViewController *qyParm_announce = [[SystemViewController alloc] init];
            [qyParm_currentVc.navigationController pushViewController:qyParm_announce animated:YES];

        };
    }
    return _system;
}

- (XZMessageBaseHeaderModel *)qyParm_announce {
    
    if (!_qyParm_announce) {
        _qyParm_announce = [[XZMessageBaseHeaderModel alloc] init];
        _qyParm_announce.imageName = kHMD("message_base_system_message");
        _qyParm_announce.title = [NSString stringWithFormat:@"互动消息"];
        _qyParm_announce.unread = [QYCLA_UserDefaults qyFunc_getUserModel].unread.dynamic_message_unread;
        
        _qyParm_announce.cellHandler = ^(NSIndexPath *indexPath) {
            UIViewController *qyParm_currentVc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            QYCLA_InteractBaseController *qyParm_interact = [[QYCLA_InteractBaseController alloc] init];
            [qyParm_currentVc.navigationController pushViewController:qyParm_interact animated:YES];
        };
    }
    return _qyParm_announce;
}

- (XZMessageBaseHeaderModel *)qyParm_interact {
    
    if (!_qyParm_interact) {
        
        _qyParm_interact = [[XZMessageBaseHeaderModel alloc] init];
        _qyParm_interact.imageName = kHMD("message_base_interaction_message");
        _qyParm_interact.title = @"打招呼";
        _qyParm_interact.unread = [QYCLA_UserDefaults qyFunc_getUserModel].unread.stranger_msg_unread_num;
        
        _qyParm_interact.cellHandler = ^(NSIndexPath *indexPath) {
            UIViewController *qyParm_currentVc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            QYCLA_MessagePrivateChatListController *vc = [QYCLA_MessagePrivateChatListController new];
            vc.msgUrl = kHMD("user/message/strangerList");
            vc.view.backgroundColor = UIColor.whiteColor;
            [qyParm_currentVc.navigationController pushViewController:vc animated:true];
          
        };
    }
    return _qyParm_interact;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
        _cells = [@[] mutableCopy];
    }
    return _dataSourceArray;
}


- (void)setQyParm_roomDataArr:(NSArray *)qyParm_roomDataArr{
    _qyParm_roomDataArr = qyParm_roomDataArr;
    [self.collectionView reloadData];
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.itemSize = CGSizeMake(kScaleWidth(65), kScaleWidth(90));
        layout.minimumLineSpacing = kScaleWidth(12);
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));

        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = false;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[QYCLA_WQWHomeDoughnutColletionCell class] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWHomeDoughnutColletionCell")];

        _collectionView = collectionView;
    }
    return _collectionView;
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_roomDataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_WQWHomeDoughnutColletionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWHomeDoughnutColletionCell") forIndexPath:indexPath];

    
    [cell setModel2:self.qyParm_roomDataArr[indexPath.row]];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    MsgTopRoomModel *model = self.qyParm_roomDataArr[indexPath.row];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



    }];

}


- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end


