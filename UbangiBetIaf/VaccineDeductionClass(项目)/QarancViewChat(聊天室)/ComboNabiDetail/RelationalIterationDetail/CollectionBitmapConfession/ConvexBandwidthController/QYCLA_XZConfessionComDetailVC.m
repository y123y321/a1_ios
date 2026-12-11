
#import "QYCLA_XZConfessionComDetailVC.h"
#import "QYCLA_HNZoneInputController.h"

#import "QYCLA_XZConDetailCommentLayout.h"
#import "QYCLA_XZCommentCell.h"
#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)

@interface QYCLA_XZConfessionComDetailVC ()<UITableViewDataSource, UITableViewDelegate, HNZoneInputControllerDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray<QYCLA_XZConDetailCommentLayout *> *qyParm_commentArray;
@property (nonatomic, strong) NSMutableArray *qyParm_replyArray;
@property (nonatomic, copy) NSString *qyParm_at_user_id;

@property (nonatomic, strong) QYCLA_HNZoneInputController *inputController;

@property (nonatomic, assign) NSInteger page;

@property (nonatomic, assign) NSInteger qyParm_newCommentCount;
@property (nonatomic, copy) NSString *qyParm_lastCommentString;

@property (nonatomic, assign) BOOL qyParm_isEdit;


@property (nonatomic, strong) QYCLA_XZConDetailCommentLayout *qyParm_headerLayout; 
@end

@implementation QYCLA_XZConfessionComDetailVC



- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"评论详情";
    [self hn_createView];
    [self hn_footerView];
    
    if (!self.qyParm_zLayout) {
          [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/replyDetails") pamameters:@{kHMD("love_wall_reply_id") : self.qyParm_love_wall_id} qySucHandler:^(id  _Nonnull responseObject) {
              
              NSDictionary *data = [responseObject valueForKey:@"d"];
              QYCLA_ConfessionCommentModel *model = [QYCLA_ConfessionCommentModel qyFunc_modelWithJson:data];

              QYCLA_XZConDetailCommentLayout *layout = [[QYCLA_XZConDetailCommentLayout alloc] init];
              [layout XZ_layoutWithCommentModel:model];

              self.qyParm_headerLayout = layout;

              [self qyFunc_getData];

          } qyFiaHandler:^(NSError * _Nonnull error) {

          } qyParm_endRefresh:^{

          } showLoading:NO];


      } else {
          
          NSString *jsonString = [self.qyParm_zLayout.qyParm_commentModel yy_modelToJSONString];
          NSString *outerJson = [NSJSONSerialization JSONObjectWithData:[jsonString dataUsingEncoding:NSUTF8StringEncoding] options:NSJSONReadingAllowFragments error:nil];
          
          QYCLA_XZConDetailCommentLayout *layout = [[QYCLA_XZConDetailCommentLayout alloc] init];
          QYCLA_ConfessionCommentModel *model = [QYCLA_ConfessionCommentModel qyFunc_modelWithJson:outerJson];
          [layout XZ_layoutWithCommentModel:model];
          self.qyParm_headerLayout = layout;
          
          dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
              [self qyFunc_getData];
          });
      }
}

- (void)hn_createView {
    
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.backgroundColor = kBackgroundColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view);
        make.left.right.bottom.equalTo(self.view);
    }];
    tableView.contentInset = UIEdgeInsetsMake(0, 0, FOOTVIEWHEIGHT, 0);
    
    if ([tableView respondsToSelector:@selector(setSeparatorInset:)]) {
        [tableView setSeparatorInset:UIEdgeInsetsZero];
    }
    if ([tableView respondsToSelector:@selector(setLayoutMargins:)]) {
        [tableView setLayoutMargins:UIEdgeInsetsZero];
    }
    
    self.page = 1;
    
    [self.tableView registerClass:[QYCLA_XZCommentCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZCommentCell")];


    
    self.qyParm_associatedScollView = self.tableView;
}


- (void)hn_footerView {
    
    _inputController = [[QYCLA_HNZoneInputController alloc] initWithFrame:CGRectMake(0, self.view.frame.size.height - FOOTVIEWHEIGHT - kNavigationBarHeight, self.view.frame.size.width, FOOTVIEWHEIGHT)];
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
    [self.inputController reset];
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneComment]) {
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"content"] = msg;


    parameters[kHMD("love_wall_id")] = self.qyParm_love_wall_id;

    parameters[kHMD("love_wall_reply_id")] = self.qyParm_zLayout.qyParm_commentModel.love_wall_reply_id;

    if (self.qyParm_at_user_id.length > 0 && self.qyParm_at_user_id != nil) {
        parameters[kHMD("at_user_id")] = self.qyParm_at_user_id;

    }
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/addReply") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self.inputController reset];
        
        self.qyParm_lastCommentString = msg;
        self.qyParm_newCommentCount++;
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_ConfessionCommentModel *newCommentModel = [QYCLA_ConfessionCommentModel qyFunc_modelWithJson:data];
        
        QYCLA_XZConDetailCommentLayout *layout = [[QYCLA_XZConDetailCommentLayout alloc] init];
        
        [layout XZ_layoutWithCommentModel:
         newCommentModel];
        
        [self.qyParm_commentArray insertObject:layout atIndex:1];
        
        [self hn_showEmptyStatusWithNetworkStatus:YES];
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("love_wall_id")] = self.qyParm_love_wall_id;

    parameters[kHMD("love_wall_reply_id")] = self.qyParm_zLayout.qyParm_commentModel.love_wall_reply_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/replyList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dataDic = [responseObject valueForKey:@"d"];




        
        NSInteger pagetotal = 10;
        
        
        NSArray *array = [dataDic valueForKey:@"list"];



        
        if (self.page == 1) {
            self.tableView.mj_footer.hidden = NO;
            [self.qyParm_commentArray removeAllObjects];
            
            [self.qyParm_commentArray addObject:self.qyParm_headerLayout];
        }
        
        if (self.page >= pagetotal) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        
        for (NSDictionary *dic in array) {
            
            QYCLA_ConfessionCommentModel *qyParm_zoneModel = [QYCLA_ConfessionCommentModel qyFunc_modelWithJson:dic];
            
            QYCLA_XZConDetailCommentLayout *layout = [[QYCLA_XZConDetailCommentLayout alloc] init];
            
            [layout XZ_layoutWithCommentModel:qyParm_zoneModel];
            
            [self.qyParm_commentArray addObject:layout];
            
        }
        
        if (self.qyParm_commentArray.count > 1) {
            QYCLA_XZConDetailCommentLayout *layout= self.qyParm_commentArray[1];
            self.qyParm_lastCommentString = layout.qyParm_commentModel.love_wall_last_reply_content;
            self.qyParm_newCommentCount = 0;
        }
        
        
        [self.tableView reloadData];
        
        [self hn_showEmptyStatusWithNetworkStatus:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self hn_showEmptyStatusWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}

