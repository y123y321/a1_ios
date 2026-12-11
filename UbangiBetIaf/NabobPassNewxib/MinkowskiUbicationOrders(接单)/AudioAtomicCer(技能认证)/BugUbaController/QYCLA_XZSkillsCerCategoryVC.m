
#import "QYCLA_XZSkillsCerCategoryVC.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_XZSkillsCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_XZSkillHeaderView.h"
#import "QYCLA_UserCertificationController.h"


@interface QYCLA_XZSkillsCerCategoryVC ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (strong, nonatomic) QYCLA_XZSkillHeaderView *qyParm_headerView;


@property (strong, nonatomic) UITableView *tableView;

@property (strong, nonatomic) NSMutableArray <QYCLA_SkillModel *> *qyParm_skillList;

@end

@implementation QYCLA_XZSkillsCerCategoryVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("file_an_application");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setup_UI];
    
    [self initData];
    [self qyFunc_getBannerData];
}

- (void)setup_UI {
    
    self.gk_navTitle = @"选择技能";
    
    self.view.backgroundColor = kBackgroundColor;
    
    [self.tableView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZSkillsCell")];


    [self.tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("UITableViewHeaderFooterView")];

    
    

    QYCLA_XZSkillHeaderView *qyParm_headerView = [[QYCLA_XZSkillHeaderView alloc] initWithHeaderType:(XZSkillHeaderViewTypeNormel)];
    self.tableView.tableHeaderView = qyParm_headerView;
    self.qyParm_headerView = qyParm_headerView;
}

- (void)qyFunc_getBannerData {
    
    [QYCLA_CommonRequestManager qyFunc_getBannerwithType:kHMD("skill") qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray) {


        [self.qyParm_headerView setQyParm_bannerArr:qyParm_bannerArray];
    }];
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillEnter pamameters:@{@"category": @"certification"} qySucHandler:^(id  _Nonnull responseObject) {



        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        [self.qyParm_skillList addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_SkillModel class] json:[list yy_modelToJSONString]]];
        
       __block BOOL isNil;
        [self.qyParm_skillList enumerateObjectsUsingBlock:^(QYCLA_SkillModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (obj.detail == nil || obj.detail.count == 0) {
                isNil = YES;
            } else {
                isNil = NO;
            }
        }];
        if (isNil) [self.qyParm_skillList removeAllObjects];
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        
    } showLoading:NO];
    
}



- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_XZSkillsCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZSkillsCell")];


    cell.model = self.qyParm_skillList[indexPath.section];
    kWeakObj(self);
    cell.qyParm_cilkAction = ^(XZSkillDetailModel * _Nonnull model) {
        kStrongObj(self);
        

        
        [QYCLA_YZEGlobalTool cofigSkillVCModel:model];
        
    };
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.qyParm_skillList.count;
}


- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UITableViewHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("UITableViewHeaderFooterView")];

    view.contentView.backgroundColor = kColor(0xF6F7F9);
    
    if (self.qyParm_skillList.count != 0) {
        
        UILabel *label = [[UILabel alloc] init];
        label.text = self.qyParm_skillList[section].name;
        label.font = [UIFont boldSystemFontOfSize:kScaleWidth(18)];
        [view.contentView addSubview:label];
        [label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(view.contentView);
            make.left.offset(15);
        }];
        
    }
    return view;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return self.qyParm_skillList[indexPath.section].h;
}


- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        tableView.backgroundColor = [UIColor clearColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.separatorColor = [UIColor colorWithRed:0.8 green:0.8 blue:0.8 alpha:1.0];
        tableView.separatorInset = UIEdgeInsetsZero;
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.sectionHeaderHeight = 50;
        tableView.emptyDataSetSource = self;
        tableView.emptyDataSetDelegate = self;
        
        
        _tableView = tableView;
        [self.view addSubview:self.tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.view);
        }];
    }
    return _tableView;
}




- (NSMutableArray<QYCLA_SkillModel *> *)qyParm_skillList {
    if (!_qyParm_skillList) {
        _qyParm_skillList = [@[] mutableCopy];
    }
    return _qyParm_skillList;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂无可认证技能~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

@end
