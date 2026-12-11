
#import "QYCLA_InviteFriendController.h"
#import "QYCLA_InviteFriendCell.h"
#import "QYCLA_InviteFriendModel.h"
#import "QYCLA_InviteFriendLayout.h"
@interface QYCLA_InviteFriendController ()
@property (nonatomic, strong) NSTimer *timer;
@end

@implementation QYCLA_InviteFriendController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"私信好友";

    [self qyFunc_addTimer];
    
    [self eiliao_setUpNavigationBar];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
}


- (void)qyFunc_addTimer {
    
    if (!self.timer) {
        self.timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(qyFunc_timerAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    }
    
}

- (void)eiliao_setUpNavigationBar {
    
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_oneKeyInvite) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"一键邀请"];
    
}

- (void)qyFunc_getData {
 
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(60);



    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/inviteUserList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        self.qyParm_listArray = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (self.qyParm_listArray.count <= 0 || self.qyParm_listArray.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        [self qyFunc_setData];
        
        [self.tableView reloadData];
        
        
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
       
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
    
}

- (void)qyFunc_setData {
    
    for (NSDictionary *dic in self.qyParm_listArray) {
        
        QYCLA_InviteFriendModel *model = [QYCLA_InviteFriendModel qyFunc_modelWithJson:dic];
        
        QYCLA_InviteFriendLayout *layout = [[QYCLA_InviteFriendLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        
        [self.dataSourceArray addObject:layout];
        
    }
    
    [self.tableView reloadData];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_InviteFriendCell *cell = [QYCLA_InviteFriendCell qyFunc_cellWithTableView:tableView];
    
    cell.indexPath = indexPath;
    
    QYCLA_InviteFriendLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    kWeakObj(self);
    cell.qyParm_inviteHandler = ^(NSIndexPath *indexPath){
        kStrongObj(self);
        
        [self qyFunc_inviteFriendWithIndexPath:indexPath];
        
    };
    
    return cell;
    
    
}

- (void)qyFunc_inviteFriendWithIndexPath:(NSIndexPath *)indexPath {
    
    
    
    [self qyFunc_requestInviteFriendWithIndexPath:indexPath];
    
}


- (void)qyFunc_oneKeyInvite {
    
    [self qyFunc_requestInviteFriendWithIndexPath:nil];
}

- (void)qyFunc_requestInviteFriendWithIndexPath:(NSIndexPath *)indexPath{
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    if (indexPath != nil) {
        
        QYCLA_InviteFriendLayout *layout = self.dataSourceArray[indexPath.row];
        
        
        
        parameters[kHMD("to_user_id")] = layout.qyParm_baseModel.user_id;

        parameters[kHMD("is_all")] = @"N";




    } else {
       parameters[kHMD("is_all")] = @"Y";




    }
    
    
   
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/sendRoomInvite") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        if (indexPath != nil) {
            
           NSDictionary *d = [responseObject valueForKey:@"d"];




            
            NSInteger invite_count_down = [[d valueForKey:kHMD("invite_count_down")] integerValue];

            QYCLA_InviteFriendLayout *layout = self.dataSourceArray[indexPath.row];
            
            
            QYCLA_InviteFriendModel *model = (QYCLA_InviteFriendModel *)layout.qyParm_baseModel;
            
            model.invite_count_down = invite_count_down;
            
            layout.qyParm_baseModel = model;
            
            QYCLA_InviteFriendCell *cell = [self.tableView cellForRowAtIndexPath:indexPath];
            
            [cell qyFunc_setCellDataWithLayout:layout];
            
        } else {
            
           self.page = 1;
           [self qyFunc_getData];
            
        }
        
       
    } qyFiaHandler:^(NSError * _Nonnull error) {
       
        
    }];
    
}


- (void)qyFunc_timerAction {
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCO_INVITE_FRIEND_COUNT_DOWN_NOTIFICATION object:nil];
}


- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        
        if (self.timer) {
            [self.timer invalidate];
            self.timer = nil;
        }
    }
}

@end
