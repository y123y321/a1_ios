
#import "QYCLA_HNCommentDetailController.h"
#import "QYCLA_HNCommentReplyCell.h"
#import "QYCLA_HNCommentDetailCell.h"
#import "QYCLA_HNZoneInputController.h"


#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)

@interface QYCLA_HNCommentDetailController ()<UITableViewDataSource, UITableViewDelegate, HNZoneInputControllerDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *qyParm_commentArray;
@property (nonatomic, strong) NSMutableArray *qyParm_replyArray;
@property (nonatomic, copy) NSString *qyParm_at_user_id;

@property (nonatomic, strong) QYCLA_HNZoneInputController *inputController;

@end

@implementation QYCLA_HNCommentDetailController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);

    self.gk_navTitle = @"评论详情";
    
    [self hn_createView];
    
    [self qyFunc_getData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
    [self hn_footerView];
    
}

- (void)hn_createView {
    
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.backgroundColor = kBackgroundColor;
    tableView.separatorColor = kColor(0xf3f3f3);
    tableView.contentInset = UIEdgeInsetsMake(0, 0, FOOTVIEWHEIGHT, 0);

    self.qyParm_associatedScollView = tableView;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
        
    }];
    
    if ([tableView respondsToSelector:@selector(setSeparatorInset:)]) {
        [tableView setSeparatorInset:UIEdgeInsetsZero];
    }
    if ([tableView respondsToSelector:@selector(setLayoutMargins:)]) {
        [tableView setLayoutMargins:UIEdgeInsetsZero];
    }
    
}


