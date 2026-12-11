#import "WSkillBossListVC.h"
#import "WSkillBossListCell.h"
#import "WSkillHomeModel.h"
#import "GHDropMenuModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GHDropMenu.h"
#import <AudioToolbox/AudioToolbox.h>
#import "UIScrollView+EmptyDataSet.h"
#import <LEEAlert.h>
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_EditSayHiController.h"
#import "WSkillBossListCell.h"
#import "StokenAnimatedCell.h"
#import "UserSkillAudioManager.h"


@interface WSkillBossListVC ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, copy) NSString *qyParm_gender_category;
@property (nonatomic, copy) NSString *qyParm_other_parm;
@property(nonatomic, copy) NSString *category;

@property (nonatomic, strong) BaseTableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSource;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@end

@implementation WSkillBossListVC

- (void)pushSayhi {
    QYCLA_EditSayHiController *vc = [QYCLA_EditSayHiController new];
    [self.navigationController pushViewController:vc animated:true];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    self.dataSource = [NSMutableArray array];
    self.type = WHomeVCTypeRecommend;
    self.tableView.emptyTitleColor = kColor(0xA6A6A6);
}

- (void)getListData{
    
  
   
    
    
    NSDictionary *dic = @{@"category":@"home",
                          @"gender_category":@"all",
                          @"other":@"all",
                          @"page":@(self.page),
                          @"pagesize":@(qyParm_MCOListMaxcount)
    };
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_W_TECHNICIANUSERLIST pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [NSArray yy_modelArrayWithClass:[WSkillTechnicianUserModel class] json:[[data valueForKey:@"list"] yy_modelToJSONString]];
        if (weakSelf.page == 1) {
            [weakSelf.dataSource removeAllObjects];
            weakSelf.tableView.mj_footer.hidden = false;
            [UserSkillAudioManager.sharedManager stopAudio];

        }
        if (list.count == 0 || list.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
        [weakSelf.dataSource addObjectsFromArray:list];
        
        [weakSelf.tableView tab_endAnimationEaseOut];
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf.tableView tab_endAnimationEaseOut];
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
        
        [weakSelf.tableView tab_endAnimationEaseOut];
        [weakSelf.tableView endHeaderRefresh];
        [weakSelf.tableView endFooterRefresh];
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];
        
    } showLoading:false];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    WSkillBossListCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("WSkillBossListCell") forIndexPath:indexPath];
    WSkillTechnicianUserModel *model = [self.dataSource ls_objectAtIndex:indexPath.row];
    cell.skillModel = model;
    cell.sayClick = ^{
        [self clickCell:model];
    };
    return cell;
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(105);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count ;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    WSkillTechnicianUserModel *model = [self.dataSource ls_objectAtIndex:indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];
}

- (void)clickCell:( WSkillTechnicianUserModel *)model{
    AudioServicesPlaySystemSoundWithCompletion(1519, nil);
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_W_TECHNICIANSAYHi pamameters:@{kHMD("to_user_id"):model.user_id} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];

        if ([NSString stringWithFormat:@"%@",data[@"content"]].isNotBlank) {
            if ([data[@"category"] isEqualToString:@"1"]) {

                NSMutableDictionary *file = [NSMutableDictionary dictionary];
                file[kHMD("duration")] = data[kHMD("duration")];
                file[kHMD("fileUrl")] = data[@"content"];
                dataDic[kHMD("file")] = file;
                dataDic[@"msgType"] = kHMD("voice");
                dataDic[kHMD("extra_type")] = kHMD("technician_say_hi");
            }else{
                dataDic[@"content"] = data[@"content"];
                dataDic[@"msgType"] = kHMD("word");
            }
        }
        [weakSelf qyFunc_sendMessageWithParameters:dataDic withUser:model];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSInteger code = [responseObject[@"c"] intValue];
        if (code == 10079) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"还没有设置打招呼内容哦~\n添加让用户感觉真实的聊天内容吧！"  leftTitle:@"取消" rightRititle:@"添加" rightAction:^{
                [weakSelf pushSayhi];
            }];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
  
}

- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)dataDic withUser:(WSkillTechnicianUserModel *)model{

    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = model.user_avatar;

    qyParm_toUser[@"user_id"] = model.user_id;

    qyParm_toUser[@"user_nickname"] = model.user_nickname;

    MJWeakSelf
    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:dataDic qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        NSInteger index = [weakSelf.dataSource indexOfObject:model];
        model.say_hi_can_flg = @"N";
        [weakSelf.dataSource replaceObjectAtIndex:index withObject:model];
        [weakSelf.tableView reloadData];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:dataDic];
        [Toast showTipsViewWithString:@"发送成功"];

    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        if (code == 120008) {
            [Toast showTipsViewWithString:msg];
        }
    }];
}




- (BaseTableView *)tableView{
    if (!_tableView) {
        _tableView = [[BaseTableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.showsVerticalScrollIndicator = false;
        [_tableView registerClass:[WSkillBossListCell class] forCellReuseIdentifier:@"WSkillBossListCell"];
        [self.view addSubview:_tableView];
        [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.offset(kScaleWidth(8));
        }];
        _tableView.backgroundColor = [UIColor clearColor];
        MJWeakSelf
        
        [_tableView addHeaderRefreshingBlock:^{
            weakSelf.page = 1;
            [weakSelf getListData];
        }];
        [_tableView addFooterRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf getListData];
        }];
    }
    return _tableView;;
}



- (void)viewToTop {
    [self.tableView scrollToTop];
}

- (UIView *)listView{
    return self.view;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

@end

