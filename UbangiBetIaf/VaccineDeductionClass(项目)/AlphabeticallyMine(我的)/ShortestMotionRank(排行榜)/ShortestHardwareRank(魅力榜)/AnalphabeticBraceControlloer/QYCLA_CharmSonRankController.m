
#import "QYCLA_CharmSonRankController.h"
#import "QYCLA_CharmSonRankHeaderView.h"
#import "QYCLA_CharmSonRankCell.h"
@interface QYCLA_CharmSonRankController ()

@property (nonatomic, weak) QYCLA_CharmSonRankHeaderView *qyParm_charmHeaderView;

@end

@implementation QYCLA_CharmSonRankController


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
  
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_setUpView];
    
}

- (void)qyFunc_setUpView {
    
    QYCLA_CharmSonRankHeaderView *qyParm_charmHeaderView = [[QYCLA_CharmSonRankHeaderView alloc] init];
    self.qyParm_charmHeaderView = qyParm_charmHeaderView;
    [self.view addSubview:qyParm_charmHeaderView];
    [qyParm_charmHeaderView mas_makeConstraints:^(MASConstraintMaker *make) {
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

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/getCoin") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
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
        
        [weakSelf.qyParm_charmHeaderView qyFunc_setViewDataWithArray:[headerArray copy]];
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
    QYCLA_CharmSonRankCell *cell = [QYCLA_CharmSonRankCell qyFunc_cellWithTableView:tableView];
    QYCLA_SonRankModel *qyParm_charmModel = self.dataSourceArray[indexPath.row];
    [cell qyFunc_setCellDataWithModel:qyParm_charmModel];
    return cell;
}


@end