- (void)hn_footerView {
    
    _inputController = [[QYCLA_HNZoneInputController alloc] initWithFrame:CGRectMake(0, self.view.frame.size.height - FOOTVIEWHEIGHT, self.view.frame.size.width, FOOTVIEWHEIGHT)];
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


    parameters[kHMD("posts_id")] = self.qyParm_posts_id;


    parameters[kHMD("comment_id")] = self.qyParm_comment_id;

    
    if (self.qyParm_at_user_id.length > 0 && self.qyParm_at_user_id != nil) {
        parameters[kHMD("at_user_id")] = self.qyParm_at_user_id;

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/addComment") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self.inputController reset];
        self.qyParm_at_user_id = @"";




        self.inputController.textView.qyParm_inputTextView.qyParm_placeHolder = @"";




        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSDictionary *reply = [data valueForKey:kHMD("reply")];

        
        HNCommentReplyModel *qyParm_replyModel = [HNCommentReplyModel qyFunc_modelWithJson:reply];
        
        QYCLA_HNCommentReplyLayout *layout = [[QYCLA_HNCommentReplyLayout alloc] init];
        
        [layout qyFunc_layoutWithReplyModel:qyParm_replyModel];
        
        [self.qyParm_replyArray insertObject:layout atIndex:0];
        
        [self.tableView reloadSection:1 withRowAnimation:UITableViewRowAnimationNone];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("comment_id")] = self.qyParm_comment_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/replyList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSDictionary *comment = [data valueForKey:kHMD("comment")];

        
        QYCLA_HNCommentDetailLyout *qyParm_commentLayout = [[QYCLA_HNCommentDetailLyout alloc] init];
        
        HNZoneDetailCommentsModel *commentsmodel = [HNZoneDetailCommentsModel qyFunc_modelWithJson:comment];
        
        [qyParm_commentLayout qyFunc_layoutWithCommentModel:commentsmodel];
        
        [self.qyParm_commentArray addObject:qyParm_commentLayout];
        
        
        NSDictionary *reply = [data valueForKey:kHMD("reply")];

        
        NSArray *items = [reply valueForKey:kHMD("items")];

        
        for (NSDictionary *dic in items) {
            HNCommentReplyModel *qyParm_replyModel = [HNCommentReplyModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNCommentReplyLayout *layout = [[QYCLA_HNCommentReplyLayout alloc] init];
            
            [layout qyFunc_layoutWithReplyModel:qyParm_replyModel];

            [self.qyParm_replyArray addObject:layout];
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
        
        NSInteger replyCount = self.qyParm_replyArray.count;
        
        QYCLA_HNCommentDetailLyout *layout = self.qyParm_commentArray.firstObject;
        
        HNZoneDetailCommentsModel *commentsModel = layout.qyParm_commentModel;
        
        if (replyCount > 0) {
            
            QYCLA_HNCommentReplyLayout *layout = self.qyParm_replyArray.firstObject;
            
            HNCommentReplyModel *newest = layout.qyParm_replyModel;
            
            if (self.qyParm_returnHandler) {
                self.qyParm_returnHandler(newest, replyCount, commentsModel);
            }
        } else {
            if (self.qyParm_returnHandler) {
                
                HNCommentReplyModel *newest = [[HNCommentReplyModel alloc] init];
                self.qyParm_returnHandler(newest, 0, commentsModel);
            }
        }
       
    }
}


- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_commentArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return self.qyParm_commentArray.count;
    } else {
        return self.qyParm_replyArray.count;
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.section == 0) {
        QYCLA_HNCommentDetailCell *cell = [QYCLA_HNCommentDetailCell qyFunc_createCellWithTableView:tableView];
        
        QYCLA_HNCommentDetailLyout *layout = self.qyParm_commentArray[indexPath.row];
        
        [cell qyFunc_setCellWithLayout:layout];
        kWeakObj(self);
        cell.qyParm_avatarHandler = ^(QYCLA_HNCommentDetailLyout * _Nonnull layout) {
            kStrongObj(self);
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_commentModel.user_id];

        };
        
        return cell;
    } else {
        QYCLA_HNCommentReplyCell *cell = [QYCLA_HNCommentReplyCell qyFunc_createCellWithTabelView:tableView];
        
        QYCLA_HNCommentReplyLayout *layout = self.qyParm_replyArray[indexPath.row];
        
        [cell qyFunc_setCellDataWithLayout:layout];
        kWeakObj(self);
        cell.qyParm_avatarHandler = ^(QYCLA_HNCommentReplyLayout * _Nonnull layout) {
            kStrongObj(self);
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_replyModel.user_id];

        };
        
        return cell;
    }
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.section == 0) {
        
        QYCLA_HNCommentDetailLyout *layout = self.qyParm_commentArray[indexPath.row];
        
        HNZoneDetailCommentsModel *qyParm_commentModel = layout.qyParm_commentModel;
        
        if (![self.qyParm_at_user_id isEqualToString:qyParm_commentModel.user_id]) {
            self.qyParm_at_user_id = qyParm_commentModel.user_id;
            [self.inputController.textView qyFunc_clearInput];
            self.inputController.textView.qyParm_inputTextView.qyParm_placeHolder = [NSString stringWithFormat:@"@%@", qyParm_commentModel.user_nickname];
            
        }
        [self.inputController.textView.qyParm_inputTextView becomeFirstResponder];
        
    } else {
        
        QYCLA_HNCommentReplyLayout *layout = self.qyParm_replyArray[indexPath.row];

        HNCommentReplyModel *qyParm_replyModel = layout.qyParm_replyModel;

        if (![self.qyParm_at_user_id isEqualToString:qyParm_replyModel.user_id]) {
            self.qyParm_at_user_id = qyParm_replyModel.user_id;
            [self.inputController.textView qyFunc_clearInput];
            self.inputController.textView.qyParm_inputTextView.qyParm_placeHolder = [NSString stringWithFormat:@"@%@", qyParm_replyModel.user_nickname];
        }
        [self.inputController.textView.qyParm_inputTextView becomeFirstResponder];
    
    }
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section == 1) {
        QYCLA_HNCommentReplyLayout *layout = self.qyParm_replyArray[indexPath.row];
        
        HNCommentReplyModel *qyParm_replyModel = layout.qyParm_replyModel;
        
        if ([qyParm_replyModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            return YES;
        }
    }
    
    return  NO;
    
}

- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    
    QYCLA_HNCommentReplyLayout *layout = self.qyParm_replyArray[indexPath.row];
    
    HNCommentReplyModel *qyParm_replyModel = layout.qyParm_replyModel;
    
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"删除" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("reply_id")] = qyParm_replyModel.reply_id;


        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/deleteReply") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

           
            [tableView beginUpdates];
            
            [self.qyParm_replyArray removeObject:layout];
            
            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];
            
            [tableView endUpdates];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
        
    }];
    action1.backgroundColor = kColor(0xFF6687);
    
    return @[action1];
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        QYCLA_HNCommentDetailLyout *layout = self.qyParm_commentArray[indexPath.row];
        return layout.cellHeight;
    } else {
        QYCLA_HNCommentReplyLayout *layout = self.qyParm_replyArray[indexPath.row];
        return layout.cellHeight;
    }
}


- (NSMutableArray *)qyParm_commentArray {
    
    if (!_qyParm_commentArray) {
        _qyParm_commentArray = [NSMutableArray array];
    }
    return _qyParm_commentArray;
    
}

- (NSMutableArray *)qyParm_replyArray {
    
    if (!_qyParm_replyArray) {
        _qyParm_replyArray = [NSMutableArray array];
    }
    return _qyParm_replyArray;
    
}

@end