- (void)didMoveToParentViewController:(UIViewController*)parent {
    [super didMoveToParentViewController:parent];
    if (parent  == nil) {
        if (self.qyParm_isEdit || self.qyParm_newCommentCount != 0) {
            if (self.qyParm_returnHandler) {
                QYCLA_XZConDetailCommentLayout *layout = self.qyParm_headerLayout;
                NSInteger count = layout.qyParm_commentModel.love_wall_reply_number.intValue;
                layout.qyParm_commentModel.love_wall_reply_number = @(self.qyParm_newCommentCount + count).stringValue;
                layout.qyParm_commentModel.love_wall_last_reply_content = self.qyParm_lastCommentString;
                layout.qyParm_commentModel.last_user_nickname = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
                self.qyParm_returnHandler(layout);
            }
        }
    }
}


- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_commentArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(200) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_commentArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZCommentCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZCommentCell")];


    cell.cellType = XZCommentCellTypeDetail;
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentArray[indexPath.row];
    [cell qyFunc_setCellWithLayout:layout];
    cell.qyParm_new_avatarHandler = ^(QYCLA_XZConDetailCommentLayout * _Nonnull layout) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_commentModel.user_id];

    };
    
    cell.qyParm_lineView.hidden = indexPath.row == 0 ? NO : YES;
    
    return cell;
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentArray[indexPath.row];
    
    QYCLA_ConfessionCommentModel *qyParm_commentModel = layout.qyParm_commentModel;
    
    if (![self.qyParm_at_user_id isEqualToString:qyParm_commentModel.user_id]) {
        self.qyParm_at_user_id = qyParm_commentModel.user_id;
        [self.inputController.textView qyFunc_clearInput];
        self.inputController.textView.qyParm_inputTextView.qyParm_placeHolder = [NSString stringWithFormat:@"@%@", qyParm_commentModel.user_nickname];
        
    }
    [self.inputController.textView.qyParm_inputTextView becomeFirstResponder];
    
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.row != 0) {
        QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentArray[indexPath.row];
        QYCLA_ConfessionCommentModel *qyParm_replyModel = layout.qyParm_commentModel;

        if ([qyParm_replyModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            return YES;
        }
    }

    return  NO;

}
- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {

    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentArray[indexPath.row];
    QYCLA_ConfessionCommentModel *qyParm_replyModel = layout.qyParm_commentModel;

    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"删除" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {

        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("love_wall_reply_id")] = qyParm_replyModel.love_wall_reply_id;


        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/deleteReply") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


            self.qyParm_isEdit = true;
            
            [tableView beginUpdates];

            [self.qyParm_commentArray removeObject:layout];

            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];

            [tableView endUpdates];
            
            self.qyParm_newCommentCount--;
            if (indexPath.row == 1 && self.qyParm_commentArray.count > 1) {
                QYCLA_XZConDetailCommentLayout *newlayout = self.qyParm_commentArray[1];
                self.qyParm_lastCommentString = newlayout.qyParm_commentModel.love_wal_reply_content;
            }
        } qyFiaHandler:^(NSError * _Nonnull error) {

        }];

    }];
    action1.backgroundColor = [UIColor redColor];

    return @[action1];

}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentArray[indexPath.row];
    if (indexPath.row == 0) {
        return CGRectGetMaxY(layout.qyParm_commentLabelLayout) + layout.qyParm_timeLabelLayout.size.height + kScaleWidth(25);
    } else {
        return layout.cellHeight;
    }
}


- (NSMutableArray *)qyParm_commentArray {
    
    if (!_qyParm_commentArray) {
        _qyParm_commentArray = [NSMutableArray array];
        
    }
    return _qyParm_commentArray;
    
}


@end
