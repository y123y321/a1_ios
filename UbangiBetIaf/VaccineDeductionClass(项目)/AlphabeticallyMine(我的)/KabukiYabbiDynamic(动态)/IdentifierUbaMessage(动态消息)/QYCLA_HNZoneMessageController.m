
#import "QYCLA_HNZoneMessageController.h"
#import "QYCLA_HNZoneSystemMessageCell.h"
#import "QYCLA_HNZoneInputController.h"
#import "QYCLA_HNZoneDetailPageController.h"
#import "QYCLA_HNCommentDetailController.h"
#import "QYCLA_XZConfessionDetailVC.h"
#import "QYCLA_ConfessionModel.h"
#import "QYCLA_XZConfessionComDetailVC.h"

#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)
@interface QYCLA_HNZoneMessageController ()<UITableViewDelegate, UITableViewDataSource, HNZoneInputControllerDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong) QYCLA_HNZoneInputController *inputController;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
@end

@implementation QYCLA_HNZoneMessageController




- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [IQKeyboardManager sharedManager].enable = NO;
    [IQKeyboardManager sharedManager].enableAutoToolbar = NO;
   
}
- (void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    [IQKeyboardManager sharedManager].enable = YES;
    [IQKeyboardManager sharedManager].enableAutoToolbar = YES;

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
 
    self.view.backgroundColor = kBackgroundColor;
 
    
    [self hn_setUpView];
    
    [self hn_createRefresh];
    
    [self qyFunc_getData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
}



- (void)hn_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    self.qyParm_associatedScollView = tableView;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.backgroundColor = kBackgroundColor;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    tableView.tableFooterView = [[UIView alloc] init];
    self.tableView = tableView;
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)hn_createRefresh {
    
    kWeakObj(self);
    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    }];
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        
        self.page++;
        [self qyFunc_getData];
        
    }];
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @"50";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/message") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        NSInteger qyParm_total = [[d valueForKey:kHMD("pagetotal")] integerValue];

        
        NSArray *items = [d valueForKey:kHMD("items")];

        
        if (self.qyParm_updateUnreadHandler) {
            self.qyParm_updateUnreadHandler(items.count);
        }
        
        
        
        if (self.page == 1) {
            self.tableView.mj_footer.hidden = NO;
            [self.dataSourceArray removeAllObjects];
        }
        
        if (qyParm_total <= self.page) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in items) {
            
            HNZoneSystemMessageModel *messageModel = [HNZoneSystemMessageModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNZoneSystemMessageLayout *messageLayout = [[QYCLA_HNZoneSystemMessageLayout alloc] init];
            
            [messageLayout qyFunc_layoutWithModel:messageModel];
            
            [self.dataSourceArray addObject:messageLayout];
            
        }
        
        [self.tableView reloadData];
        
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self hn_showEmptyStatusWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    

}

- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
   
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneSystemMessageLayout *messageLayout = self.dataSourceArray[indexPath.row];
    
    QYCLA_HNZoneSystemMessageCell *cell = [QYCLA_HNZoneSystemMessageCell qyFunc_cellWithTableView:tableView];
    
    [cell qyFunc_setCellDataWithLayout:messageLayout];
    kWeakObj(self);
    cell.qyParm_replyHandler = ^{
        kStrongObj(self);
        [self hn_showKeyboardWithIndexPath:indexPath];
        
    };
    
    return cell;
    
}


- (void)hn_showKeyboardWithIndexPath:(NSIndexPath *)indexPath {
    
    if (self.qyParm_selectIndexPath == indexPath && [IQKeyboardManager sharedManager].keyboardShowing == YES) {
        return;
    }
    
    self.qyParm_selectIndexPath = indexPath;
    
    _inputController = [[QYCLA_HNZoneInputController alloc] initWithFrame:CGRectMake(0, self.view.frame.size.height - FOOTVIEWHEIGHT, self.view.frame.size.width, FOOTVIEWHEIGHT)];
    _inputController.delegate = self;
    [self.view addSubview:_inputController];
    
    [_inputController.textView.qyParm_inputTextView becomeFirstResponder];
    
}

