
#import "QYCLA_HNZoneCommentController.h"
#import "QYCLA_HNZoneDetailCommentCell.h"
#import "HNZoneModel.h"
#import "QYCLA_HNCommentDetailController.h"
#import "HNCommentReplyModel.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_HNZoneCommentController ()
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *qyParm_commentsArray;
@property (nonatomic, strong) UILabel *qyParm_footerLabel;
@end

@implementation QYCLA_HNZoneCommentController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.view.backgroundColor = kBackgroundColor;

    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    [self hn_createRefresh];
    
    [self qyFunc_getData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
    
}



- (void)hn_createRefresh {
    
    kWeakObj(self);
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        
        self.page++;
        [self qyFunc_getData];
    }];
}

- (void)qyFunc_beginHeaderRefresh {
    self.page = 1;
    
    [self qyFunc_getData];
}

- (void)qyFunc_addCommentWithLayout:(QYCLA_HNZoneDetailCommentLayout *)qyParm_commentLayout {
    
    [self.qyParm_commentsArray insertObject:qyParm_commentLayout atIndex:0];
    
    [self.tableView reloadData];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = self.qyParm_posts_id;


    parameters[kHMD("orderby")] = @"time";

    parameters[kHMD("pagesize")] = @"10";




    parameters[@"page"] = @(self.page);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/commentList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dataDic = [responseObject valueForKey:@"d"];




        
        NSInteger pagetotal = [[dataDic valueForKey:kHMD("pagetotal")] integerValue];

        
        
        NSArray *array = [dataDic valueForKey:kHMD("items")];

        
        if (self.page == 1) {
            self.tableView.mj_footer.hidden = NO;
            [self.qyParm_commentsArray removeAllObjects];
            
            if (self.qyParm_endHeaderRefreshCallback) {
                self.qyParm_endHeaderRefreshCallback();
            }
            
        }
        
        if (self.page >= pagetotal) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        
        for (NSDictionary *dic in array) {
            
            HNZoneDetailCommentsModel *qyParm_zoneModel = [HNZoneDetailCommentsModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNZoneDetailCommentLayout *layout = [[QYCLA_HNZoneDetailCommentLayout alloc] init];
            
            [layout qyFunc_layoutWithCommentModel:qyParm_zoneModel];
            
            [self.qyParm_commentsArray addObject:layout];
            
        }
        
        [self.tableView reloadData];
   
        if (self.page >= pagetotal) {
            self.tableView.mj_footer.hidden = YES;
            
            
        } else {
            self.tableView.mj_footer.hidden = NO;
        }
        
         [self hn_showEmptyStatusWithNetworkStatus:YES];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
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
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerCommentsConfessionNull display:self.qyParm_commentsArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
    if (self.qyParm_refreshCount) {
        self.qyParm_refreshCount(!(self.qyParm_commentsArray.count > 0));
    }
    
    if (self.qyParm_commentsArray.count == 0) {
        self.tableView.tableFooterView = nil;
    }else{
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth - kMargin16*2, kScaleWidth(12))];
        view.backgroundColor = [UIColor clearColor];
        UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("skill_pingjia_bottom"))];

        [view addSubview:img];
        img.whc_BottomSpace(0).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpace(-kScaleWidth(6));
        self.tableView.tableFooterView = view;
    }

}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    
    return self.qyParm_commentsArray.count;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_HNZoneDetailCommentCell *cell = [QYCLA_HNZoneDetailCommentCell qyFunc_createCellWithTableView:tableView];
    
    QYCLA_HNZoneDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    
    [cell qyFunc_setCellWithLayout:layout];
    kWeakObj(self);
    cell.qyParm_avatarHandler = ^(QYCLA_HNZoneDetailCommentLayout * _Nonnull layout) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_commentModel.user_id];

    };
    return cell;
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    __block QYCLA_HNZoneDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    __block HNZoneDetailCommentsModel *commentsModel = layout.qyParm_commentModel;
    
    QYCLA_HNCommentDetailController *qyParm_detail = [[QYCLA_HNCommentDetailController alloc] init];
    qyParm_detail.qyParm_posts_id = self.qyParm_posts_id;
    qyParm_detail.qyParm_comment_id = commentsModel.comment_id;
    
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_detail animated:YES];
    
    kWeakObj(self);
    qyParm_detail.qyParm_returnHandler = ^(HNCommentReplyModel * _Nonnull newestReplyModel, NSInteger replyCount, HNZoneDetailCommentsModel * _Nonnull newCommentsModel) {
        kStrongObj(self);
        
        NSInteger originReplyCount = [commentsModel.reply_num integerValue];
        
        
        HNZoneModel *qyParm_zoneModel = self.qyParm_detailModel.posts_detail;
        NSInteger totalCommentCount = [qyParm_zoneModel.short_posts_comment_num integerValue];
        NSInteger differenceCount = replyCount - originReplyCount;
        qyParm_zoneModel.short_posts_comment_num = [NSString stringWithFormat:kHMD("%ld"), (totalCommentCount + differenceCount)];


        
        
        
        if (replyCount == 0) {
            
            commentsModel.show_reply_content = @"";




            commentsModel.show_reply_user_nickname = @"";




            commentsModel.reply_num = @"0";




        } else {
            commentsModel.show_reply_content = newestReplyModel.reply_content;
            commentsModel.show_reply_user_nickname = newestReplyModel.user_nickname;
            commentsModel.reply_num = [NSString stringWithFormat:kHMD("%ld"), replyCount];


        }
        
        commentsModel.comment_like_id = newCommentsModel.comment_like_id;
        commentsModel.comment_like_num = newCommentsModel.comment_like_num;
        
        
        [layout qyFunc_layoutWithCommentModel:commentsModel];
        
        [tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
        
        if (self.qyParm_updateHeaderHander) {
            self.qyParm_updateHeaderHander();
        }
        
        
    };
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    return layout.cellHeight;
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    QYCLA_HNZoneDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    HNZoneDetailCommentsModel *commentsModel = layout.qyParm_commentModel;
    
    if ([commentsModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return YES;
    }
    return  NO;
    
}

- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    HNZoneDetailCommentsModel *commentsModel = layout.qyParm_commentModel;
    
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"删除" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("comment_id")] = commentsModel.comment_id;

        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/deleteComment") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
            [self.tableView beginUpdates];
            
            [self.qyParm_commentsArray removeObject:layout];
            
            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];
            
            [self.tableView endUpdates];
            
            NSInteger originReplyCount = [commentsModel.reply_num integerValue];
            
            HNZoneModel *qyParm_zoneModel = self.qyParm_detailModel.posts_detail;
            NSInteger totalCommentCount = [qyParm_zoneModel.short_posts_comment_num integerValue];
            NSInteger differenceCount = totalCommentCount - originReplyCount - 1;
            qyParm_zoneModel.short_posts_comment_num = [NSString stringWithFormat:kHMD("%ld"), differenceCount];


            
            
            if (self.qyParm_updateHeaderHander) {
                self.qyParm_updateHeaderHander();
            }
            
            [self hn_showEmptyStatusWithNetworkStatus:YES];
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    }];
    action1.backgroundColor = kColor(0xFF6687);
    
    return @[action1];
    
}



- (NSMutableArray *)qyParm_commentsArray {
    if (!_qyParm_commentsArray) {
        _qyParm_commentsArray = [NSMutableArray array];
    }
    return _qyParm_commentsArray;
}

- (UILabel *)qyParm_footerLabel {
    
    if (!_qyParm_footerLabel) {
        _qyParm_footerLabel = [[UILabel alloc] init];
        _qyParm_footerLabel.frame = CGRectMake(0, 0, self.view.width, kScaleWidth(40));
        _qyParm_footerLabel.textColor = kTitleColor999;
        _qyParm_footerLabel.font = kGlobelRegularFont(12);
        _qyParm_footerLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_footerLabel.text = @"已经显示完毕";
    }
    return _qyParm_footerLabel;
}
@end

