
#import "QYCLA_RichSonRankController.h"
#import "QYCLA_RichSonRankCell.h"
#import "QYCLA_RichSonRankHeaderView.h"
@interface QYCLA_RichSonRankController ()
@property (nonatomic, weak) QYCLA_RichSonRankHeaderView *qyParm_richHeaderView;
@end

@implementation QYCLA_RichSonRankController


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_setUpView];
    
}

- (void)qyFunc_setUpView {
  
    QYCLA_RichSonRankHeaderView *qyParm_richHeaderView = [[QYCLA_RichSonRankHeaderView alloc] init];
    self.qyParm_richHeaderView = qyParm_richHeaderView;
    [self.view addSubview:qyParm_richHeaderView];
    [qyParm_richHeaderView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.offset(0);
        make.height.offset(HEADERVIEW_HEIGHT);
    }];
}

- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    parameters[@"category"] = self.category;
    if (self.room_id.isNotBlank) {
        parameters[@"room_id"] = self.room_id;
    }
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/rich") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:kHMD("rank")];
        NSMutableArray *headerArray = [NSMutableArray array];
        [weakSelf.dataSourceArray removeAllObjects];
        
        NSInteger last_rank_score = 0;
        
        if (list.count <= 2) {
            for (NSInteger i = 0; i < 3; i++) {
                
                QYCLA_SonRankModel *dataRank = [QYCLA_SonRankModel qyFunc_modelWithJson:[list ls_objectAtIndex:i]];
                if (dataRank == nil) {
                    dataRank = [[QYCLA_SonRankModel alloc] init];
                }
                dataRank.room_id = weakSelf.room_id;
                dataRank.rankIndex = i + 1;
                if ([NSString isBlankString:dataRank.rank_score]) {
                    dataRank.rank_score = @"0";
                    last_rank_score = 0;
                }else{
                    dataRank.rank_score = dataRank.rank_score;
                    last_rank_score = [dataRank.rank_score integerValue];
                }
                dataRank.last_rank_score = last_rank_score;
                [headerArray addObject:dataRank];
            }
        }else{
            for (NSInteger i = 0; i < list.count; i++) {
                QYCLA_SonRankModel *rank = [QYCLA_SonRankModel qyFunc_modelWithJson:list[i]];
                rank.room_id = weakSelf.room_id;
                rank.rankIndex = i + 1;
                rank.last_rank_score = last_rank_score;
                last_rank_score = [rank.rank_score integerValue];
                if (i <= 2) {
                    [headerArray addObject:rank];
                } else {
                    [weakSelf.dataSourceArray addObject:rank];
                }
            }
        }
        [weakSelf.qyParm_richHeaderView qyFunc_setViewDataWithArray:[headerArray copy]];
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
        [weakSelf.tableView endHeaderRefresh];
    } showLoading:NO];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_RichSonRankCell *cell = [QYCLA_RichSonRankCell qyFunc_cellWithTableView:tableView];
    QYCLA_SonRankModel *qyParm_richModel = self.dataSourceArray[indexPath.row];
    [cell qyFunc_setCellDataWithModel:qyParm_richModel];
    
    return cell;
}



@end
