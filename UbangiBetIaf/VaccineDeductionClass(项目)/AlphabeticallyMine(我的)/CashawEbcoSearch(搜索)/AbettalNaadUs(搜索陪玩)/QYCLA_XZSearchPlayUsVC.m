
#import "QYCLA_XZSearchPlayUsVC.h"
#import "QYCLA_XZBasePlayCell.h"
#import "QYCLA_SearchSectionView.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZBaseTagCell.h"
#import "QYCLA_XZZoneTagMainVC.h"

@interface QYCLA_XZSearchPlayUsVC ()<UITableViewDataSource, UITableViewDelegate,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (nonatomic, weak) UITableView *tableView;

@property (nonatomic, assign) NSInteger page;

@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong) NSMutableDictionary *parameters;

@property (nonatomic, copy) NSString *qyParm_lastSearchString;

@end

@implementation QYCLA_XZSearchPlayUsVC



- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString {
    
    if ([self.qyParm_lastSearchString isEqualToString:qyParm_searchString]) {
        return;
    }
    self.qyParm_lastSearchString = qyParm_searchString;
    
    self.tableView.mj_header.hidden = NO;
    self.tableView.mj_footer.hidden = NO;
    
    if (self.type != XZSearchTypeTag) {
        self.parameters[kHMD("search_key")] = qyParm_searchString;

    } else {
        self.parameters[kHMD("keyword")] = qyParm_searchString;

    }
    
    
    
    [self qyFunc_getData];
    
}



- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.page = 1;
    
    self.parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = kScaleWidth(100);
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.emptyDataSetSource = self;
    tableView.emptyDataSetDelegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.backgroundColor = kColor(0xffffff);
    [tableView registerClass:[QYCLA_XZBasePlayCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZBasePlayCell")];


    [tableView registerClass:[QYCLA_XZBaseTagCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZBaseTagCell")];


    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)qyFunc_setUpRefresh {
    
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
    
    
    self.parameters[@"page"] = @(self.page);


    
    NSString *url = self.type == XZSearchTypePlay ? qyParm_MCOSearchPlay : kHMD("app/basic/search");

    
    if (self.type == XZSearchTypeTag) {
        self.parameters[@"type"] = @(4);

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:self.parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *key = @"list";



        if (self.type == XZSearchTypeTag) {
            key = kHMD("posts");

        }
        
        NSArray *list = [data valueForKey:key];
        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        Class cls = self.type == XZSearchTypeTag ? [XZTagModel class] : [YZESkillSharingCategoryUserModel class];
        
        [self.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:cls json:[list yy_modelToJSONString]]];
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        [self qyFunc_endRefresh];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        
        [self qyFunc_endRefresh];
        
    } showLoading:YES];
    
}

- (void)qyFunc_endRefresh {
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (self.type == XZSearchTypeTag) {
        
        QYCLA_XZBaseTagCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZBaseTagCell")];


        cell.qyParm_tagModel = self.dataSourceArray[indexPath.row];
        [cell qyFunc_serarchStr:self.parameters[kHMD("keyword")]];

        return cell;
        
    } else {
        
        QYCLA_XZBasePlayCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZBasePlayCell")];


        cell.qyParm_userModel = self.dataSourceArray[indexPath.row];
        [cell qyFunc_serarchStr:self.parameters[kHMD("search_key")]];

        return cell;
    }

}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    if (self.type == XZSearchTypeTag) {
        XZTagModel *model = self.dataSourceArray[indexPath.row];
        QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
        vc.qyParm_tag_id = model.short_posts_tag_id;
        [self.navigationController pushViewController:vc animated:true];
    } else {
        QYCLA_YZESkillSharingUserDetailController *detailVC = [[QYCLA_YZESkillSharingUserDetailController alloc] init];
        detailVC.model = self.dataSourceArray[indexPath.row];
        [self.navigationController pushViewController:detailVC animated:YES];
    }
    

}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    
    if (self.dataSourceArray.count <= 0) {
        return nil;
    }
    
    QYCLA_SearchSectionView *sectionView = [[QYCLA_SearchSectionView alloc] init];
    
    return sectionView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    
    if (self.dataSourceArray.count <= 0) {
        return 0;
    }
    
    return kScaleWidth(35);
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableDictionary *)parameters {
    
    if (!_parameters) {
        _parameters = [NSMutableDictionary dictionary];
    }
    return _parameters;
}



- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *qyParm_attributedString = [[NSMutableDictionary alloc]init];
    [qyParm_attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:qyParm_attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return [UIImage imageNamed:@"user_seach"];

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

@end