- (void)inputController:(QYCLA_HNZoneInputController *)inputController didChangeHeight:(CGFloat)height
{
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{

        CGRect inputFrame = ws.inputController.frame;

        if (height == FOOTVIEWHEIGHT) {
            inputFrame.origin.y =self.view.height;
        } else {
            inputFrame.origin.y =self.view.height - height;
        }
        inputFrame.size.height = height;
        
        ws.inputController.frame = inputFrame;
        
    } completion:^(BOOL finished) {
        
        
    }];
}

- (void)inputController:(QYCLA_HNZoneInputController *)inputController didSendMessage:(NSString *)msg
{
    
    QYCLA_HNZoneSystemMessageLayout *messageLayout = self.dataSourceArray[self.qyParm_selectIndexPath.row];
    HNZoneSystemMessageModel *messageModel = messageLayout.messageModel;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"content"] = msg;


    parameters[kHMD("posts_id")] = messageModel.short_posts_id;


    parameters[kHMD("comment_id")] = messageModel.message_target_extra.comment_id;

    if (messageModel.user_id.length > 0 && messageModel.user_id != nil) {
        parameters[kHMD("at_user_id")] = messageModel.user_id;

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/addComment") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [Toast showTipsViewWithString:@"评论回复成功"];
        
        [self.inputController reset];
        
        self.qyParm_selectIndexPath = nil;
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    [self.inputController reset];
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneSystemMessageLayout *messageLayout = self.dataSourceArray[indexPath.row];
    
    return messageLayout.cellHeight;
    
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HNZoneSystemMessageLayout *messageLayout = self.dataSourceArray[indexPath.row];
    
    HNZoneSystemMessageModel *messageModel = messageLayout.messageModel;
    
    if ([messageModel.message_type isEqualToString:kHMD("gift")]) {

        QYCLA_HNZoneDetailPageController *qyParm_detail = [[QYCLA_HNZoneDetailPageController alloc] init];
        qyParm_detail.qyParm_posts_id = messageModel.short_posts_id;
        qyParm_detail.qyParm_selectStyle = HNZoneDetailSelectGift;
        [self.navigationController pushViewController:qyParm_detail animated:YES];
    } else if ([messageModel.message_type isEqualToString:kHMD("comment")]) {

        QYCLA_HNZoneDetailPageController *qyParm_detail = [[QYCLA_HNZoneDetailPageController alloc] init];
        qyParm_detail.qyParm_posts_id = messageModel.short_posts_id;
        qyParm_detail.qyParm_selectStyle = HNZoneDetailSelectComment;
        [self.navigationController pushViewController:qyParm_detail animated:YES];
    } else if ([messageModel.message_type isEqualToString:kHMD("love_wall_like")]) {

        QYCLA_XZConfessionDetailVC *vc = [[QYCLA_XZConfessionDetailVC alloc] init];
        vc.qyParm_love_wall_id = messageModel.short_posts_id;
        [self.navigationController pushViewController:vc animated:YES];
    } else if ([messageModel.message_type isEqualToString:kHMD("love_wall_comment")]) {

        QYCLA_XZConfessionComDetailVC *vc = [[QYCLA_XZConfessionComDetailVC alloc] init];
        vc.qyParm_love_wall_id = messageModel.short_posts_id;
        vc.qyParm_zLayout = nil;
        [self.navigationController pushViewController:vc animated:YES];
    } else {
        QYCLA_HNCommentDetailController *commentDetail = [[QYCLA_HNCommentDetailController alloc] init];
        commentDetail.qyParm_posts_id = messageModel.short_posts_id;
        commentDetail.qyParm_comment_id = messageModel.message_target_extra.comment_id;
        [self.navigationController pushViewController:commentDetail animated:YES];
    }
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}

@end
