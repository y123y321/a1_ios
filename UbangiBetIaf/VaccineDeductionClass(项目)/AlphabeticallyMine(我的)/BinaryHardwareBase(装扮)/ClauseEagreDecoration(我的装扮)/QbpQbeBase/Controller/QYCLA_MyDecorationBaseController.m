
#import "QYCLA_MyDecorationBaseController.h"
#import "QYCLA_MyDecorationBaseCell.h"
#import "QYCLA_BubbleDecorationDetailController.h"
#import "QYCLA_MountsDecorationDetailController.h"
#import "QYCLA_AvatarDecorationDetailController.h"
#import "QYCLA_SoundDecorationDetailController.h"
#import "QYCLA_SoundEntranceDetailController.h"
#import "QYCLA_AvatarTitleDetailController.h"
#import "QYCLA_XZMyUserProfileVC.h"


#import "QYCLA_HS_DecorationMallController.h"

@interface QYCLA_MyDecorationBaseController ()<UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *avatar;
@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *qyParm_mounts;
@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *qyParm_bubble;

@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *qyParm_sound;
@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *qyParm_entrance;

@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *qyParm_user_title;

@property (nonatomic, strong) QYCLA_MyDecorationBaseModel *qyParm_user_profile;

@end

@implementation QYCLA_MyDecorationBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"我的装扮";
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_setLocal];
    
    [self eiliao_setUpNavigationBar];
    
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOBuyDecorationSuccessRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        [self qyFunc_setLocal];
        [self qyFunc_getData];
    }];
}

- (void)qyParm_cancle {
    if (self.qyParm_forRoom) {
        QYCLA_HS_DecorationMallController *vc = [QYCLA_HS_DecorationMallController new];
        vc.qyParm_forMine = true;
        [self.navigationController pushViewController:vc animated:true];
    }else{
        NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
        parametes[kHMD("user_avatar_frame")] = @"0";




        parametes[kHMD("user_bubble")] = @"0";




        parametes[kHMD("user_mount")] = @"0";





        parametes[kHMD("user_sound_wave")] = @"0";




        parametes[kHMD("user_entrance_effects")] = @"0";




        parametes[kHMD("user_title_source")] = @"0";






        
        [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
            [self qyFunc_setLocal];
            [self qyFunc_getData];
        }];
    }
}
- (void)eiliao_setUpNavigationBar {
    UIButton *qyParm_cancleButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyParm_cancle) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:self.qyParm_forRoom?@"装饰商城":@"恢复默认"];
    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithCustomView:qyParm_cancleButton];
    self.gk_navRightBarButtonItem = item;
}

- (void)qyFunc_setLocal {
    kWeakObj(self);
    
    self.avatar = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.avatar.type = YZEMyDecorationBaseAvatar;
    self.avatar.typeTitle = @"使用中";
    self.avatar.ornament_name = @"无";
    self.avatar.defaultImage = kHMD("my_decoration_other_default_new");

    self.avatar.show_time = @"-";




    self.avatar.clickHandler = ^{
        kStrongObj(self);
        QYCLA_AvatarDecorationDetailController *avatar = [[QYCLA_AvatarDecorationDetailController alloc] init];
        [self.navigationController pushViewController:avatar animated:YES];
        kWeakObj(self);
        avatar.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    self.qyParm_mounts = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.qyParm_mounts.type = YZEMyDecorationBaseMounts;
    self.qyParm_mounts.typeTitle = @"使用中";
    self.qyParm_mounts.ornament_name = @"无";
    self.qyParm_mounts.defaultImage = kHMD("my_decoration_other_default_new");

    self.qyParm_mounts.show_time = @"-";




    self.qyParm_mounts.clickHandler = ^{
        kStrongObj(self);
        QYCLA_MountsDecorationDetailController *qyParm_mounts = [[QYCLA_MountsDecorationDetailController alloc] init];
        [self.navigationController pushViewController:qyParm_mounts animated:YES];
        kWeakObj(self);
        qyParm_mounts.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    self.qyParm_bubble = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.qyParm_bubble.type = YZEMyDecorationBaseBubble;
    self.qyParm_bubble.typeTitle = @"使用中";
    self.qyParm_bubble.ornament_name = @"默认气泡";
    self.qyParm_bubble.defaultImage = kHMD("my_decoration_bubble_default");

    self.qyParm_bubble.clickHandler = ^{
        kStrongObj(self);
        
        QYCLA_BubbleDecorationDetailController *qyParm_bubble = [[QYCLA_BubbleDecorationDetailController alloc] init];
        [self.navigationController pushViewController:qyParm_bubble animated:YES];
        kWeakObj(self);
        qyParm_bubble.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    self.qyParm_entrance = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.qyParm_entrance.type = YZEMyDecorationBaseEntrance;
    self.qyParm_entrance.ornament_name = @"默认入场特效";
    self.qyParm_entrance.typeTitle = @"使用中";
    self.qyParm_entrance.defaultImage = kHMD("my_decoration_entrance_default");

    self.qyParm_entrance.clickHandler = ^{
        kStrongObj(self);
        QYCLA_SoundEntranceDetailController *qyParm_bubble = [[QYCLA_SoundEntranceDetailController alloc] init];
        [self.navigationController pushViewController:qyParm_bubble animated:YES];
        kWeakObj(self);
        qyParm_bubble.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    self.qyParm_sound = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.qyParm_sound.type = YZEMyDecorationBaseSound;
    self.qyParm_sound.ornament_name = @"默认光波";
    self.qyParm_sound.typeTitle = @"使用中";
    self.qyParm_sound.defaultImage = kHMD("my_decoration_gb_default");

    self.qyParm_sound.clickHandler = ^{
        kStrongObj(self);
        QYCLA_SoundDecorationDetailController *qyParm_bubble = [[QYCLA_SoundDecorationDetailController alloc] init];
        [self.navigationController pushViewController:qyParm_bubble animated:YES];
        kWeakObj(self);
        qyParm_bubble.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    self.qyParm_user_title = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.qyParm_user_title.type = YZEMyDecorationBaseTitle;
    self.qyParm_user_title.typeTitle = @"使用中";
    self.qyParm_user_title.ornament_name = @"无";
    self.qyParm_user_title.defaultImage = kHMD("my_decoration_other_default_new");

    self.qyParm_user_title.show_time = @"-";




    self.qyParm_user_title.clickHandler = ^{
        kStrongObj(self);
        QYCLA_AvatarTitleDetailController *avatar = [[QYCLA_AvatarTitleDetailController alloc] init];
        [self.navigationController pushViewController:avatar animated:YES];
        kWeakObj(self);
        avatar.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    self.qyParm_user_profile = [[QYCLA_MyDecorationBaseModel alloc] init];
    self.qyParm_user_profile.type = YZEMyDecorationBaseUserPorfile;
    self.qyParm_user_profile.typeTitle = @"使用中";
    self.qyParm_user_profile.ornament_name = @"无";
    self.qyParm_user_profile.defaultImage = kHMD("my_decoration_other_default_new");

    self.qyParm_user_profile.show_time = @"-";




    self.qyParm_user_profile.clickHandler = ^{
        kStrongObj(self);
        QYCLA_XZMyUserProfileVC *avatar = [[QYCLA_XZMyUserProfileVC alloc] init];
        [self.navigationController pushViewController:avatar animated:YES];
        kWeakObj(self);
        avatar.qyParm_updateHandler = ^{
            kStrongObj(self);
            [self qyFunc_getData];
        };
    };
    
    [self.dataSourceArray removeAllObjects];
    [self.dataSourceArray addObjectsFromArray:@[self.avatar, self.qyParm_mounts, self.qyParm_bubble,self.qyParm_sound,self.qyParm_entrance,self.qyParm_user_profile,self.qyParm_user_title]];
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = kColor(0xffffff);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.mas_equalTo(kNavigationBarHeight);
    }];
}

- (void)qyFunc_setUpRefresh {
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_getData];
    }];
    
}


- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/owner") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        NSDictionary *user_avatar_frame = [d valueForKey:kHMD("user_avatar_frame")];

        NSDictionary *user_mount = [d valueForKey:kHMD("user_mount")];

        NSDictionary *user_bubble = [d valueForKey:kHMD("user_bubble")];

        
        NSDictionary *user_entrance_effects = [d valueForKey:kHMD("user_entrance_effects")];

        NSDictionary *user_sound_wave = [d valueForKey:kHMD("user_sound_wave")];

        NSDictionary *user_title_id = [d valueForKey:kHMD("user_title_id")];

        
        NSDictionary *user_profile_effects = [d valueForKey:kHMD("user_profile_effects")];


        
        
        QYCLA_MyDecorationBaseModel *avatar = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_avatar_frame];
        QYCLA_MyDecorationBaseModel *qyParm_mounts = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_mount];
        QYCLA_MyDecorationBaseModel *qyParm_bubble = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_bubble];
        QYCLA_MyDecorationBaseModel *qyParm_entrance = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_entrance_effects];
        QYCLA_MyDecorationBaseModel *qyParm_sound = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_sound_wave];
        
        QYCLA_MyDecorationBaseModel *qyParm_user_title = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_title_id];
        
        QYCLA_MyDecorationBaseModel *userProfile = [QYCLA_MyDecorationBaseModel qyFunc_modelWithJson:user_profile_effects];
        
    

        if(avatar.ornament_id.isNotBlank && ![avatar.ornament_id isEqualToString:@"0"]){




            self.avatar.ornament_id = avatar.ornament_id;
            self.avatar.ornament_static_img = avatar.ornament_static_img;
            self.avatar.ornament_source = avatar.ornament_source;
            self.avatar.ornament_name = avatar.ornament_name;
            self.avatar.show_time = avatar.show_time;
            self.avatar.ornament_expire_time = avatar.ornament_expire_time;
        }
        if(qyParm_mounts.ornament_id.isNotBlank && ![qyParm_mounts.ornament_id isEqualToString:@"0"]){




            self.qyParm_mounts.ornament_id = qyParm_mounts.ornament_id;
            self.qyParm_mounts.ornament_static_img = qyParm_mounts.ornament_static_img;
            self.qyParm_mounts.ornament_source = qyParm_mounts.ornament_source;
            self.qyParm_mounts.ornament_name = qyParm_mounts.ornament_name;
            self.qyParm_mounts.show_time = qyParm_mounts.show_time;
            self.qyParm_mounts.ornament_expire_time = qyParm_mounts.ornament_expire_time;
        }
  
        if(qyParm_bubble.ornament_id.isNotBlank && ![qyParm_bubble.ornament_id isEqualToString:@"0"]){




            self.qyParm_bubble.ornament_id = qyParm_bubble.ornament_id;
            self.qyParm_bubble.ornament_static_img = qyParm_bubble.ornament_static_img;
            self.qyParm_bubble.ornament_source = qyParm_bubble.ornament_source;
            self.qyParm_bubble.ornament_name = qyParm_bubble.ornament_name;
            self.qyParm_bubble.show_time = qyParm_bubble.show_time;
            self.qyParm_bubble.bobble_gif_list = qyParm_bubble.bobble_gif_list;
            self.qyParm_bubble.ornament_expire_time = qyParm_bubble.ornament_expire_time;
        }
        if(qyParm_sound.ornament_id.isNotBlank && ![qyParm_sound.ornament_id isEqualToString:@"0"]){




            self.qyParm_sound.ornament_id = qyParm_sound.ornament_id;
            self.qyParm_sound.ornament_static_img = qyParm_sound.ornament_static_img;
            self.qyParm_sound.ornament_source = qyParm_sound.ornament_source;
            self.qyParm_sound.ornament_name = qyParm_sound.ornament_name;
            self.qyParm_sound.show_time = qyParm_sound.show_time;
            self.qyParm_sound.ornament_expire_time = qyParm_sound.ornament_expire_time;
        }
        if(qyParm_entrance.ornament_id.isNotBlank && ![qyParm_entrance.ornament_id isEqualToString:@"0"]){




            self.qyParm_entrance.ornament_id = qyParm_entrance.ornament_id;
            self.qyParm_entrance.ornament_static_img = qyParm_entrance.ornament_static_img;
            self.qyParm_entrance.ornament_source = qyParm_entrance.ornament_source;
            self.qyParm_entrance.ornament_name = qyParm_entrance.ornament_name;
            self.qyParm_entrance.show_time = qyParm_entrance.show_time;
            self.qyParm_entrance.ornament_expire_time = qyParm_entrance.ornament_expire_time;
        }
        
        if(qyParm_user_title.ornament_id.isNotBlank && ![qyParm_user_title.ornament_id isEqualToString:@"0"]){




            self.qyParm_user_title.ornament_id = qyParm_user_title.ornament_id;
            self.qyParm_user_title.ornament_static_img = qyParm_user_title.ornament_static_img;
            self.qyParm_user_title.ornament_source = qyParm_user_title.ornament_source;
            self.qyParm_user_title.ornament_name = qyParm_user_title.ornament_name;
            self.qyParm_user_title.show_time = qyParm_user_title.show_time;
            self.qyParm_user_title.ornament_expire_time = qyParm_user_title.ornament_expire_time;
        }
        
        if (userProfile.ornament_id.isNotBlank && ![userProfile.ornament_id isEqualToString:@"0"]) {




            self.qyParm_user_profile.ornament_id = userProfile.ornament_id;
            self.qyParm_user_profile.ornament_static_img = userProfile.ornament_static_img;
            self.qyParm_user_profile.ornament_source = userProfile.ornament_source;
            self.qyParm_user_profile.ornament_name = userProfile.ornament_name;
            self.qyParm_user_profile.show_time = userProfile.show_time;
            self.qyParm_user_profile.ornament_expire_time = userProfile.ornament_expire_time;
        }
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:NO];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_MyDecorationBaseModel *model = self.dataSourceArray[indexPath.row];

    
    if (model.type == YZEMyDecorationBaseEntrance) {
        return kScaleWidth(270);
    }
    return kScaleWidth(180);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_MyDecorationBaseModel *model = self.dataSourceArray[indexPath.row];

    
    if (model.type == YZEMyDecorationBaseEntrance) {
        YZEMyDecorationEntranceCell *cell = [YZEMyDecorationEntranceCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithModel:model];
        return cell;
    }
    QYCLA_MyDecorationBaseCell *cell = [QYCLA_MyDecorationBaseCell qyFunc_cellWithTableView:tableView];
    [cell qyFunc_setCellDataWithModel:model];
    return cell;
    

    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyDecorationBaseModel *model = self.dataSourceArray[indexPath.row];
    
    if (model.clickHandler) {
        model.clickHandler();
    }
    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
